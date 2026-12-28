-- 272 · «A tua reserva» do convidado e «Cancelar a minha parte» (pedido do
-- Rafael, 2026-12-27/28; mockups 28b e 28).
--   * `my_booking_share(p_booking_id)`: a minha parte numa reserva de
--     restaurante — cada menu que pago (o meu e o de quem vem comigo), os
--     extras, quanto paguei, a taxa de serviço incluída e até quando tenho
--     tudo de volta (48 h depois de pagar).
--   * `cancel_my_share(p_booking_id)`: saio da reserva com quem vem comigo.
--     Os menus e extras que eu pago saem; os outros vão na mesma. Grava o
--     que se devolve (`guest_share_cancelled`), que a função
--     refund-cancelled-booking executa: tudo, se paguei há 48 h ou menos;
--     depois, 20 % ficam para o restaurante e a taxa de serviço não volta.
--     Não se cancela depois de o jantar começar.
-- Corre depois da 271 (usa `payments.service_fee_amount`).

create or replace function public.my_booking_share(p_booking_id uuid)
returns jsonb
language plpgsql
stable
security definer
set search_path = public, pg_temp
as $$
declare
  me uuid := auth.uid();
  b record;
  lines jsonb;
  paid numeric;
  fee numeric;
  first_paid timestamptz;
  last_paid timestamptz;
begin
  if me is null then return null; end if;
  select id, status, event_date into b from public.bookings where id = p_booking_id;
  if b.id is null then return null; end if;

  select coalesce(jsonb_agg(l order by l->>'order'), '[]'::jsonb) into lines
  from (
    select jsonb_build_object(
             'order', '0' || c.created_at::text,
             'label', coalesce(c.package_snapshot->>'name', 'Menu') ||
                      case when c.profile_id = me then ', o teu'
                           else ', o d' || case when lower(coalesce(c.person_name, '')) ~ 'a$' then 'a ' else 'o ' end
                                || coalesce(nullif(split_part(trim(c.person_name), ' ', 1), ''), 'convidado') end,
             'amount', coalesce(c.amount, 0) + coalesce(c.upgrade_amount, 0)) as l
    from public.booking_guest_choices c
    where c.booking_id = p_booking_id and coalesce(c.payer_id, c.profile_id) = me
    union all
    select jsonb_build_object(
             'order', '1' || c.created_at::text,
             'label', coalesce((select string_agg(x->>'name', ', ') from jsonb_array_elements(coalesce(c.extras_snapshot, '[]'::jsonb)) x), 'Extras')
                      || case when c.profile_id = me then ', para ti' else '' end,
             'amount', c.extras_amount) as l
    from public.booking_guest_choices c
    where c.booking_id = p_booking_id and coalesce(c.extras_payer, c.payer_id, c.profile_id) = me
      and coalesce(c.extras_amount, 0) > 0
  ) s;

  select coalesce(sum(p.amount), 0), coalesce(sum(p.service_fee_amount), 0), min(p.paid_at), max(p.paid_at)
    into paid, fee, first_paid, last_paid
  from public.payments p
  where p.booking_id = p_booking_id and p.payer_id = me and p.status = 'paid';

  return jsonb_build_object(
    'lines', lines,
    'paid', paid,
    'service_fee', fee,
    'paid_at', first_paid,
    -- Tudo de volta até 48 h depois do último pagamento.
    'full_refund_until', case when last_paid is null then null else last_paid + interval '48 hours' end,
    'can_cancel', b.status in ('confirmed', 'awaiting_deposit') and (b.event_date is null or b.event_date >= current_date)
  );
end;
$$;
revoke all on function public.my_booking_share(uuid) from public;
grant execute on function public.my_booking_share(uuid) to authenticated;

create or replace function public.cancel_my_share(p_booking_id uuid)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  me uuid := auth.uid();
  b record;
  ids uuid[];
  oldest timestamptz;
  keep int;
begin
  if me is null then raise exception 'forbidden' using errcode = '42501'; end if;
  select id, status, event_date, couple_id into b from public.bookings where id = p_booking_id for update;
  if b.id is null then raise exception 'not_found' using errcode = 'P0002'; end if;
  if b.status not in ('confirmed', 'awaiting_deposit') then
    raise exception 'invalid_state' using errcode = 'P0001';
  end if;
  if b.event_date is not null and b.event_date < current_date then
    raise exception 'too_late' using errcode = 'P0001';
  end if;
  if not exists (
    select 1 from public.booking_guest_choices c
    where c.booking_id = p_booking_id
      and me in (coalesce(c.payer_id, c.profile_id), c.extras_payer, c.profile_id)
  ) then
    raise exception 'not_in_booking' using errcode = '42501';
  end if;

  select array_agg(p.id), min(p.paid_at) into ids, oldest
  from public.payments p
  where p.booking_id = p_booking_id and p.payer_id = me and p.status = 'paid';
  -- Pago há 48 h ou menos: tudo de volta; depois, 20 % ficam para o
  -- restaurante (e a taxa de serviço não volta).
  keep := case when oldest is null or oldest > now() - interval '48 hours' then 0 else 20 end;

  -- Os menus e extras que eu pago saem; o que outros pagam fica.
  delete from public.booking_guest_choices c
  where c.booking_id = p_booking_id and coalesce(c.payer_id, c.profile_id) = me;
  update public.booking_guest_choices c set extras_snapshot = '[]'::jsonb, extras_amount = 0, extras_payer = null, extras_payment_id = null
  where c.booking_id = p_booking_id and c.extras_payer = me;

  insert into public.booking_events (booking_id, event_type, actor_type, actor_id, metadata)
  values (p_booking_id, 'guest_share_cancelled', 'couple', me, jsonb_build_object(
    'refund_required', ids is not null,
    'refund_payment_ids', coalesce(to_jsonb(ids), '[]'::jsonb),
    'partner_keep_pct', keep
  ));

  return jsonb_build_object('refund_payment_ids', coalesce(to_jsonb(ids), '[]'::jsonb), 'partner_keep_pct', keep);
end;
$$;
revoke all on function public.cancel_my_share(uuid) from public;
grant execute on function public.cancel_my_share(uuid) to authenticated;

insert into public.applied_migrations (id) values ('272') on conflict do nothing;

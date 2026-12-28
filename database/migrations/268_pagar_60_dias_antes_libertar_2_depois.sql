-- O dinheiro só pode ficar na Stripe 90 dias em Portugal (pedido do Rafael,
-- 2026-12-27):
-- 1) O restante e o pagamento único passam para o parceiro 2 dias depois do
--    evento (antes 3), se ninguém reportar um problema. O sinal não muda
--    (48 h depois de pago).
-- 2) Restaurantes: o pagamento (a parte de cada um e o que o organizador
--    paga) só abre 60 dias antes do jantar. A Edge Function
--    `create-payment-intent` recusa antes disso ("not_open_yet").
-- 3) No dia em que abre, aviso «Já podes pagar» a quem paga, nas reservas
--    feitas antes desse dia.
-- Corre depois da 267.
begin;

-- 1) Libertar 2 dias depois do evento (a mesma função da 191, só muda o +2).
create or replace function public.payments_to_release()
returns table(payment_id uuid, booking_id uuid, provider_payment_id text, amount numeric, partner_id uuid, partner_account text, booking_number text)
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select p.id, b.id, p.provider_payment_id, p.amount, b.partner_id, pp.stripe_account_id, b.booking_number
  from public.payments p
  join public.bookings b on b.id = p.booking_id
  join public.partner_profiles pp on pp.id = b.partner_id
  cross join lateral (
    select coalesce((select deposit_refund_window_hours from public.platform_settings where id = 1), 48) as window_hours
  ) s
  where p.status = 'paid' and p.released_at is null
    and p.provider_payment_id like 'pi_%'
    and not exists (select 1 from public.disputes d where d.booking_id = b.id and d.status = 'open')
    and pp.stripe_account_id is not null
    and (
      -- Sinal: 48 h depois de pago, reserva confirmada.
      (p.type = 'deposit'
        and b.deposit_amount < b.total_amount
        and b.status in ('confirmed', 'completed')
        and p.paid_at is not null
        and p.paid_at + make_interval(hours => s.window_hours) <= now())
      or
      -- Restante, pagamento por inteiro e outros: 2 dias depois do evento.
      ((p.type <> 'deposit' or b.deposit_amount >= b.total_amount)
        and b.status in ('confirmed', 'completed')
        and b.event_date + 2 <= (now() at time zone 'Europe/Lisbon')::date)
    );
$$;

revoke all on function public.payments_to_release() from public, anon, authenticated;

-- 2) Dia em que abre o pagamento de um restaurante (60 dias antes).
create or replace function public.restaurant_pay_opens_on(p_event_date date)
returns date language sql immutable set search_path = public, pg_temp as $$
  select p_event_date - 60;
$$;

grant execute on function public.restaurant_pay_opens_on(date) to authenticated, service_role;

-- 3) Aviso «Já podes pagar» no dia em que abre.
alter table public.payments add column if not exists pay_open_notice_at timestamptz;

create or replace function public.restaurant_pay_open_notices()
returns void language plpgsql security definer set search_path = public, pg_temp as $$
declare
  p record;
begin
  for p in
    select pay.id, pay.type, pay.amount, pay.due_at, pay.payer_id, b.wedding_id, pp.business_name
    from public.payments pay
    join public.bookings b on b.id = pay.booking_id
    left join public.partner_profiles pp on pp.id = b.partner_id
    where pay.status = 'pending' and pay.pay_open_notice_at is null
      and pay.type in ('guest_share', 'deposit', 'final_payment')
      and pay.payer_id is not null
      and b.status in ('awaiting_deposit', 'confirmed', 'completed')
      and b.event_date is not null and b.event_date > current_date
      and current_date >= public.restaurant_pay_opens_on(b.event_date)
      -- Só as reservas feitas antes de abrir (as outras pagam-se logo).
      and (b.created_at at time zone 'Europe/Lisbon')::date < public.restaurant_pay_opens_on(b.event_date)
      and public.booking_is_restaurant(b.id)
  loop
    perform public.set_private_context(null);
    insert into public.notifications (wedding_id, profile_id, type, title, subtitle, body, link)
    values (p.wedding_id, p.payer_id, 'payment_due',
            case when p.type = 'guest_share' then 'Já podes pagar a tua parte' else 'Já podes pagar a reserva' end,
            coalesce(p.business_name, 'Parceiro'),
            public.fmt_eur(p.amount)
              || case when p.due_at is not null then ' até ' || public.fmt_quando(p.due_at) else '' end || '.',
            '/bookings');
    update public.payments set pay_open_notice_at = now() where id = p.id;
  end loop;
  perform public.set_private_context(null);
end;
$$;

revoke all on function public.restaurant_pay_open_notices() from public, anon, authenticated;

select cron.unschedule(jobid) from cron.job where jobname = 'restaurant-pay-open-notices';
select cron.schedule('restaurant-pay-open-notices', '20 * * * *', 'select public.restaurant_pay_open_notices();');

insert into public.applied_migrations (id) values ('268') on conflict do nothing;

commit;

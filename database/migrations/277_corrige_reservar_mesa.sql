-- 277: corrige a reserva de mesa (reserve_table dava erro 400).
-- booking_events.actor_type é do tipo booking_actor_type e a função
-- _create_table_booking passava texto: «column "actor_type" is of type
-- booking_actor_type but expression is of type text». Nenhuma reserva de
-- mesa confirmada logo conseguia ser criada (desde a 274).
begin;

create or replace function public._create_table_booking(p_quote_id uuid, p_actor_type text)
returns uuid
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_quote public.quote_requests%rowtype;
  v_proposal_id uuid;
  v_booking_id uuid;
  v_event_date date;
begin
  select * into v_quote from public.quote_requests where id = p_quote_id for update;
  v_event_date := coalesce(v_quote.event_date, current_date);

  insert into public.proposals (quote_request_id, partner_id, couple_id, title, description, price, deposit_amount, payment_terms, deposit_refundable, status)
  values (p_quote_id, v_quote.partner_id, v_quote.couple_id,
          'Mesa para ' || coalesce(v_quote.people, 1),
          'Cada um escolhe o seu menu e extras na app.', 0, 0, null, true, 'accepted')
  returning id into v_proposal_id;

  update public.quote_requests set status = 'accepted', updated_at = now() where id = p_quote_id;

  insert into public.bookings (couple_id, partner_id, wedding_id, proposal_id, event_date, event_time, total_amount, deposit_amount, hold_expires_at,
                               status, confirmed_at, choice_mode, payer_mode, people, choice_deadline, paid_for)
  values (v_quote.couple_id, v_quote.partner_id, v_quote.wedding_id, v_proposal_id, v_event_date, public._safe_time(v_quote.start_time), 0, 0, now(),
          'confirmed', now(), 'each', v_quote.payer_mode, v_quote.people, v_event_date - 2, v_quote.paid_for)
  returning id into v_booking_id;

  -- Em cima da hora, quem reserva paga logo: a mesa fica guardada 15 min.
  if p_actor_type = 'couple' and v_event_date - 2 < current_date then
    update public.bookings set table_hold_until = now() + interval '15 minutes' where id = v_booking_id;
  end if;

  insert into public.booking_events (booking_id, event_type, old_status, new_status, actor_type, actor_id)
  values (v_booking_id, 'booking_created', null, 'confirmed', p_actor_type::public.booking_actor_type, auth.uid());

  if v_quote.table_draft is not null then
    perform public._apply_table_draft(v_booking_id, v_quote.table_draft, v_quote.couple_id);
  end if;
  return v_booking_id;
end;
$$;
revoke execute on function public._create_table_booking(uuid, text) from public, anon, authenticated;

insert into public.applied_migrations (id) values ('277') on conflict do nothing;
commit;

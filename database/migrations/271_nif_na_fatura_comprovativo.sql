-- 271 · NIF na fatura e comprovativo (pedido do Rafael, 2026-12-27;
-- mockups 18c, 41f′, 41h, 41h′, 29c e 40).
--   * Cada pagamento guarda o NIF que quem paga escolheu ao pagar
--     (`invoice_nif`) e se escolheu «Sem NIF» (`invoice_nif_choice`:
--     'nif' ou 'none'; vazio = nunca se perguntou, e aí a fatura usa os
--     dados de faturação da conta, como antes).
--   * `service_fee_amount`: a taxa de serviço que quem paga pagou (a
--     create-payment-intent grava-a), para o comprovativo.
--   * `set_payment_invoice_nif`: só quem paga, e só antes de a fatura da
--     taxa sair.
--   * `my_payment_receipt`: o comprovativo de quem pagou (o que pagou, a
--     taxa, o NIF e a fatura da taxa, se já saiu).
--   * `partner_booking_payers`: o parceiro vê quem pagou na app, quanto (sem
--     a taxa de serviço) e o NIF, para passar a fatura no programa dele.

alter table public.payments
  add column if not exists invoice_nif text,
  add column if not exists invoice_nif_choice text,
  add column if not exists service_fee_amount numeric(10,2);
do $$ begin
  alter table public.payments add constraint payments_invoice_nif_choice_check
    check (invoice_nif_choice is null or invoice_nif_choice in ('nif', 'none'));
exception when duplicate_object then null; end $$;
do $$ begin
  alter table public.payments add constraint payments_invoice_nif_check
    check (invoice_nif is null or invoice_nif ~ '^[0-9]{9}$');
exception when duplicate_object then null; end $$;

-- NIF português: 9 dígitos, o primeiro (ou os dois primeiros) válido e o
-- dígito de controlo certo (o mesmo que a app verifica).
create or replace function public.is_valid_pt_nif(p_nif text)
returns boolean
language plpgsql
immutable
set search_path = public
as $$
declare
  n text := regexp_replace(coalesce(p_nif, ''), '\s', '', 'g');
  s int := 0;
  c int;
begin
  if n !~ '^[0-9]{9}$' then return false; end if;
  if position(substr(n, 1, 1) in '1235689') = 0
     and substr(n, 1, 2) not in ('45', '70', '71', '72', '74', '75', '77', '79', '90', '91', '98', '99') then
    return false;
  end if;
  for i in 1..8 loop
    s := s + substr(n, i, 1)::int * (10 - i);
  end loop;
  c := 11 - s % 11;
  if c >= 10 then c := 0; end if;
  return substr(n, 9, 1)::int = c;
end;
$$;

create or replace function public.set_payment_invoice_nif(p_payment_id uuid, p_nif text)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_nif text := nullif(regexp_replace(coalesce(p_nif, ''), '\s', '', 'g'), '');
begin
  if v_nif is not null and not public.is_valid_pt_nif(v_nif) then
    raise exception 'invalid_nif' using errcode = '22023';
  end if;
  if not exists (select 1 from public.payments where id = p_payment_id and payer_id = auth.uid()) then
    raise exception 'forbidden' using errcode = '42501';
  end if;
  -- Depois de a fatura da taxa sair, o NIF já não muda.
  if exists (
    select 1 from public.commission_invoices
    where payment_id = p_payment_id and kind = 'organizer_fee' and status = 'issued'
  ) then
    raise exception 'invoice_issued' using errcode = '22023';
  end if;
  update public.payments
     set invoice_nif = v_nif,
         invoice_nif_choice = case when v_nif is null then 'none' else 'nif' end,
         updated_at = now()
   where id = p_payment_id;
end;
$$;
revoke all on function public.set_payment_invoice_nif(uuid, text) from public;
grant execute on function public.set_payment_invoice_nif(uuid, text) to authenticated;

create or replace function public.my_payment_receipt(p_payment_id uuid)
returns jsonb
language sql
stable
security definer
set search_path = public
as $$
  select jsonb_build_object(
    'id', p.id,
    'type', p.type,
    'amount', p.amount,
    'service_fee', p.service_fee_amount,
    'paid_at', p.paid_at,
    'status', p.status,
    'refunded_amount', p.refunded_amount,
    'reference', coalesce(b.booking_number::text, left(p.id::text, 8)),
    'invoice_nif', p.invoice_nif,
    'invoice_nif_choice', p.invoice_nif_choice,
    'account_nif', (select bd.nif from public.billing_details bd where bd.profile_id = p.payer_id),
    'payer_name', (select pr.full_name from public.profiles pr where pr.id = p.payer_id),
    'partner_name', pp.business_name,
    'partner_logo', pp.cover_photo_url,
    'partner_address', concat_ws(', ', nullif(pp.address_line, ''), nullif(pp.city, '')),
    'event_date', coalesce(b.event_date::text, null),
    'people', b.people,
    'fee_invoice', (
      select jsonb_build_object('status', ci.status, 'number', ci.sequence_number, 'url', ci.permalink)
      from public.commission_invoices ci
      where ci.payment_id = p.id and ci.kind = 'organizer_fee'
      order by ci.seq limit 1
    )
  )
  from public.payments p
  left join public.bookings b on b.id = p.booking_id
  left join public.partner_profiles pp on pp.id = p.partner_id
  where p.id = p_payment_id and p.payer_id = auth.uid();
$$;
revoke all on function public.my_payment_receipt(uuid) from public;
grant execute on function public.my_payment_receipt(uuid) to authenticated;

create or replace function public.partner_booking_payers(p_booking_id uuid)
returns table (
  payment_id uuid,
  payer_name text,
  type text,
  amount numeric,
  paid_at timestamptz,
  invoice_nif text
)
language sql
stable
security definer
set search_path = public
as $$
  select p.id,
         coalesce(nullif(bd.name, ''), pr.full_name, 'Cliente'),
         p.type::text,
         p.amount,
         p.paid_at,
         case when p.invoice_nif_choice = 'none' then null else coalesce(p.invoice_nif, bd.nif) end
  from public.payments p
  left join public.profiles pr on pr.id = p.payer_id
  left join public.billing_details bd on bd.profile_id = p.payer_id
  where p.booking_id = p_booking_id
    and p.partner_id = auth.uid()
    and p.status in ('paid', 'refunded')
    and p.paid_at is not null
  order by p.paid_at;
$$;
revoke all on function public.partner_booking_payers(uuid) from public;
grant execute on function public.partner_booking_payers(uuid) to authenticated;

insert into public.applied_migrations (id) values ('271') on conflict do nothing;

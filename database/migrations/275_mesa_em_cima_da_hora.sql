-- 275 · Reservar mesa em cima da hora (pedidos do Rafael, 2026-12-28).
-- A 274 correu na versão das 11:21, antes destas mudanças; esta volta a
-- aplicar o ficheiro todo da 274 (tudo pode correr outra vez) com:
--   * reserva até 30 min antes da hora;
--   * com menos de 2 dias para o jantar, quem reserva paga já e a mesa fica
--     guardada 15 min (`bookings.table_hold_until`); sem pagamento,
--     liberta-se (`expire_overdue_bookings`);
--   * os outros pagam até 2 h antes (ou 15 min depois de confirmada);
--   * pago a menos de 48 h do jantar, os 20 % ficam logo; a menos de 24 h,
--     sem reembolso.
-- Corre depois da 274.
--
-- 274 · Reservar mesa num restaurante, como nos mockups 18, 16b, 17–17f e
-- 20 (pedido do Rafael, 2026-12-27/28).
--   * Vários jantares no mesmo dia: um restaurante deixa de ficar com um só
--     jantar por dia (o índice único passa a valer só para os outros
--     parceiros).
--   * Hora da reserva (`bookings.event_time`) e os «Lugares» do restaurante
--     (P4): lugares, pessoas por hora e quanto tempo fica uma mesa. Com
--     lugar e abaixo do número dos grupos, a reserva fica logo
--     «Confirmada»; os grupos, e os restaurantes que ainda não disseram os
--     lugares, ficam «Pedido enviado» até o restaurante aceitar.
--   * Menus por quantidade, sem nomes: uma linha por menu em
--     `booking_guest_choices`; o primeiro é o de quem reserva, os outros
--     ficam sem nome (pagos por quem reserva) até os dar a alguém.
--   * Extras com quantidade («Vinho da casa, 2»): o que vem incluído no
--     menu não se paga (um por pessoa, ou à discrição).
--   * «Para dividir»: o que vem para a mesa e se divide só por quem o
--     escolhe (`booking_shared_items` / `booking_shared_takers`). Quem pede
--     fica com ele; o que outro já pagou não muda.
--   * `reserve_table(...)`: uma só chamada no fim (Pagar, Pagar mais tarde
--     ou Guardar os menus). Repetir atualiza a mesma reserva.
--   * Pagamentos que ficam sem nada para pagar saem (estado `failed`).
--   * Em cima da hora (pedido do Rafael, 2026-12-28): com menos de 2 dias
--     para o jantar, quem reserva paga logo — a mesa fica guardada 15 min
--     e, sem pagamento, liberta-se; os outros pagam até 2 h antes; o prazo
--     de escolher passa a ser o próprio dia; e, pago a menos de 48 h do
--     jantar, os 20 % para o restaurante valem logo; a menos de 24 h do
--     jantar já não há reembolso. Reserva-se até 30 min antes da hora.
-- Corre depois da 273.

-- ---------- 1. tabelas e colunas ----------
alter table public.bookings add column if not exists event_time time;
alter table public.quote_requests add column if not exists table_draft jsonb;
-- Mesa em cima da hora: guardada até aqui à espera do pagamento de quem reserva.
alter table public.bookings add column if not exists table_hold_until timestamptz;

alter table public.partner_profiles
  add column if not exists seats_total integer check (seats_total is null or seats_total between 1 and 5000),
  add column if not exists covers_per_hour integer check (covers_per_hour is null or covers_per_hour between 1 and 5000),
  add column if not exists table_minutes integer not null default 120 check (table_minutes between 30 and 600),
  add column if not exists group_menus_only boolean not null default false;

-- Um jantar de restaurante não ocupa o dia todo.
drop index if exists public.bookings_partner_active_date_uniq;
create unique index bookings_partner_active_date_uniq on public.bookings (partner_id, event_date)
  where status in ('awaiting_deposit'::public.booking_status, 'confirmed'::public.booking_status)
    and choice_mode <> 'each';

create table if not exists public.booking_shared_items (
  id uuid primary key default gen_random_uuid(),
  booking_id uuid not null references public.bookings(id) on delete cascade,
  extra_id uuid references public.partner_service_extras(id) on delete set null,
  snapshot jsonb not null default '{}'::jsonb,
  unit_price numeric(10,2) not null default 0 check (unit_price >= 0),
  qty integer not null default 1 check (qty between 1 and 99),
  ordered_by uuid references public.profiles(id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists booking_shared_items_booking on public.booking_shared_items (booking_id);

create table if not exists public.booking_shared_takers (
  item_id uuid not null references public.booking_shared_items(id) on delete cascade,
  profile_id uuid not null references public.profiles(id) on delete cascade,
  amount numeric(10,2) not null default 0,
  payment_id uuid references public.payments(id) on delete set null,
  created_at timestamptz not null default now(),
  primary key (item_id, profile_id)
);

alter table public.booking_shared_items enable row level security;
alter table public.booking_shared_takers enable row level security;
drop policy if exists booking_shared_items_read on public.booking_shared_items;
create policy booking_shared_items_read on public.booking_shared_items for select using (
  exists (select 1 from public.bookings b where b.id = booking_id
          and (b.partner_id = auth.uid() or public.is_event_member(b.wedding_id) or public.is_admin()))
);
drop policy if exists booking_shared_takers_read on public.booking_shared_takers;
create policy booking_shared_takers_read on public.booking_shared_takers for select using (
  exists (select 1 from public.booking_shared_items i join public.bookings b on b.id = i.booking_id
          where i.id = item_id and (b.partner_id = auth.uid() or public.is_event_member(b.wedding_id) or public.is_admin()))
);

-- ---------- 2. o que vem incluído num menu ----------
-- 'per_person' (um por pessoa), 'open' (à discrição) ou null (não vem).
create or replace function public.extra_qty_mode(p_extra_id uuid, p_package_id uuid, p_is_group boolean)
returns text
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select case when bool_or(l.qty_mode = 'open') then 'open' when count(*) > 0 then 'per_person' end
  from public.partner_package_extra_links l
  where l.package_id = p_package_id
    and (l.relation = 'includes' or (l.relation = 'group_includes' and p_is_group))
    and (
      l.extra_id = p_extra_id
      or exists (select 1 from public.partner_extra_placements pl
                 where pl.extra_id = p_extra_id
                   and ((l.base is not null and pl.base = l.base)
                        or (l.group_id is not null and (pl.group_id = l.group_id
                            or exists (select 1 from public.partner_extra_groups g where g.id = pl.group_id and g.parent_id = l.group_id)))))
      or (l.base is not null and exists (select 1 from public.partner_extra_placements pl
            join public.partner_extra_groups g on g.id = pl.group_id
            where pl.extra_id = p_extra_id and g.base = l.base))
    );
$$;

-- ---------- 3. há lugar? ----------
-- 'ok' (fica logo confirmada), 'group' (grupo: o restaurante aceita),
-- 'request' (o restaurante ainda não disse os lugares: aceita à mão) ou
-- 'no_room' (já não há lugar a essa hora).
create or replace function public.table_slot_status(p_partner_id uuid, p_date date, p_time time, p_people integer, p_ignore_booking uuid default null)
returns jsonb
language plpgsql
stable
security definer
set search_path = public, pg_temp
as $$
declare
  v_pp public.partner_profiles%rowtype;
  v_threshold integer;
  v_hour integer;
  v_seated integer;
begin
  select * into v_pp from public.partner_profiles where id = p_partner_id;
  if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
  v_threshold := coalesce(v_pp.group_threshold, 9);
  if coalesce(p_people, 1) >= v_threshold then
    return jsonb_build_object('status', 'group', 'threshold', v_threshold, 'group_menus_only', v_pp.group_menus_only);
  end if;
  if v_pp.seats_total is null and v_pp.covers_per_hour is null then
    return jsonb_build_object('status', 'request', 'threshold', v_threshold, 'group_menus_only', v_pp.group_menus_only);
  end if;
  if p_time is null then
    return jsonb_build_object('status', 'request', 'threshold', v_threshold, 'group_menus_only', v_pp.group_menus_only);
  end if;

  -- Pessoas que chegam na mesma hora (meia hora para cada lado).
  select coalesce(sum(b.people), 0) into v_hour
  from public.bookings b
  where b.partner_id = p_partner_id and b.event_date = p_date and b.choice_mode = 'each'
    and b.status in ('awaiting_deposit', 'confirmed') and b.event_time is not null
    and (p_ignore_booking is null or b.id <> p_ignore_booking)
    and abs(extract(epoch from (b.event_time - p_time))) < 1800;
  -- Pessoas sentadas a essa hora (cada mesa fica `table_minutes`).
  select coalesce(sum(b.people), 0) into v_seated
  from public.bookings b
  where b.partner_id = p_partner_id and b.event_date = p_date and b.choice_mode = 'each'
    and b.status in ('awaiting_deposit', 'confirmed') and b.event_time is not null
    and (p_ignore_booking is null or b.id <> p_ignore_booking)
    and abs(extract(epoch from (b.event_time - p_time))) < v_pp.table_minutes * 60;

  if (v_pp.covers_per_hour is not null and v_hour + coalesce(p_people, 1) > v_pp.covers_per_hour)
     or (v_pp.seats_total is not null and v_seated + coalesce(p_people, 1) > v_pp.seats_total) then
    return jsonb_build_object('status', 'no_room', 'threshold', v_threshold, 'group_menus_only', v_pp.group_menus_only);
  end if;
  return jsonb_build_object('status', 'ok', 'threshold', v_threshold, 'group_menus_only', v_pp.group_menus_only);
end;
$$;

-- A hora do pedido é texto («20:30»).
create or replace function public._safe_time(p text)
returns time
language plpgsql
immutable
as $$
begin
  return nullif(trim(coalesce(p, '')), '')::time;
exception when others then
  return null;
end;
$$;

-- ---------- 3b. prazos: o normal e o «em cima da hora» ----------
-- O prazo de escolher é 2 dias antes; com menos do que isso já ao
-- reservar, passa a ser o próprio dia (substitui o gatilho da 266).
create or replace function public.choice_deadline_two_days()
returns trigger language plpgsql set search_path = public, pg_temp as $$
begin
  if new.choice_deadline is not null and new.event_date is not null then
    new.choice_deadline := case when new.event_date - 2 < current_date then new.event_date else new.event_date - 2 end;
  end if;
  return new;
end;
$$;

create or replace function public.table_event_start(p_date date, p_time time)
returns timestamptz language sql stable set search_path = public, pg_temp as $$
  select (p_date + coalesce(p_time, time '20:00')) at time zone 'Europe/Lisbon';
$$;

-- Até quando paga `p_payer`: quem reserva em cima da hora, até ao fim dos
-- 15 min (enquanto nada está pago); os outros em cima da hora, até 2 h
-- antes do jantar (ou, reservada a menos de 2 h, 15 min depois de
-- confirmada); no resto, até ao fim do dia do prazo (2 dias antes).
create or replace function public.table_pay_due(p_booking_id uuid, p_payer uuid)
returns timestamptz language sql stable set search_path = public, pg_temp as $$
  select case
    when b.table_hold_until is not null and p_payer = b.couple_id
         and not exists (select 1 from public.payments p where p.booking_id = b.id and p.status = 'paid')
      then b.table_hold_until
    when b.choice_deadline is not null and b.choice_deadline >= b.event_date
      then greatest(public.table_event_start(b.event_date, b.event_time) - interval '2 hours',
                    coalesce(b.confirmed_at, b.created_at) + interval '15 minutes')
    else (coalesce(b.choice_deadline, b.event_date) + 1)::timestamptz
  end
  from public.bookings b where b.id = p_booking_id;
$$;

-- Até quando se cancela com tudo de volta: 48 h depois de pagar, mas só se
-- se pagou a mais de 48 h do jantar.
create or replace function public.table_full_refund_until(p_booking_id uuid, p_paid_at timestamptz)
returns timestamptz language sql stable set search_path = public, pg_temp as $$
  select case
    when p_paid_at is null then null
    when b.event_date is not null and p_paid_at > public.table_event_start(b.event_date, b.event_time) - interval '48 hours'
      then p_paid_at
    else p_paid_at + interval '48 hours'
  end
  from public.bookings b where b.id = p_booking_id;
$$;

-- ---------- 4. criar a reserva de mesa a partir do pedido ----------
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
  values (v_booking_id, 'booking_created', null, 'confirmed', p_actor_type, auth.uid());

  if v_quote.table_draft is not null then
    perform public._apply_table_draft(v_booking_id, v_quote.table_draft, v_quote.couple_id);
  end if;
  return v_booking_id;
end;
$$;

-- ---------- 5. os menus, extras e «Para dividir» de quem reserva ----------
-- p_draft = {"menus": [{"package_id", "qty", "allergies": [..], "extras": [{"extra_id", "qty"}]}],
--            "split": [{"extra_id", "qty"}]}
-- Substitui o que `p_actor` escolheu e ainda não pagou.
create or replace function public._apply_table_draft(p_booking_id uuid, p_draft jsonb, p_actor uuid)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_b public.bookings%rowtype;
  v_threshold integer;
  v_is_group boolean;
  v_payer uuid;
  v_menu jsonb;
  v_pkg public.partner_service_packages%rowtype;
  v_price numeric(10,2);
  v_qty integer;
  v_i integer;
  v_total integer := 0;
  v_mine_done boolean;
  v_first uuid;
  v_ex jsonb;
  v_extra public.partner_service_extras%rowtype;
  v_eq integer;
  v_mode text;
  v_charge numeric(10,2);
  v_extras jsonb;
  v_extras_total numeric(12,2);
  v_item_id uuid;
  v_allergy text;
begin
  select * into v_b from public.bookings where id = p_booking_id for update;
  select coalesce(group_threshold, 9) into v_threshold from public.partner_profiles where id = v_b.partner_id;
  v_is_group := coalesce(v_b.people, 1) >= v_threshold;
  v_payer := case when v_b.payer_mode = 'organizer' then v_b.couple_id else p_actor end;

  -- O que esta pessoa escolheu e ainda não está pago sai (volta a entrar já certo).
  delete from public.booking_guest_choices c
  where c.booking_id = v_b.id and c.chosen_by = p_actor
    and c.guest_id is null and c.companion_id is null
    and (c.profile_id is null or c.profile_id = p_actor)
    and not exists (select 1 from public.payments p where p.id in (c.payment_id, c.extras_payment_id, c.upgrade_payment_id) and p.status = 'paid');
  delete from public.booking_shared_items i
  where i.booking_id = v_b.id and i.ordered_by = p_actor
    and not exists (select 1 from public.booking_shared_takers t join public.payments p on p.id = t.payment_id
                    where t.item_id = i.id and p.status = 'paid');

  v_mine_done := exists (select 1 from public.booking_guest_choices c where c.booking_id = v_b.id and c.profile_id = p_actor);

  for v_menu in select * from jsonb_array_elements(coalesce(p_draft->'menus', '[]'::jsonb)) loop
    v_qty := greatest(0, least(coalesce((v_menu->>'qty')::integer, 0), 200));
    if v_qty = 0 then continue; end if;
    select * into v_pkg from public.partner_service_packages
    where id = (v_menu->>'package_id')::uuid and partner_id = v_b.partner_id and archived_at is null;
    if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
    if v_pkg.group_only and not v_is_group then raise exception 'group_only' using errcode = '22023'; end if;
    v_price := case when v_pkg.is_group and v_is_group and v_pkg.group_price is not null then v_pkg.group_price else v_pkg.price end;
    v_first := null;

    for v_i in 1..v_qty loop
      v_total := v_total + 1;
      v_allergy := nullif(trim(coalesce(v_menu->'allergies'->>(v_i - 1), '')), '');
      insert into public.booking_guest_choices (
        booking_id, profile_id, person_name, chosen_by, payer_id,
        package_id, package_snapshot, allergies, amount
      ) values (
        v_b.id,
        case when not v_mine_done then p_actor end,
        null, p_actor, v_payer, v_pkg.id,
        jsonb_build_object('id', v_pkg.id, 'name', v_pkg.name, 'description', v_pkg.description,
                           'price', v_price, 'price_unit', v_pkg.price_unit,
                           'includes', to_jsonb(v_pkg.includes), 'excludes', v_pkg.excludes),
        v_allergy, v_price
      ) returning id into v_item_id;
      v_mine_done := true;
      if v_first is null then v_first := v_item_id; end if;
    end loop;

    -- Os extras deste menu: na primeira linha dele, com a quantidade.
    v_extras := '[]'::jsonb;
    v_extras_total := 0;
    for v_ex in select * from jsonb_array_elements(coalesce(v_menu->'extras', '[]'::jsonb)) loop
      v_eq := greatest(0, least(coalesce((v_ex->>'qty')::integer, 0), 99));
      if v_eq = 0 then continue; end if;
      select * into v_extra from public.partner_service_extras
      where id = (v_ex->>'extra_id')::uuid and partner_id = v_b.partner_id and archived_at is null;
      if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
      v_mode := public.extra_qty_mode(v_extra.id, v_pkg.id, v_is_group);
      v_charge := case when v_mode = 'open' then 0
                       when v_mode = 'per_person' then greatest(0, v_eq - v_qty) * v_extra.price
                       else v_eq * v_extra.price end;
      v_extras := v_extras || jsonb_build_object('id', v_extra.id, 'name', v_extra.name, 'details', to_jsonb(v_extra.details),
                                                 'price', v_extra.price, 'price_unit', v_extra.price_unit, 'qty', v_eq,
                                                 'charged', v_charge, 'included', v_mode is not null and v_charge = 0);
      v_extras_total := v_extras_total + v_charge;
    end loop;
    if jsonb_array_length(v_extras) > 0 then
      update public.booking_guest_choices
        set extras_snapshot = v_extras, extras_amount = v_extras_total, extras_payer = v_payer
      where id = v_first;
    end if;
  end loop;

  if v_b.payer_mode = 'organizer' and v_total > coalesce(v_b.people, 1) then
    raise exception 'too_many_menus' using errcode = '22023';
  end if;

  -- «Para dividir»: quem pede fica com ele.
  for v_ex in select * from jsonb_array_elements(coalesce(p_draft->'split', '[]'::jsonb)) loop
    v_eq := greatest(0, least(coalesce((v_ex->>'qty')::integer, 0), 99));
    if v_eq = 0 then continue; end if;
    select * into v_extra from public.partner_service_extras
    where id = (v_ex->>'extra_id')::uuid and partner_id = v_b.partner_id and archived_at is null;
    if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
    insert into public.booking_shared_items (booking_id, extra_id, snapshot, unit_price, qty, ordered_by)
    values (v_b.id, v_extra.id,
            jsonb_build_object('id', v_extra.id, 'name', v_extra.name, 'details', to_jsonb(v_extra.details), 'price', v_extra.price),
            v_extra.price, v_eq, p_actor)
    returning id into v_item_id;
    insert into public.booking_shared_takers (item_id, profile_id) values (v_item_id, v_payer);
  end loop;

  perform public.refresh_menu_payments(v_b.id);
end;
$$;

-- ---------- 6. contas: menus, extras e a parte de cada um no «Para dividir» ----------
create or replace function public.refresh_menu_payments(p_booking_id uuid)
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_b public.bookings%rowtype;
  v_sum numeric(12,2);
  v_due timestamptz;
  r record;
  v_type text;
  v_payment uuid;
  v_payers uuid[] := '{}';
begin
  select * into v_b from public.bookings where id = p_booking_id for update;

  -- «Para dividir»: o que falta pagar de cada coisa divide-se pelos que
  -- ainda não pagaram (o que outro já pagou não muda).
  for r in
    select i.id, i.unit_price * i.qty as total,
           coalesce(sum(t.amount) filter (where p.status = 'paid'), 0) as paid,
           count(*) filter (where p.status is distinct from 'paid') as open
    from public.booking_shared_items i
    join public.booking_shared_takers t on t.item_id = i.id
    left join public.payments p on p.id = t.payment_id
    where i.booking_id = v_b.id
    group by i.id
  loop
    if r.open > 0 then
      update public.booking_shared_takers t set amount = round(greatest(0, r.total - r.paid) / r.open, 2)
      where t.item_id = r.id
        and not exists (select 1 from public.payments p where p.id = t.payment_id and p.status = 'paid');
    end if;
  end loop;

  select coalesce(sum(amount + extras_amount + upgrade_amount), 0) into v_sum from public.booking_guest_choices where booking_id = v_b.id;
  v_sum := v_sum + coalesce((select sum(unit_price * qty) from public.booking_shared_items where booking_id = v_b.id), 0);
  update public.bookings set total_amount = v_sum, updated_at = now() where id = v_b.id;

  for r in
    select payer, sum(total) as total from (
      select c.payer_id as payer, c.amount as total
      from public.booking_guest_choices c
      where c.booking_id = v_b.id and c.payer_id is not null
        and not exists (select 1 from public.payments p where p.id = c.payment_id and p.status = 'paid')
      union all
      select c.upgrade_payer, c.upgrade_amount
      from public.booking_guest_choices c
      where c.booking_id = v_b.id and c.upgrade_payer is not null and c.upgrade_amount > 0
        and not exists (select 1 from public.payments p where p.id = c.upgrade_payment_id and p.status = 'paid')
      union all
      select c.extras_payer, c.extras_amount
      from public.booking_guest_choices c
      where c.booking_id = v_b.id and c.extras_payer is not null and c.extras_amount > 0
        and not exists (select 1 from public.payments p where p.id = c.extras_payment_id and p.status = 'paid')
      union all
      select t.profile_id, t.amount
      from public.booking_shared_takers t join public.booking_shared_items i on i.id = t.item_id
      where i.booking_id = v_b.id and t.amount > 0
        and not exists (select 1 from public.payments p where p.id = t.payment_id and p.status = 'paid')
    ) t
    group by payer
  loop
    v_type := case when v_b.payer_mode = 'organizer' and r.payer = v_b.couple_id then 'final_payment' else 'guest_share' end;
    v_due := public.table_pay_due(v_b.id, r.payer);
    select id into v_payment from public.payments
    where booking_id = v_b.id and payer_id = r.payer and type::text = v_type and status = 'pending'
    order by created_at desc limit 1;
    if v_payment is null then
      if r.total > 0 then
        insert into public.payments (booking_id, payer_id, partner_id, type, amount, due_at, status)
        values (v_b.id, r.payer, v_b.partner_id, v_type::public.payment_type, r.total, v_due, 'pending')
        returning id into v_payment;
      end if;
    else
      update public.payments set amount = r.total, due_at = v_due, updated_at = now() where id = v_payment;
    end if;
    if v_payment is not null then
      v_payers := v_payers || r.payer;
      update public.booking_guest_choices c set payment_id = v_payment
      where c.booking_id = v_b.id and c.payer_id = r.payer
        and not exists (select 1 from public.payments p where p.id = c.payment_id and p.status = 'paid');
      update public.booking_guest_choices c set upgrade_payment_id = v_payment
      where c.booking_id = v_b.id and c.upgrade_payer = r.payer and c.upgrade_amount > 0
        and not exists (select 1 from public.payments p where p.id = c.upgrade_payment_id and p.status = 'paid');
      update public.booking_guest_choices c set extras_payment_id = v_payment
      where c.booking_id = v_b.id and c.extras_payer = r.payer
        and not exists (select 1 from public.payments p where p.id = c.extras_payment_id and p.status = 'paid');
      update public.booking_shared_takers t set payment_id = v_payment
      from public.booking_shared_items i
      where i.id = t.item_id and i.booking_id = v_b.id and t.profile_id = r.payer
        and not exists (select 1 from public.payments p where p.id = t.payment_id and p.status = 'paid');
    end if;
    v_payment := null;
  end loop;

  -- Quem já não tem nada para pagar: o pagamento por pagar sai.
  update public.payments p set status = 'failed', updated_at = now()
  where p.booking_id = v_b.id and p.status = 'pending'
    and p.type::text in ('guest_share', 'final_payment')
    and v_b.choice_mode = 'each'
    and not (p.payer_id = any(v_payers));
end;
$$;

-- ---------- 7. reservar mesa (uma só chamada no fim) ----------
create or replace function public.reserve_table(
  p_partner_id uuid,
  p_wedding_id uuid,
  p_event_date date,
  p_time time,
  p_people integer,
  p_payer_mode text,
  p_draft jsonb,
  p_message text default null
)
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_people integer := greatest(coalesce(p_people, 1), 1);
  v_mode text := coalesce(p_payer_mode, 'organizer');
  v_booking public.bookings%rowtype;
  v_quote public.quote_requests%rowtype;
  v_slot jsonb;
  v_status text;
  v_quote_id uuid;
  v_booking_id uuid;
  v_payment public.payments%rowtype;
begin
  if auth.uid() is null then raise exception 'forbidden' using errcode = '42501'; end if;
  if not public.wedding_can(p_wedding_id, 'conversas'::text) then raise exception 'forbidden' using errcode = '42501'; end if;
  if v_mode not in ('organizer', 'each') then raise exception 'validation_error' using errcode = '22023'; end if;
  if p_event_date is null or p_event_date < current_date then raise exception 'too_late' using errcode = 'P0003'; end if;
  -- Pelo menos 30 min antes da hora (pedido do Rafael, 2026-12-28).
  if public.table_event_start(p_event_date, p_time) < now() + interval '30 minutes' then
    raise exception 'too_late' using errcode = 'P0003';
  end if;
  if not public.is_partner_profile_visible(p_partner_id) then raise exception 'not_found' using errcode = 'P0002'; end if;
  if public.partner_blocked_by_secret(p_wedding_id, p_partner_id) then
    raise exception 'partner_unavailable' using errcode = 'P0010';
  end if;
  if not exists (
    select 1 from public.partner_service_packages
    where partner_id = p_partner_id and price_unit = 'person' and not is_starting_price and archived_at is null
  ) then
    raise exception 'no_menus' using errcode = 'P0002';
  end if;

  -- Os lugares contam-se um de cada vez.
  perform 1 from public.partner_profiles where id = p_partner_id for update;

  -- Já há mesa neste evento: atualiza a mesma (tocar outra vez em «Pagar»).
  select * into v_booking from public.bookings
  where wedding_id = p_wedding_id and partner_id = p_partner_id and choice_mode = 'each'
    and status in ('awaiting_deposit', 'confirmed')
  order by created_at desc limit 1;
  if found then
    if v_booking.choice_deadline is not null and current_date > v_booking.choice_deadline then
      raise exception 'closed' using errcode = 'P0001';
    end if;
    -- Mudou o dia, a hora, as pessoas ou quem paga («Mudar» no 16b).
    if v_booking.event_date is distinct from p_event_date or v_booking.event_time is distinct from p_time
       or coalesce(v_booking.people, 1) <> v_people or v_booking.payer_mode <> v_mode then
      if not public.is_event_organizer(p_wedding_id) then raise exception 'forbidden' using errcode = '42501'; end if;
      if exists (select 1 from public.payments where booking_id = v_booking.id and status = 'paid') then
        raise exception 'already_paid' using errcode = 'P0001';
      end if;
      v_slot := public.table_slot_status(p_partner_id, p_event_date, p_time, v_people, v_booking.id);
      if v_slot->>'status' = 'no_room' then raise exception 'no_room' using errcode = 'P0007'; end if;
      if v_slot->>'status' <> 'ok' then raise exception 'needs_request' using errcode = 'P0001'; end if;
      update public.bookings
        set event_date = p_event_date, event_time = p_time, people = v_people, payer_mode = v_mode,
            choice_deadline = p_event_date - 2,
            table_hold_until = case when p_event_date - 2 < current_date then now() + interval '15 minutes' end,
            updated_at = now()
      where id = v_booking.id;
    end if;
    perform public._apply_table_draft(v_booking.id, p_draft, auth.uid());
    v_booking_id := v_booking.id;
    v_status := 'confirmed';
  else
    select * into v_quote from public.quote_requests
    where wedding_id = p_wedding_id and partner_id = p_partner_id and choice_mode = 'each'
      and status in ('pending', 'viewed')
    order by created_at desc limit 1;

    v_slot := public.table_slot_status(p_partner_id, p_event_date, p_time, v_people);
    v_status := v_slot->>'status';
    if v_status = 'no_room' then raise exception 'no_room' using errcode = 'P0007'; end if;

    if v_quote.id is not null then
      update public.quote_requests
        set event_date = p_event_date, start_time = to_char(p_time, 'HH24:MI'), people = v_people, payer_mode = v_mode,
            table_draft = p_draft, updated_at = now()
      where id = v_quote.id;
      v_quote_id := v_quote.id;
    else
      insert into public.quote_requests (
        couple_id, wedding_id, partner_id, event_date, start_time, message, people, choice_mode, payer_mode, table_draft, status
      ) values (
        auth.uid(), p_wedding_id, p_partner_id, p_event_date, to_char(p_time, 'HH24:MI'), nullif(trim(coalesce(p_message, '')), ''),
        v_people, 'each', v_mode, p_draft,
        (case when v_status = 'ok' then 'accepted' else 'pending' end)::public.quote_request_status
      )
      returning id into v_quote_id;
    end if;

    if v_status = 'ok' then
      v_booking_id := public._create_table_booking(v_quote_id, 'couple');
      v_status := 'confirmed';
    else
      v_status := 'pending';
    end if;
  end if;

  if v_booking_id is not null then
    select * into v_payment from public.payments
    where booking_id = v_booking_id and payer_id = auth.uid() and status = 'pending'
      and type::text in ('guest_share', 'final_payment')
    order by created_at desc limit 1;
    if v_payment.id is null and v_mode = 'organizer' then
      select * into v_payment from public.payments
      where booking_id = v_booking_id and payer_id = (select couple_id from public.bookings where id = v_booking_id)
        and status = 'pending' and type::text = 'final_payment'
      order by created_at desc limit 1;
    end if;
  end if;

  return jsonb_build_object(
    'status', v_status,
    'booking_id', v_booking_id,
    'quote_id', coalesce(v_quote_id, (select pr.quote_request_id from public.bookings b join public.proposals pr on pr.id = b.proposal_id where b.id = v_booking_id)),
    'payment_id', v_payment.id,
    'amount', coalesce(v_payment.amount, 0),
    'pay_opens_on', p_event_date - 60,
    'pay_until', case when v_booking_id is not null then public.table_pay_due(v_booking_id, auth.uid())
                      else (p_event_date - 1)::timestamptz end,
    -- Em cima da hora: paga-se já (sem «Pagar mais tarde»).
    'pay_now', p_event_date - 2 < current_date,
    'hold_until', (select table_hold_until from public.bookings where id = v_booking_id)
  );
end;
$$;

grant execute on function public.reserve_table(uuid, uuid, date, time, integer, text, jsonb, text) to authenticated;
grant execute on function public.table_slot_status(uuid, date, time, integer, uuid) to authenticated;
grant execute on function public.extra_qty_mode(uuid, uuid, boolean) to authenticated;
revoke execute on function public._create_table_booking(uuid, text) from public, anon, authenticated;
revoke execute on function public._apply_table_draft(uuid, jsonb, uuid) from public, anon, authenticated;

-- ---------- 8. o restaurante aceita um grupo ----------
-- Já não fica só um jantar por dia; os menus guardados no pedido entram.
create or replace function public.accept_table_request(p_quote_request_id uuid)
returns uuid
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_quote public.quote_requests%rowtype;
begin
  select * into v_quote from public.quote_requests where id = p_quote_request_id for update;
  if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
  if v_quote.partner_id <> auth.uid() then raise exception 'forbidden' using errcode = '42501'; end if;
  if v_quote.status not in ('pending', 'viewed') then raise exception 'invalid_state' using errcode = 'P0001'; end if;
  if v_quote.choice_mode <> 'each' then raise exception 'invalid_state' using errcode = 'P0001'; end if;
  if public.partner_blocked_by_secret(v_quote.wedding_id, v_quote.partner_id) then
    raise exception 'partner_unavailable' using errcode = 'P0010';
  end if;
  if exists (select 1 from public.bookings where wedding_id = v_quote.wedding_id and partner_id = v_quote.partner_id
             and status in ('awaiting_deposit', 'confirmed', 'completed')) then
    raise exception 'already_booked_with_partner' using errcode = 'P0008';
  end if;
  return public._create_table_booking(p_quote_request_id, 'partner');
end;
$$;

-- ---------- 9. aviso ao restaurante ----------
-- A mesa confirmada logo é uma reserva, não um pedido de orçamento.
create or replace function public.notify_quote_request()
returns trigger
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  if new.choice_mode = 'each' then
    insert into public.notifications (partner_id, type, title, subtitle, body, link)
    values (new.partner_id, 'quote_request',
            case when new.status = 'accepted' then 'Nova reserva de mesa' else 'Pedido de mesa' end,
            public.couple_label(new.wedding_id),
            concat_ws(', ', public.fmt_data(new.event_date), nullif(new.start_time, ''),
                      coalesce(new.people, 1) || case when coalesce(new.people, 1) = 1 then ' pessoa' else ' pessoas' end),
            '/partner-requests');
    return new;
  end if;
  insert into public.notifications (partner_id, type, title, subtitle, body, link)
  values (new.partner_id, 'quote_request', 'Novo pedido de orçamento', public.couple_label(new.wedding_id),
          coalesce(nullif(concat_ws(' · ', public.fmt_data(new.event_date), left(nullif(trim(new.message), ''), 100)), ''),
                   'Abre para ver o pedido.'),
          '/partner-requests');
  return new;
end;
$$;

-- ---------- 10. a minha parte também com o «Para dividir» ----------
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
  select id, status, event_date, event_time into b from public.bookings where id = p_booking_id;
  if b.id is null then return null; end if;

  select coalesce(jsonb_agg(l order by l->>'order'), '[]'::jsonb) into lines
  from (
    select jsonb_build_object(
             'order', '0' || c.created_at::text,
             'label', coalesce(c.package_snapshot->>'name', 'Menu') ||
                      case when c.profile_id = me then ', o teu'
                           when c.profile_id is null and c.guest_id is null and c.companion_id is null then ', sem nome'
                           else ', o d' || case when lower(coalesce(c.person_name, '')) ~ 'a$' then 'a ' else 'o ' end
                                || coalesce(nullif(split_part(trim(c.person_name), ' ', 1), ''), 'convidado') end,
             'amount', coalesce(c.amount, 0) + coalesce(c.upgrade_amount, 0)) as l
    from public.booking_guest_choices c
    where c.booking_id = p_booking_id and coalesce(c.payer_id, c.profile_id) = me
    union all
    select jsonb_build_object(
             'order', '1' || c.created_at::text,
             'label', coalesce((select string_agg(x->>'name' || case when coalesce((x->>'qty')::int, 1) > 1 then ', ' || (x->>'qty') else '' end, ', ')
                                from jsonb_array_elements(coalesce(c.extras_snapshot, '[]'::jsonb)) x), 'Extras')
                      || case when c.profile_id = me then ', para ti' else '' end,
             'amount', c.extras_amount) as l
    from public.booking_guest_choices c
    where c.booking_id = p_booking_id and coalesce(c.extras_payer, c.payer_id, c.profile_id) = me
      and coalesce(c.extras_amount, 0) > 0
    union all
    select jsonb_build_object(
             'order', '2' || i.created_at::text,
             'label', coalesce(i.snapshot->>'name', 'Para dividir') || ', para dividir',
             'amount', t.amount) as l
    from public.booking_shared_takers t join public.booking_shared_items i on i.id = t.item_id
    where i.booking_id = p_booking_id and t.profile_id = me and t.amount > 0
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
    'full_refund_until', public.table_full_refund_until(p_booking_id, last_paid),
    -- A partir daqui (24 h antes do jantar) já não há reembolso.
    'no_refund_from', case when b.event_date is null then null
                           else public.table_event_start(b.event_date, b.event_time) - interval '24 hours' end,
    'can_cancel', b.status in ('confirmed', 'awaiting_deposit') and (b.event_date is null or b.event_date >= current_date)
  );
end;
$$;

-- ---------- 11. os «Lugares» editam-se pelo próprio restaurante ----------
-- (as colunas novas seguem as regras de escrita de partner_profiles.)

-- ---------- 12. em cima da hora: mesa guardada 15 min e cancelar ----------
-- (a expire_overdue_bookings é a que está em produção, com a mesa guardada
-- antes do «resto não pago».)
create or replace function public.expire_overdue_bookings()
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  r record;
begin
  with expired as (
    update public.bookings
    set status = 'expired'
    where status = 'awaiting_deposit' and hold_expires_at < now()
    returning id
  )
  insert into public.booking_events (booking_id, event_type, old_status, new_status, actor_type)
  select id, 'hold_expired', 'awaiting_deposit', 'expired', 'system' from expired;

  update public.payments
  set status = 'failed', updated_at = now()
  where type = 'deposit' and status = 'pending'
    and booking_id in (select id from public.bookings where status = 'expired');

  -- 274: mesa em cima da hora que ninguém pagou nos 15 min — liberta-se.
  for r in
    select b.id as booking_id, b.wedding_id, b.partner_id, b.private_owner
    from public.bookings b
    where b.status = 'confirmed' and b.table_hold_until is not null and b.table_hold_until < now()
      and not exists (select 1 from public.payments p where p.booking_id = b.id and p.status = 'paid')
      -- um pagamento a meio (o popup da Stripe aberto) tem mais 30 min
      and not exists (select 1 from public.payments p where p.booking_id = b.id and p.status = 'pending'
                        and p.provider_payment_id is not null and p.updated_at > now() - interval '30 minutes')
    for update of b
  loop
    update public.bookings set status = 'expired', table_hold_until = null, updated_at = now() where id = r.booking_id;
    insert into public.booking_events (booking_id, event_type, old_status, new_status, actor_type)
    values (r.booking_id, 'table_hold_expired', 'confirmed', 'expired', 'system');
    update public.payments set status = 'failed', updated_at = now()
    where booking_id = r.booking_id and status in ('pending', 'overdue');
    perform public.set_private_context(null);
    insert into public.notifications (wedding_id, profile_id, type, title, body, link)
    values (r.wedding_id, r.private_owner, 'booking_cancelled', 'Mesa libertada',
            'Não foi paga nos 15 minutos e a mesa ficou livre. Podes reservar outra vez.', '/bookings');
    insert into public.notifications (wedding_id, partner_id, type, title, subtitle, body)
    values (r.wedding_id, r.partner_id, 'booking_cancelled', 'Reserva sem efeito',
            public.couple_label(r.wedding_id),
            'Não pagaram nos 15 minutos. A mesa ficou livre.');
  end loop;

  -- Restante não pago a tempo (só os criados com esta regra: prazo
  -- depois de 2026-11-20). O sinal não é devolvido.
  for r in
    select pay.id as payment_id, b.id as booking_id, b.status, b.wedding_id, b.partner_id, b.private_owner
    from public.payments pay
    join public.bookings b on b.id = pay.booking_id
    where pay.type = 'final_payment' and pay.status = 'pending'
      and pay.due_at < now() and pay.due_at > '2026-11-21'::timestamptz
      and b.status = 'confirmed'
    for update of b
  loop
    update public.bookings set status = 'cancelled_by_couple', cancelled_at = now() where id = r.booking_id;
    insert into public.booking_events (booking_id, event_type, old_status, new_status, actor_type, metadata)
    values (r.booking_id, 'final_payment_missed', r.status, 'cancelled_by_couple', 'system',
            jsonb_build_object('refund_deposit', false, 'refund_final', false));
    update public.payments set status = 'failed', updated_at = now()
    where booking_id = r.booking_id and status in ('pending', 'overdue');
    perform public.set_private_context(null);
    insert into public.notifications (wedding_id, profile_id, type, title, body, link)
    values (r.wedding_id, r.private_owner, 'booking_cancelled', 'Reserva cancelada',
            'O resto não foi pago até ao prazo e a reserva foi cancelada. O sinal não é devolvido.', '/bookings');
    insert into public.notifications (wedding_id, partner_id, type, title, subtitle, body)
    values (r.wedding_id, r.partner_id, 'booking_cancelled', 'Reserva cancelada',
            public.couple_label(r.wedding_id),
            'O organizador não pagou o resto até ao prazo. A data fica livre e o sinal fica contigo.');
  end loop;
end;
$$;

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
  select id, status, event_date, event_time, couple_id into b from public.bookings where id = p_booking_id for update;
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
  -- Pago há 48 h ou menos (e a mais de 48 h do jantar): tudo de volta;
  -- depois, 20 % ficam para o restaurante (e a taxa de serviço não volta).
  keep := case when oldest is null or now() <= public.table_full_refund_until(p_booking_id, oldest) then 0 else 20 end;
  -- A menos de 24 h do jantar já não há reembolso (pedido do Rafael, 2026-12-28).
  if b.event_date is not null and now() > public.table_event_start(b.event_date, b.event_time) - interval '24 hours' then
    keep := 100;
    ids := null;
  end if;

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


grant execute on function public.table_pay_due(uuid, uuid) to authenticated;
grant execute on function public.table_full_refund_until(uuid, timestamptz) to authenticated;

insert into public.applied_migrations (id) values ('275') on conflict do nothing;

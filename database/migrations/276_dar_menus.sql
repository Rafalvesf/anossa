-- 276 · Dar os menus pagos sem nome (pedido do Rafael, 2026-12-26/28;
-- mockups 41c, 41d, «Organizador, Convidados» e «Convidado com o menu dado»).
--   * Quem pagou menus sem nome (`booking_guest_choices` sem pessoa) vê-os em
--     «MENUS POR DAR» e dá-os: a quem segue (`give_menu`) ou por link
--     (`create_menu_link`): o link é só desses menus e cada um serve uma vez;
--     quem o abre fica com um (`claim_menu_link`). Um link com vários menus é
--     o «Dar os N de uma vez».
--   * Quem recebe passa a convidado do evento (se ainda não era), recebe um
--     aviso e vê o menu em ecrã inteiro ao abrir a app, uma vez
--     (`my_given_menus` / `seen_given_menu`).
--   * «Com menu» / «Sem menu» na aba Convidados (`event_menu_holders`) e
--     «O teu menu, já pago» no painel do convidado (`my_event_menus`).
-- Corre depois da 275.

alter table public.booking_guest_choices
  add column if not exists given_at timestamptz,
  add column if not exists given_by uuid references public.profiles(id) on delete set null,
  add column if not exists given_seen_at timestamptz;

create table if not exists public.menu_gift_links (
  token text primary key default replace(gen_random_uuid()::text, '-', ''),
  booking_id uuid not null references public.bookings(id) on delete cascade,
  choice_ids uuid[] not null,
  created_by uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.menu_gift_links enable row level security;
-- Sem políticas: só pelas funções de baixo.

-- Um menu que ainda não é de ninguém e que eu paguei.
create or replace function public._menu_is_mine_to_give(c public.booking_guest_choices)
returns boolean language sql stable set search_path = public, pg_temp as $$
  select c.profile_id is null and c.guest_id is null and c.companion_id is null
     and c.payer_id = auth.uid();
$$;

-- Os menus por dar de um evento, um grupo por menu igual.
create or replace function public.my_unnamed_menus(p_wedding_id uuid)
returns table (booking_id uuid, package_id uuid, name text, partner_name text, partner_logo text,
               choice_ids uuid[], qty integer, all_paid boolean)
language sql stable security definer set search_path = public, pg_temp as $$
  select b.id, c.package_id, coalesce(c.package_snapshot->>'name', 'Menu'), pp.business_name, pp.cover_photo_url,
         array_agg(c.id order by c.created_at), count(*)::int,
         bool_and(exists (select 1 from public.payments p where p.id = c.payment_id and p.status = 'paid'))
  from public.booking_guest_choices c
  join public.bookings b on b.id = c.booking_id
  left join public.partner_profiles pp on pp.id = b.partner_id
  where b.wedding_id = p_wedding_id
    and b.status in ('awaiting_deposit', 'confirmed')
    and c.payer_id = auth.uid()
    and c.profile_id is null and c.guest_id is null and c.companion_id is null
  group by b.id, c.package_id, c.package_snapshot->>'name', pp.business_name, pp.cover_photo_url
  order by 3;
$$;

-- Quem já tem menu no evento (para «Com menu» / «Sem menu»).
create or replace function public.event_menu_holders(p_wedding_id uuid)
returns table (guest_id uuid, profile_id uuid, name text)
language sql stable security definer set search_path = public, pg_temp as $$
  select c.guest_id, c.profile_id, coalesce(c.package_snapshot->>'name', 'Menu')
  from public.booking_guest_choices c
  join public.bookings b on b.id = c.booking_id
  where b.wedding_id = p_wedding_id
    and b.status in ('awaiting_deposit', 'confirmed', 'completed')
    and (c.guest_id is not null or c.profile_id is not null)
    and public.wedding_can(p_wedding_id, 'convidados'::text);
$$;

-- O convidado do evento para esta pessoa (cria-o, já confirmado, se faltar).
create or replace function public._menu_guest_for(p_wedding_id uuid, p_profile_id uuid)
returns uuid language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_guest uuid;
begin
  select id into v_guest from public.guests
  where wedding_id = p_wedding_id and linked_profile_id = p_profile_id
  order by created_at limit 1;
  if v_guest is null then
    insert into public.guests (wedding_id, full_name, linked_profile_id, rsvp_status, rsvp_responded_at)
    values (p_wedding_id,
            coalesce(nullif(trim((select full_name from public.profiles where id = p_profile_id)), ''), 'Convidado'),
            p_profile_id, 'confirmed', now())
    returning id into v_guest;
  end if;
  return v_guest;
end;
$$;

-- Passa o menu para a pessoa (o organizador dá-o, ou quem abre o link).
create or replace function public._assign_menu(p_choice_id uuid, p_profile_id uuid, p_given_by uuid, p_seen boolean, p_allergies text)
returns void language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_c public.booking_guest_choices%rowtype;
  v_b public.bookings%rowtype;
  v_guest uuid;
begin
  select * into v_c from public.booking_guest_choices where id = p_choice_id for update;
  select * into v_b from public.bookings where id = v_c.booking_id;
  v_guest := public._menu_guest_for(v_b.wedding_id, p_profile_id);
  if exists (
    select 1 from public.booking_guest_choices c
    where c.booking_id = v_c.booking_id and c.id <> v_c.id
      and (c.guest_id = v_guest or c.profile_id = p_profile_id)
  ) then
    raise exception 'already_has_menu' using errcode = 'P0001';
  end if;
  update public.booking_guest_choices
     set guest_id = v_guest, profile_id = p_profile_id,
         given_at = now(), given_by = p_given_by,
         given_seen_at = case when p_seen then now() end,
         allergies = coalesce(nullif(trim(coalesce(p_allergies, '')), ''), allergies),
         updated_at = now()
   where id = p_choice_id;
end;
$$;

create or replace function public.give_menu(p_choice_id uuid, p_profile_id uuid)
returns void language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_c public.booking_guest_choices%rowtype;
  v_b public.bookings%rowtype;
  v_from text;
begin
  if auth.uid() is null then raise exception 'forbidden' using errcode = '42501'; end if;
  select * into v_c from public.booking_guest_choices where id = p_choice_id for update;
  if v_c.id is null then raise exception 'not_found' using errcode = 'P0002'; end if;
  if not public._menu_is_mine_to_give(v_c) then raise exception 'forbidden' using errcode = '42501'; end if;
  if p_profile_id is null or p_profile_id = auth.uid() then raise exception 'validation_error' using errcode = '22023'; end if;
  select * into v_b from public.bookings where id = v_c.booking_id;
  if v_b.status not in ('awaiting_deposit', 'confirmed') then raise exception 'invalid_state' using errcode = 'P0001'; end if;

  perform public._assign_menu(p_choice_id, p_profile_id, auth.uid(), false, null);
  -- Tira-o dos links que já havia.
  update public.menu_gift_links set choice_ids = array_remove(choice_ids, p_choice_id)
   where booking_id = v_c.booking_id and p_choice_id = any(choice_ids);

  select split_part(coalesce(full_name, ''), ' ', 1) into v_from from public.profiles where id = auth.uid();
  insert into public.notifications (wedding_id, profile_id, type, title, subtitle, body, link)
  values (v_b.wedding_id, p_profile_id, 'menu_given',
          coalesce(nullif(v_from, ''), 'Alguém') || ' pagou-te o ' || coalesce(v_c.package_snapshot->>'name', 'menu'),
          left(public.couple_label(v_b.wedding_id), 120),
          'Diz as tuas alergias e, se quiseres, junta bebidas e sobremesas.', '/meus-eventos');
end;
$$;

-- Um link para estes menus (um ou vários, da mesma reserva).
create or replace function public.create_menu_link(p_choice_ids uuid[])
returns text language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_booking uuid;
  v_n int;
  v_token text;
begin
  if auth.uid() is null then raise exception 'forbidden' using errcode = '42501'; end if;
  if p_choice_ids is null or cardinality(p_choice_ids) = 0 then raise exception 'validation_error' using errcode = '22023'; end if;
  select min(c.booking_id::text)::uuid, count(*) into v_booking, v_n
  from public.booking_guest_choices c
  where c.id = any(p_choice_ids) and public._menu_is_mine_to_give(c);
  if v_n <> cardinality(p_choice_ids)
     or (select count(distinct booking_id) from public.booking_guest_choices where id = any(p_choice_ids)) <> 1 then
    raise exception 'forbidden' using errcode = '42501';
  end if;
  insert into public.menu_gift_links (booking_id, choice_ids, created_by)
  values (v_booking, p_choice_ids, auth.uid())
  returning token into v_token;
  return v_token;
end;
$$;

-- O que o link mostra antes de entrar (também sem conta).
create or replace function public.menu_link_info(p_token text)
returns jsonb language sql stable security definer set search_path = public, pg_temp as $$
  select jsonb_build_object(
    'giver', split_part(coalesce(pr.full_name, ''), ' ', 1),
    'menu', (select coalesce(c.package_snapshot->>'name', 'Menu') from public.booking_guest_choices c
             where c.id = any(l.choice_ids) and c.profile_id is null and c.guest_id is null and c.companion_id is null
             order by c.created_at limit 1),
    'left', (select count(*) from public.booking_guest_choices c
             where c.id = any(l.choice_ids) and c.profile_id is null and c.guest_id is null and c.companion_id is null),
    'event', public.couple_label(b.wedding_id),
    'partner', pp.business_name,
    'partner_logo', pp.cover_photo_url,
    'date', b.event_date,
    'time', b.event_time,
    'wedding_id', b.wedding_id,
    'active', b.status in ('awaiting_deposit', 'confirmed')
  )
  from public.menu_gift_links l
  join public.bookings b on b.id = l.booking_id
  left join public.profiles pr on pr.id = l.created_by
  left join public.partner_profiles pp on pp.id = b.partner_id
  where l.token = p_token;
$$;

-- Quem abre o link fica com um dos menus livres.
create or replace function public.claim_menu_link(p_token text, p_allergies text default null)
returns jsonb language plpgsql security definer set search_path = public, pg_temp as $$
declare
  v_l public.menu_gift_links%rowtype;
  v_b public.bookings%rowtype;
  v_choice uuid;
  v_name text;
  v_me text;
begin
  if auth.uid() is null then raise exception 'forbidden' using errcode = '42501'; end if;
  select * into v_l from public.menu_gift_links where token = p_token for update;
  if v_l.token is null then raise exception 'not_found' using errcode = 'P0002'; end if;
  select * into v_b from public.bookings where id = v_l.booking_id;
  if v_b.status not in ('awaiting_deposit', 'confirmed') then raise exception 'invalid_state' using errcode = 'P0001'; end if;
  if v_l.created_by = auth.uid() then raise exception 'own_link' using errcode = 'P0001'; end if;

  select c.id, coalesce(c.package_snapshot->>'name', 'menu') into v_choice, v_name
  from public.booking_guest_choices c
  where c.id = any(v_l.choice_ids) and c.payer_id = v_l.created_by
    and c.profile_id is null and c.guest_id is null and c.companion_id is null
  order by c.created_at limit 1 for update;
  if v_choice is null then raise exception 'link_used' using errcode = 'P0001'; end if;

  perform public._assign_menu(v_choice, auth.uid(), v_l.created_by, true, p_allergies);
  update public.menu_gift_links set choice_ids = array_remove(choice_ids, v_choice) where token = p_token;

  select split_part(coalesce(full_name, ''), ' ', 1) into v_me from public.profiles where id = auth.uid();
  insert into public.notifications (wedding_id, profile_id, type, title, subtitle, body, link)
  values (v_b.wedding_id, v_l.created_by, 'menu_claimed',
          coalesce(nullif(v_me, ''), 'Alguém') || ' ficou com o ' || v_name,
          left(public.couple_label(v_b.wedding_id), 120), 'Pelo link que enviaste.', '/meus-eventos');
  return jsonb_build_object('wedding_id', v_b.wedding_id, 'booking_id', v_b.id, 'choice_id', v_choice);
end;
$$;

-- Os menus que me deram e ainda não vi (o ecrã inteiro ao abrir a app).
create or replace function public.my_given_menus()
returns table (choice_id uuid, wedding_id uuid, menu text, giver text, event text, partner_name text,
               partner_logo text, event_date date, event_time time)
language sql stable security definer set search_path = public, pg_temp as $$
  select c.id, b.wedding_id, coalesce(c.package_snapshot->>'name', 'Menu'),
         split_part(coalesce(pr.full_name, ''), ' ', 1), public.couple_label(b.wedding_id),
         pp.business_name, pp.cover_photo_url, b.event_date, b.event_time
  from public.booking_guest_choices c
  join public.bookings b on b.id = c.booking_id
  left join public.profiles pr on pr.id = c.given_by
  left join public.partner_profiles pp on pp.id = b.partner_id
  where c.profile_id = auth.uid() and c.given_at is not null and c.given_seen_at is null
    and b.status in ('awaiting_deposit', 'confirmed')
  order by c.given_at desc;
$$;

create or replace function public.seen_given_menu(p_choice_id uuid, p_allergies text default null)
returns void language sql security definer set search_path = public, pg_temp as $$
  update public.booking_guest_choices
     set given_seen_at = coalesce(given_seen_at, now()),
         allergies = coalesce(nullif(trim(coalesce(p_allergies, '')), ''), allergies),
         updated_at = now()
   where id = p_choice_id and profile_id = auth.uid();
$$;

-- O meu menu neste evento (o «O teu menu, já pago» do convidado).
create or replace function public.my_event_menus(p_wedding_id uuid)
returns table (choice_id uuid, booking_id uuid, menu text, partner_name text, partner_logo text,
               paid boolean, paid_by_me boolean, payer_name text)
language sql stable security definer set search_path = public, pg_temp as $$
  select c.id, b.id, coalesce(c.package_snapshot->>'name', 'Menu'), pp.business_name, pp.cover_photo_url,
         exists (select 1 from public.payments p where p.id = c.payment_id and p.status = 'paid'),
         c.payer_id = auth.uid(),
         split_part(coalesce(pr.full_name, ''), ' ', 1)
  from public.booking_guest_choices c
  join public.bookings b on b.id = c.booking_id
  left join public.partner_profiles pp on pp.id = b.partner_id
  left join public.profiles pr on pr.id = c.payer_id
  where b.wedding_id = p_wedding_id
    and b.status in ('awaiting_deposit', 'confirmed')
    and (c.profile_id = auth.uid()
         or c.guest_id in (select g.id from public.guests g where g.wedding_id = p_wedding_id and g.linked_profile_id = auth.uid()));
$$;

revoke execute on function public._menu_is_mine_to_give(public.booking_guest_choices) from public, anon, authenticated;
revoke execute on function public._menu_guest_for(uuid, uuid) from public, anon, authenticated;
revoke execute on function public._assign_menu(uuid, uuid, uuid, boolean, text) from public, anon, authenticated;
grant execute on function public.my_unnamed_menus(uuid) to authenticated;
grant execute on function public.event_menu_holders(uuid) to authenticated;
grant execute on function public.give_menu(uuid, uuid) to authenticated;
grant execute on function public.create_menu_link(uuid[]) to authenticated;
grant execute on function public.menu_link_info(text) to anon, authenticated;
grant execute on function public.claim_menu_link(text, text) to authenticated;
grant execute on function public.my_given_menus() to authenticated;
grant execute on function public.seen_given_menu(uuid, text) to authenticated;
grant execute on function public.my_event_menus(uuid) to authenticated;

insert into public.applied_migrations (id) values ('276') on conflict do nothing;

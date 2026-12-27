-- ============================================================
-- 269 · Menus, extras, secções, partes, grupos e custo (bloco 1)
-- ============================================================
--
-- Pedidos do Rafael (2026-12-27, mockups 08, 42, 42a–e, 43, 44, 44a–c,
-- 44′, 44″, 44‴ e o DESIGN.md):
--
--   * Apagar um menu ou um extra arquiva-o (`archived_at`): deixa de
--     aparecer, mas as reservas que já o têm ficam como estão.
--   * Grupos: o grupo define-se nos Lugares (`group_threshold`, «Aceitas tu
--     a partir de», 9 por omissão). Cada menu pode ser «Menu de grupo»
--     (`is_group`), «Só para grupos» (`group_only`) e ter um preço para
--     grupos (`group_price`, vazio = o de sempre). O `choose_menus` usa-o.
--   * IVA por menu e extra (`vat_rate`: 13 % comida, 23 % bebidas; o
--     restaurante muda), para a margem sem IVA.
--   * Secções criadas e partes (`partner_extra_groups`): Entradas, Bebidas
--     e Sobremesas ficam sempre; «Outros» passa a uma secção criada com o
--     mesmo nome. Um extra pode estar em várias secções ou partes
--     (`partner_extra_placements`).
--   * O que inclui / não inclui / inclui também nos grupos, a partir dos
--     extras ou de secções inteiras (`partner_package_extra_links`), com
--     «1 por pessoa» ou «À discrição» durante N horas. O que vem incluído
--     no menu não se paga (`choose_menus`).
--   * Custo e margem (só o restaurante vê): ingredientes, quanto leva cada
--     menu ou extra e a margem que quer.
-- ============================================================

begin;

-- ---------- grupos (Lugares) ----------
alter table public.partner_profiles
  add column if not exists group_threshold integer not null default 9;
do $$ begin
  alter table public.partner_profiles add constraint partner_profiles_group_threshold_check
    check (group_threshold between 2 and 200);
exception when duplicate_object then null; end $$;

-- ---------- menus ----------
alter table public.partner_service_packages
  add column if not exists archived_at timestamptz,
  add column if not exists is_group boolean not null default false,
  add column if not exists group_only boolean not null default false,
  add column if not exists group_price numeric(10,2),
  add column if not exists vat_rate numeric(4,2) not null default 13;
do $$ begin
  alter table public.partner_service_packages add constraint partner_service_packages_group_price_check
    check (group_price is null or group_price >= 0);
exception when duplicate_object then null; end $$;
do $$ begin
  alter table public.partner_service_packages add constraint partner_service_packages_vat_check
    check (vat_rate in (0, 6, 13, 23));
exception when duplicate_object then null; end $$;
do $$ begin
  alter table public.partner_service_packages add constraint partner_service_packages_group_only_check
    check (not group_only or is_group);
exception when duplicate_object then null; end $$;

-- ---------- extras ----------
alter table public.partner_service_extras
  add column if not exists archived_at timestamptz,
  add column if not exists vat_rate numeric(4,2) not null default 13;
do $$ begin
  alter table public.partner_service_extras add constraint partner_service_extras_vat_check
    check (vat_rate in (0, 6, 13, 23));
exception when duplicate_object then null; end $$;
update public.partner_service_extras set vat_rate = 23 where section = 'drinks' and vat_rate = 13;

-- ---------- secções criadas e partes ----------
create table if not exists public.partner_extra_groups (
  id uuid primary key default gen_random_uuid(),
  partner_id uuid not null references public.partner_profiles(id) on delete cascade,
  -- 'section' = secção criada; 'part' = parte de uma secção (fixa ou criada).
  kind text not null check (kind in ('section', 'part')),
  -- Parte de uma secção fixa: a secção ('starters' | 'drinks' | 'desserts').
  base text check (base in ('starters', 'drinks', 'desserts')),
  -- Parte de uma secção criada: a secção.
  parent_id uuid references public.partner_extra_groups(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 40),
  position integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check (
    (kind = 'section' and base is null and parent_id is null)
    or (kind = 'part' and ((base is not null) <> (parent_id is not null)))
  )
);
create index if not exists partner_extra_groups_partner_idx on public.partner_extra_groups (partner_id, position);

create table if not exists public.partner_extra_placements (
  id uuid primary key default gen_random_uuid(),
  extra_id uuid not null references public.partner_service_extras(id) on delete cascade,
  -- Uma secção fixa inteira, ou uma secção criada / parte (group_id).
  base text check (base in ('starters', 'drinks', 'desserts')),
  group_id uuid references public.partner_extra_groups(id) on delete cascade,
  check ((base is not null) <> (group_id is not null))
);
create unique index if not exists partner_extra_placements_uniq
  on public.partner_extra_placements (extra_id, coalesce(base, ''), coalesce(group_id, '00000000-0000-0000-0000-000000000000'::uuid));

-- O que inclui, não inclui e inclui também nos grupos.
create table if not exists public.partner_package_extra_links (
  id uuid primary key default gen_random_uuid(),
  package_id uuid not null references public.partner_service_packages(id) on delete cascade,
  relation text not null check (relation in ('includes', 'excludes', 'group_includes')),
  extra_id uuid references public.partner_service_extras(id) on delete cascade,
  base text check (base in ('starters', 'drinks', 'desserts')),
  group_id uuid references public.partner_extra_groups(id) on delete cascade,
  -- Só nos «Vem incluído»: um por pessoa ou à discrição durante N horas.
  qty_mode text not null default 'per_person' check (qty_mode in ('per_person', 'open')),
  open_hours numeric(4,1) check (open_hours is null or open_hours > 0),
  position integer not null default 0,
  created_at timestamptz not null default now(),
  check (num_nonnulls(extra_id, base, group_id) = 1)
);
create index if not exists partner_package_extra_links_pkg_idx on public.partner_package_extra_links (package_id, relation);
create index if not exists partner_package_extra_links_extra_idx on public.partner_package_extra_links (extra_id);

alter table public.partner_extra_groups enable row level security;
alter table public.partner_extra_placements enable row level security;
alter table public.partner_package_extra_links enable row level security;

drop policy if exists "Extra groups visible with profile" on public.partner_extra_groups;
create policy "Extra groups visible with profile" on public.partner_extra_groups for select
  using (partner_id = auth.uid() or public.is_partner_profile_visible(partner_id) or public.is_admin());
drop policy if exists "Owner manages extra groups" on public.partner_extra_groups;
create policy "Owner manages extra groups" on public.partner_extra_groups for all
  using (partner_id = auth.uid()) with check (partner_id = auth.uid());

drop policy if exists "Extra placements visible with profile" on public.partner_extra_placements;
create policy "Extra placements visible with profile" on public.partner_extra_placements for select
  using (exists (select 1 from public.partner_service_extras e where e.id = extra_id
                 and (e.partner_id = auth.uid() or public.is_partner_profile_visible(e.partner_id) or public.is_admin())));
drop policy if exists "Owner manages extra placements" on public.partner_extra_placements;
create policy "Owner manages extra placements" on public.partner_extra_placements for all
  using (exists (select 1 from public.partner_service_extras e where e.id = extra_id and e.partner_id = auth.uid()))
  with check (
    exists (select 1 from public.partner_service_extras e where e.id = extra_id and e.partner_id = auth.uid())
    and (group_id is null or exists (select 1 from public.partner_extra_groups g where g.id = group_id and g.partner_id = auth.uid()))
  );

drop policy if exists "Package links visible with profile" on public.partner_package_extra_links;
create policy "Package links visible with profile" on public.partner_package_extra_links for select
  using (exists (select 1 from public.partner_service_packages p where p.id = package_id
                 and (p.partner_id = auth.uid() or public.is_partner_profile_visible(p.partner_id) or public.is_admin())));
drop policy if exists "Owner manages package links" on public.partner_package_extra_links;
create policy "Owner manages package links" on public.partner_package_extra_links for all
  using (exists (select 1 from public.partner_service_packages p where p.id = package_id and p.partner_id = auth.uid()))
  with check (
    exists (select 1 from public.partner_service_packages p where p.id = package_id and p.partner_id = auth.uid())
    and (extra_id is null or exists (select 1 from public.partner_service_extras e where e.id = extra_id and e.partner_id = auth.uid()))
    and (group_id is null or exists (select 1 from public.partner_extra_groups g where g.id = group_id and g.partner_id = auth.uid()))
  );

grant select, insert, update, delete on public.partner_extra_groups, public.partner_extra_placements, public.partner_package_extra_links to authenticated;
grant select on public.partner_extra_groups, public.partner_extra_placements, public.partner_package_extra_links to anon;

-- «Outros» passa a uma secção criada, com o mesmo nome (os extras ficam nela).
insert into public.partner_extra_groups (partner_id, kind, name, position)
select distinct e.partner_id, 'section', 'Outros', 100
from public.partner_service_extras e
where e.section = 'other'
  and not exists (select 1 from public.partner_extra_groups g where g.partner_id = e.partner_id and g.kind = 'section' and g.name = 'Outros');
insert into public.partner_extra_placements (extra_id, group_id)
select e.id, g.id from public.partner_service_extras e
join public.partner_extra_groups g on g.partner_id = e.partner_id and g.kind = 'section' and g.name = 'Outros'
where e.section = 'other'
on conflict do nothing;
-- Os das secções fixas também ficam com o seu sítio.
insert into public.partner_extra_placements (extra_id, base)
select e.id, e.section from public.partner_service_extras e
where e.section in ('starters', 'drinks', 'desserts')
on conflict do nothing;

-- Vem incluído no menu? (o extra, a sua secção fixa, uma secção criada ou uma parte onde está).
create or replace function public.extra_included_in(p_extra_id uuid, p_package_id uuid, p_is_group boolean)
returns boolean
language sql
stable
security definer
set search_path = public, pg_temp
as $$
  select exists (
    select 1 from public.partner_package_extra_links l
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
      )
  );
$$;
revoke execute on function public.extra_included_in(uuid, uuid, boolean) from public, anon;
grant execute on function public.extra_included_in(uuid, uuid, boolean) to authenticated;

-- ---------- custo e margem (só o restaurante) ----------
create table if not exists public.partner_ingredients (
  id uuid primary key default gen_random_uuid(),
  partner_id uuid not null references public.partner_profiles(id) on delete cascade,
  name text not null check (char_length(trim(name)) between 1 and 60),
  unit_price numeric(10,2) not null check (unit_price >= 0),
  -- Preço por kg, litro ou unidade.
  unit text not null check (unit in ('kg', 'l', 'un')),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index if not exists partner_ingredients_partner_idx on public.partner_ingredients (partner_id);

create table if not exists public.partner_item_ingredients (
  id uuid primary key default gen_random_uuid(),
  partner_id uuid not null references public.partner_profiles(id) on delete cascade,
  package_id uuid references public.partner_service_packages(id) on delete cascade,
  extra_id uuid references public.partner_service_extras(id) on delete cascade,
  ingredient_id uuid not null references public.partner_ingredients(id) on delete cascade,
  -- Quanto leva por dose, na unidade do ingrediente (kg, l ou un.).
  qty numeric(10,4) not null check (qty > 0),
  position integer not null default 0,
  check ((package_id is not null) <> (extra_id is not null))
);
create index if not exists partner_item_ingredients_item_idx on public.partner_item_ingredients (partner_id, package_id, extra_id);

create table if not exists public.partner_item_targets (
  partner_id uuid not null references public.partner_profiles(id) on delete cascade,
  package_id uuid references public.partner_service_packages(id) on delete cascade,
  extra_id uuid references public.partner_service_extras(id) on delete cascade,
  target_margin numeric(5,2) not null check (target_margin between 0 and 99),
  check ((package_id is not null) <> (extra_id is not null))
);
create unique index if not exists partner_item_targets_uniq
  on public.partner_item_targets (coalesce(package_id, extra_id));

alter table public.partner_ingredients enable row level security;
alter table public.partner_item_ingredients enable row level security;
alter table public.partner_item_targets enable row level security;
drop policy if exists "Owner manages ingredients" on public.partner_ingredients;
create policy "Owner manages ingredients" on public.partner_ingredients for all
  using (partner_id = auth.uid()) with check (partner_id = auth.uid());
drop policy if exists "Owner manages item ingredients" on public.partner_item_ingredients;
create policy "Owner manages item ingredients" on public.partner_item_ingredients for all
  using (partner_id = auth.uid()) with check (
    partner_id = auth.uid()
    and exists (select 1 from public.partner_ingredients i where i.id = ingredient_id and i.partner_id = auth.uid())
    and (package_id is null or exists (select 1 from public.partner_service_packages p where p.id = package_id and p.partner_id = auth.uid()))
    and (extra_id is null or exists (select 1 from public.partner_service_extras e where e.id = extra_id and e.partner_id = auth.uid()))
  );
drop policy if exists "Owner manages item targets" on public.partner_item_targets;
create policy "Owner manages item targets" on public.partner_item_targets for all
  using (partner_id = auth.uid()) with check (partner_id = auth.uid());
grant select, insert, update, delete on public.partner_ingredients, public.partner_item_ingredients, public.partner_item_targets to authenticated;

-- ---------- escolher os menus: grupos, arquivados e incluídos ----------
create or replace function public.choose_menus(p_booking_id uuid, p_people jsonb, p_extra_ids uuid[])
returns jsonb
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_b public.bookings%rowtype;
  v_org boolean;
  v_item jsonb;
  v_key text;
  v_person record;
  v_mine boolean;
  v_menu boolean;
  v_pkg public.partner_service_packages%rowtype;
  v_has_pkg boolean;
  v_has_allergies boolean;
  v_extras jsonb := '[]'::jsonb;
  v_extras_total numeric(12,2) := 0;
  v_self text;
  v_self_person record;
  v_extras_payer uuid;
  v_payment public.payments%rowtype;
  v_cur public.booking_guest_choices%rowtype;
  v_upgrade boolean;
  v_price numeric(10,2);
  v_threshold integer;
  v_is_group boolean;
  v_my_pkg uuid;
begin
  select * into v_b from public.bookings where id = p_booking_id for update;
  if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
  if not public.is_event_member(v_b.wedding_id) then raise exception 'forbidden' using errcode = '42501'; end if;
  if v_b.choice_mode <> 'each' or v_b.status <> 'confirmed' then raise exception 'invalid_state' using errcode = 'P0001'; end if;
  if v_b.choice_deadline is not null and current_date > v_b.choice_deadline then
    raise exception 'closed' using errcode = 'P0001';
  end if;
  if v_b.payer_mode = 'organizer' and exists (
    select 1 from public.payments where booking_id = v_b.id and type = 'final_payment' and status = 'paid'
  ) then
    raise exception 'closed' using errcode = 'P0001';
  end if;
  if jsonb_typeof(coalesce(p_people, '[]'::jsonb)) <> 'array' then
    raise exception 'validation_error' using errcode = '22023';
  end if;
  v_org := public.is_event_organizer(v_b.wedding_id);
  -- 269: o grupo define-se nos Lugares («Aceitas tu a partir de», 9 por omissão).
  select coalesce(group_threshold, 9) into v_threshold from public.partner_profiles where id = v_b.partner_id;
  v_is_group := coalesce(v_b.people, 1) >= coalesce(v_threshold, 9);

  for v_item in select * from jsonb_array_elements(coalesce(p_people, '[]'::jsonb)) loop
    v_key := v_item->>'key';
    select * into v_person from public.event_menu_people(v_b.wedding_id) p where p.person_key = v_key;
    if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
    v_mine := coalesce(v_person.profile_id = auth.uid(), false)
              or (v_key like 'c:%' and coalesce(v_person.owner_profile_id = auth.uid(), false));
    v_menu := public.can_choose_menu(v_b, v_key, v_person.owner_profile_id);
    v_has_pkg := nullif(v_item->>'package_id', '') is not null;
    v_has_allergies := v_item ? 'allergies' and jsonb_typeof(v_item->'allergies') = 'string';
    -- Trocar o menu que outro paga (pedido 2026-11-22): só por um do mesmo
    -- valor ou mais caro, e a diferença paga-a quem troca.
    v_upgrade := v_has_pkg and not v_menu;
    if v_upgrade and not v_mine then raise exception 'forbidden' using errcode = '42501'; end if;
    if v_has_allergies and not (v_mine or v_menu) then raise exception 'forbidden' using errcode = '42501'; end if;
    if not v_has_pkg and not v_has_allergies then continue; end if;

    if v_has_pkg then
      if not v_upgrade and exists (
        select 1 from public.booking_guest_choices c join public.payments p on p.id = c.payment_id
        where c.booking_id = v_b.id and c.person_key = v_key and p.status = 'paid'
      ) then
        raise exception 'already_paid' using errcode = 'P0001';
      end if;
      select * into v_pkg from public.partner_service_packages
      where id = (v_item->>'package_id')::uuid and partner_id = v_b.partner_id and archived_at is null;
      if not found then raise exception 'not_found' using errcode = 'P0002'; end if;
      -- 269: menus «Só para grupos» só a partir do número dos Lugares; nos
      -- grupos, o preço de grupo (vazio = o de sempre).
      if v_pkg.group_only and not v_is_group then raise exception 'group_only' using errcode = '22023'; end if;
      v_price := case when v_pkg.is_group and v_is_group and v_pkg.group_price is not null then v_pkg.group_price else v_pkg.price end;
    end if;

    if v_upgrade then
      select * into v_cur from public.booking_guest_choices where booking_id = v_b.id and person_key = v_key for update;
      if not found or v_cur.package_id is null then
        raise exception 'menu_not_chosen' using errcode = 'P0001';
      end if;
      if exists (select 1 from public.payments p where p.id = v_cur.upgrade_payment_id and p.status = 'paid') then
        raise exception 'already_paid' using errcode = 'P0001';
      end if;
      if v_price < v_cur.amount then
        raise exception 'cheaper_menu' using errcode = '22023';
      end if;
      update public.booking_guest_choices
        set base_package_id = coalesce(base_package_id, package_id),
            package_id = v_pkg.id,
            package_snapshot = jsonb_build_object('id', v_pkg.id, 'name', v_pkg.name, 'description', v_pkg.description,
                                                  'price', v_price, 'price_unit', v_pkg.price_unit,
                                                  'includes', to_jsonb(v_pkg.includes), 'excludes', v_pkg.excludes),
            upgrade_amount = v_price - amount,
            upgrade_payer = case when v_price > amount then auth.uid() end,
            allergies = case when v_has_allergies then trim(v_item->>'allergies') else allergies end,
            updated_at = now()
      where id = v_cur.id;
      continue;
    end if;

    insert into public.booking_guest_choices (
      booking_id, profile_id, guest_id, companion_id, person_name, chosen_by, payer_id,
      package_id, package_snapshot, allergies, amount
    ) values (
      v_b.id,
      case when v_key like 'p:%' then substr(v_key, 3)::uuid else v_person.profile_id end,
      case when v_key like 'g:%' then substr(v_key, 3)::uuid end,
      case when v_key like 'c:%' then substr(v_key, 3)::uuid end,
      v_person.name,
      auth.uid(),
      public.menu_payer(v_b, v_key, v_person.owner_profile_id),
      case when v_has_pkg then v_pkg.id end,
      case when v_has_pkg then jsonb_build_object('id', v_pkg.id, 'name', v_pkg.name, 'description', v_pkg.description,
                                                  'price', v_price, 'price_unit', v_pkg.price_unit,
                                                  'includes', to_jsonb(v_pkg.includes), 'excludes', v_pkg.excludes)
           else '{}'::jsonb end,
      case when v_has_allergies then trim(v_item->>'allergies') end,
      case when v_has_pkg then v_price else 0 end
    )
    on conflict (booking_id, person_key) do update
      set package_id = case when v_has_pkg then excluded.package_id else public.booking_guest_choices.package_id end,
          package_snapshot = case when v_has_pkg then excluded.package_snapshot else public.booking_guest_choices.package_snapshot end,
          amount = case when v_has_pkg then excluded.amount else public.booking_guest_choices.amount end,
          base_package_id = case when v_has_pkg then null else public.booking_guest_choices.base_package_id end,
          upgrade_amount = case when v_has_pkg then 0 else public.booking_guest_choices.upgrade_amount end,
          upgrade_payer = case when v_has_pkg then null else public.booking_guest_choices.upgrade_payer end,
          allergies = case when v_has_allergies then excluded.allergies else public.booking_guest_choices.allergies end,
          person_name = excluded.person_name,
          chosen_by = case when v_has_pkg then excluded.chosen_by else public.booking_guest_choices.chosen_by end,
          payer_id = excluded.payer_id,
          updated_at = now();
  end loop;

  -- Os meus extras: na minha linha; paga-os quem os junta (com «Pagamos
  -- nós», os organizadores juntam para a conta deles).
  if p_extra_ids is not null then
    select * into v_self_person from public.event_menu_people(v_b.wedding_id) p where p.profile_id = auth.uid() limit 1;
    v_self := coalesce(v_self_person.person_key, 'p:' || auth.uid()::text);
    if v_self_person.person_key is null and not v_org then raise exception 'forbidden' using errcode = '42501'; end if;
    if exists (
      select 1 from public.booking_guest_choices c join public.payments p on p.id = c.extras_payment_id
      where c.booking_id = v_b.id and c.person_key = v_self and p.status = 'paid'
    ) then
      raise exception 'already_paid' using errcode = 'P0001';
    end if;

    -- 269: o que vem incluído no meu menu (ou, nos grupos, «Inclui também»)
    -- não se paga: fica no pedido a 0 €.
    select c.package_id into v_my_pkg from public.booking_guest_choices c
    where c.booking_id = v_b.id and c.person_key = v_self;

    select coalesce(jsonb_agg(jsonb_build_object(
             'id', e.id, 'name', e.name, 'details', to_jsonb(e.details),
             'price', x.price, 'price_unit', e.price_unit,
             'included', x.price = 0 and e.price > 0) order by e.position, e.name), '[]'::jsonb),
           coalesce(sum(x.price), 0)
      into v_extras, v_extras_total
    from public.partner_service_extras e
    cross join lateral (
      select case when v_my_pkg is not null and public.extra_included_in(e.id, v_my_pkg, v_is_group)
                  then 0::numeric(10,2) else e.price end as price
    ) x
    where e.partner_id = v_b.partner_id and e.id = any(p_extra_ids) and e.archived_at is null;

    v_extras_payer := case when v_b.payer_mode = 'organizer' and v_org then v_b.couple_id else auth.uid() end;

    insert into public.booking_guest_choices (
      booking_id, profile_id, guest_id, person_name, chosen_by, payer_id,
      extras_snapshot, extras_amount, extras_payer
    ) values (
      v_b.id,
      case when v_self like 'p:%' then substr(v_self, 3)::uuid else auth.uid() end,
      case when v_self like 'g:%' then substr(v_self, 3)::uuid end,
      v_self_person.name, auth.uid(),
      public.menu_payer(v_b, v_self, auth.uid()),
      v_extras, v_extras_total, v_extras_payer
    )
    on conflict (booking_id, person_key) do update
      set extras_snapshot = excluded.extras_snapshot,
          extras_amount = excluded.extras_amount,
          extras_payer = excluded.extras_payer,
          updated_at = now();
  end if;

  perform public.refresh_menu_payments(v_b.id);

  select * into v_payment from public.payments
  where booking_id = v_b.id and payer_id = auth.uid() and status = 'pending'
    and type::text in ('guest_share', 'final_payment')
  order by created_at desc limit 1;

  return jsonb_build_object('payment_id', v_payment.id, 'amount', coalesce(v_payment.amount, 0));
end;
$$;

grant execute on function public.choose_menus(uuid, jsonb, uuid[]) to authenticated;

insert into public.applied_migrations (id) values ('269') on conflict do nothing;

commit;

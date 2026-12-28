-- ============================================================
-- Restaurante de teste: «Tasca do Bairro (teste)», com menus, extras e fotos
-- (pedido do Rafael, 2026-12-28, para testar o reservar mesa).
-- ============================================================
-- Corre-se no SQL Editor. Pode correr-se mais de uma vez (não duplica).
-- - A conta do email abaixo passa a PARCEIRO (deixa de ser utilizador).
-- - O perfil fica «pending_review»: para aparecer na app, ativa os
--   pagamentos na app (Ganhos › Pagamentos, Stripe) e aprova-o no admin.
-- - Os Lugares (lugares, pessoas por hora) só ficam com a migração 274;
--   sem ela, a mesa é sempre «Pedido enviado».
-- - Fotos de exemplo do Unsplash.

do $$
declare
  v_email text := 'rafaelalves2mil1@gmail.com';
  v_id uuid;
  v_cat uuid;
  m_tasca uuid; m_pet uuid; m_cri uuid; m_grupo uuid;
  x_agua uuid; x_sumo uuid; x_pao uuid; x_sangria uuid;
  img text := 'https://images.unsplash.com/';
  q text := '?w=1600&q=80&auto=format&fit=crop';
begin
  select id into v_id from auth.users where lower(email) = lower(v_email);
  if v_id is null then raise exception 'Conta não encontrada: %', v_email; end if;
  select id into v_cat from public.partner_categories where slug = 'restaurants';

  update public.profiles set role = 'partner', onboarding_completed = true,
         full_name = case when coalesce(full_name, '') = '' then 'Tasca do Bairro' else full_name end
   where id = v_id;

  insert into public.partner_profiles (
    id, business_name, business_type, description, years_experience, service_areas, nationwide,
    city, region, country, address_line, postal_code, latitude, longitude,
    cover_photo_url, status, pricing_mode, offerings, final_payment_days, opening_hours,
    group_threshold, submitted_at
  ) values (
    v_id, 'Tasca do Bairro (teste)', 'company',
    'Cozinha portuguesa de sempre em Alfama: petiscos para partilhar, peixe grelhado e vinho da casa. Mesas para grupos e jantares de aniversário.',
    12, '{Lisboa}', false,
    'Lisboa', 'Lisboa', 'PT', 'Rua da Tasca 12', '1100-001', 38.7116, -9.1300,
    img || 'photo-1555396273-367ea4eb4db5' || q, 'pending_review', 'packages',
    '{"Petiscos","Peixe grelhado","Grupos"}', 2,
    '{"1":{"from":"12:00","to":"23:00"},"2":{"from":"12:00","to":"23:00"},"3":{"from":"12:00","to":"23:00"},"4":{"from":"12:00","to":"23:30"},"5":{"from":"12:00","to":"23:59"},"6":{"from":"12:00","to":"23:59"}}'::jsonb,
    9, now()
  )
  on conflict (id) do update set
    business_name = excluded.business_name, description = excluded.description,
    cover_photo_url = excluded.cover_photo_url, pricing_mode = 'packages',
    opening_hours = excluded.opening_hours, city = excluded.city, region = excluded.region,
    address_line = excluded.address_line, postal_code = excluded.postal_code,
    latitude = excluded.latitude, longitude = excluded.longitude;

  -- Lugares (migração 274): 40 lugares, 30 pessoas por hora, 2 h de mesa.
  if exists (select 1 from information_schema.columns
             where table_schema = 'public' and table_name = 'partner_profiles' and column_name = 'seats_total') then
    execute 'update public.partner_profiles set seats_total = 40, covers_per_hour = 30, table_minutes = 120 where id = $1' using v_id;
  end if;

  if v_cat is not null then
    insert into public.partner_profile_categories (partner_id, category_id, starting_price)
    values (v_id, v_cat, 9) on conflict do nothing;
  end if;

  insert into public.partner_verification (partner_id, tax_id, billing_address)
  values (v_id, '509' || lpad((abs(hashtext(v_id::text)) % 1000000)::text, 6, '0'), 'Rua da Tasca 12, 1100-001 Lisboa')
  on conflict (partner_id) do nothing;

  -- Menus (por pessoa)
  select id into m_tasca from public.partner_service_packages where partner_id = v_id and name = 'Menu Tasca' and archived_at is null;
  if m_tasca is null then
    insert into public.partner_service_packages (partner_id, name, description, price, price_unit, position, includes, image_url, vat_rate)
    values (v_id, 'Menu Tasca', 'O prato do dia com bebida e café', 18, 'person', 0,
            '{"Prato do dia","Uma bebida","Café"}', img || 'photo-1544025162-d76694265947' || q, 13)
    returning id into m_tasca;
  end if;
  select id into m_pet from public.partner_service_packages where partner_id = v_id and name = 'Menu Petiscos' and archived_at is null;
  if m_pet is null then
    insert into public.partner_service_packages (partner_id, name, description, price, price_unit, position, includes, image_url, vat_rate)
    values (v_id, 'Menu Petiscos', 'Cinco petiscos para partilhar', 22, 'person', 1,
            '{"5 petiscos para partilhar","Uma bebida"}', img || 'photo-1515443961218-a51367888e4b' || q, 13)
    returning id into m_pet;
  end if;
  select id into m_cri from public.partner_service_packages where partner_id = v_id and name = 'Menu Criança' and archived_at is null;
  if m_cri is null then
    insert into public.partner_service_packages (partner_id, name, description, price, price_unit, position, includes, image_url, vat_rate)
    values (v_id, 'Menu Criança', 'Prato pequeno, sumo e gelado', 9, 'person', 2,
            '{"Prato pequeno","Gelado"}', img || 'photo-1565299624946-b28f40a0ae38' || q, 13)
    returning id into m_cri;
  end if;
  select id into m_grupo from public.partner_service_packages where partner_id = v_id and name = 'Menu de Grupo' and archived_at is null;
  if m_grupo is null then
    insert into public.partner_service_packages (partner_id, name, description, price, price_unit, position, includes, image_url, vat_rate, is_group, group_only, group_price)
    values (v_id, 'Menu de Grupo', 'Entradas, prato, sobremesa e vinho', 25, 'person', 3,
            '{"Entradas para partilhar","Prato à escolha","Sobremesa"}', img || 'photo-1414235077428-338989a2e8c0' || q, 13, true, true, 22)
    returning id into m_grupo;
  end if;

  -- Extras por secção (só se ainda não houver nenhum)
  if not exists (select 1 from public.partner_service_extras where partner_id = v_id and archived_at is null) then
    insert into public.partner_service_extras (partner_id, name, price, price_unit, section, position, image_url, vat_rate, drink_kind) values
      (v_id, 'Pão e azeitonas',  2.5,  'unit', 'starters', 0, img || 'photo-1509440159596-0249088772ff' || q, 13, null),
      (v_id, 'Queijo da Serra',  7.5,  'unit', 'starters', 1, img || 'photo-1486297678162-eb2a19b0a32d' || q, 13, null),
      (v_id, 'Pica-pau',         9,    'unit', 'starters', 2, img || 'photo-1529692236671-f1f6cf9683ba' || q, 13, null),
      (v_id, 'Água das Pedras',  2,    'unit', 'drinks',   0, img || 'photo-1523362628745-0c100150b504' || q, 13, 'other'),
      (v_id, 'Sumo natural',     3,    'unit', 'drinks',   1, img || 'photo-1600271886742-f049cd451bba' || q, 13, 'other'),
      (v_id, 'Coca-Cola',        2.5,  'unit', 'drinks',   2, img || 'photo-1554866585-cd94860890b7' || q, 23, 'soft'),
      (v_id, 'Vinho da casa, copo', 3, 'unit', 'drinks',   3, img || 'photo-1510812431401-41d2bd2722f3' || q, 23, 'alcohol'),
      (v_id, 'Sangria, jarro',   14,   'unit', 'drinks',   4, img || 'photo-1546171753-97d7676e4602' || q, 23, 'alcohol'),
      (v_id, 'Mousse de chocolate', 4, 'unit', 'desserts', 0, img || 'photo-1541783245831-57d6fb0926d3' || q, 13, null),
      (v_id, 'Arroz doce',       3.5,  'unit', 'desserts', 1, img || 'photo-1488477181946-6428a0291777' || q, 13, null),
      (v_id, 'Pastel de nata',   1.5,  'unit', 'desserts', 2, img || 'photo-1600626333400-5c4e6c4e7a8c' || q, 13, null);
  end if;

  select id into x_agua from public.partner_service_extras where partner_id = v_id and name = 'Água das Pedras' and archived_at is null;
  select id into x_sumo from public.partner_service_extras where partner_id = v_id and name = 'Sumo natural' and archived_at is null;
  select id into x_pao from public.partner_service_extras where partner_id = v_id and name = 'Pão e azeitonas' and archived_at is null;
  select id into x_sangria from public.partner_service_extras where partner_id = v_id and name = 'Sangria, jarro' and archived_at is null;

  -- O que vem incluído: água no Tasca e no Petiscos (1 por pessoa), sumo no
  -- Criança; no menu de grupo, pão à discrição e um jarro de sangria.
  if not exists (select 1 from public.partner_package_extra_links where package_id in (m_tasca, m_pet, m_cri, m_grupo)) then
    insert into public.partner_package_extra_links (package_id, relation, extra_id, qty_mode, position) values
      (m_tasca, 'includes', x_agua, 'per_person', 0),
      (m_pet,   'includes', x_agua, 'per_person', 0),
      (m_cri,   'includes', x_sumo, 'per_person', 0),
      (m_grupo, 'group_includes', x_pao, 'open', 0),
      (m_grupo, 'group_includes', x_sangria, 'per_person', 1);
  end if;

  -- Fotos do perfil
  if not exists (select 1 from public.partner_portfolio_items where partner_id = v_id) then
    insert into public.partner_portfolio_items (partner_id, media_url, position) values
      (v_id, img || 'photo-1555396273-367ea4eb4db5' || q, 0),
      (v_id, img || 'photo-1517248135467-4c7edcad34c4' || q, 1),
      (v_id, img || 'photo-1544025162-d76694265947' || q, 2),
      (v_id, img || 'photo-1515443961218-a51367888e4b' || q, 3),
      (v_id, img || 'photo-1510812431401-41d2bd2722f3' || q, 4),
      (v_id, img || 'photo-1414235077428-338989a2e8c0' || q, 5);
  end if;

  raise notice 'Tasca do Bairro (teste) pronta para %', v_email;
end;
$$;

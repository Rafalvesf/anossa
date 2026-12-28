-- 273 · Avaliações com 4 critérios, fotos e apagar (pedido do Rafael,
-- 2026-12-27/28; mockups 50 «Como correu?», 50b «A tua avaliação», 50c
-- «Apagar a tua avaliação?» e 16g «A TUA AVALIAÇÃO» no perfil).
--   * Comida, Atendimento, Ambiente e Qualidade e preço (1 a 5); a nota
--     geral (`rating`) passa a ser a média arredondada, e `rating_avg` a
--     média com casas decimais (4,3).
--   * Até 6 fotos (`photos`, caminhos no balde público `review-photos`, na
--     pasta de quem avalia).
--   * O comentário até 1000 caracteres.
--   * `submit_review_v2` / `update_review_v2` e `delete_review` (só quem
--     escreveu). As antigas continuam a funcionar.

alter table public.reviews
  add column if not exists rating_food smallint,
  add column if not exists rating_service smallint,
  add column if not exists rating_ambience smallint,
  add column if not exists rating_value smallint,
  add column if not exists rating_avg numeric(3,2),
  add column if not exists photos text[] not null default '{}';

do $$ begin
  alter table public.reviews add constraint reviews_criteria_check check (
    (rating_food is null or rating_food between 1 and 5) and
    (rating_service is null or rating_service between 1 and 5) and
    (rating_ambience is null or rating_ambience between 1 and 5) and
    (rating_value is null or rating_value between 1 and 5));
exception when duplicate_object then null; end $$;
do $$ begin
  alter table public.reviews add constraint reviews_photos_max check (coalesce(array_length(photos, 1), 0) <= 6);
exception when duplicate_object then null; end $$;

-- Balde das fotos das avaliações: público para ler; cada um só escreve e
-- apaga na sua pasta.
insert into storage.buckets (id, name, public) values ('review-photos', 'review-photos', true)
on conflict (id) do nothing;
do $$ begin
  create policy "Review photos upload own" on storage.objects for insert to authenticated
    with check (bucket_id = 'review-photos' and (storage.foldername(name))[1] = (select auth.uid())::text);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy "Review photos update own" on storage.objects for update to authenticated
    using (bucket_id = 'review-photos' and (storage.foldername(name))[1] = (select auth.uid())::text);
exception when duplicate_object then null; end $$;
do $$ begin
  create policy "Review photos delete own" on storage.objects for delete to authenticated
    using (bucket_id = 'review-photos' and (storage.foldername(name))[1] = (select auth.uid())::text);
exception when duplicate_object then null; end $$;

create or replace function public._review_check(p_food smallint, p_service smallint, p_ambience smallint, p_value smallint, p_comment text, p_photos text[])
returns numeric
language plpgsql
immutable
set search_path = public, pg_temp
as $$
begin
  if p_food is null or p_service is null or p_ambience is null or p_value is null
     or least(p_food, p_service, p_ambience, p_value) < 1 or greatest(p_food, p_service, p_ambience, p_value) > 5 then
    raise exception 'validation_error' using errcode = '22023';
  end if;
  if length(coalesce(p_comment, '')) > 1000 or coalesce(array_length(p_photos, 1), 0) > 6 then
    raise exception 'validation_error' using errcode = '22023';
  end if;
  return round((p_food + p_service + p_ambience + p_value)::numeric / 4, 2);
end;
$$;

create or replace function public.submit_review_v2(
  p_booking_id uuid, p_food smallint, p_service smallint, p_ambience smallint, p_value smallint,
  p_comment text default null, p_photos text[] default '{}')
returns uuid
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_avg numeric;
  v_id uuid;
  me uuid := auth.uid();
begin
  v_avg := public._review_check(p_food, p_service, p_ambience, p_value, p_comment, p_photos);
  if exists (select 1 from unnest(coalesce(p_photos, '{}')) ph where split_part(ph, '/', 1) <> me::text) then
    raise exception 'forbidden' using errcode = '42501';
  end if;
  -- As regras de sempre (só quem organizou, depois do dia, uma por reserva).
  v_id := public.submit_review(p_booking_id, round(v_avg)::smallint, p_comment);
  update public.reviews
     set rating_food = p_food, rating_service = p_service, rating_ambience = p_ambience, rating_value = p_value,
         rating_avg = v_avg, photos = coalesce(p_photos, '{}')
   where id = v_id;
  return v_id;
end;
$$;

create or replace function public.update_review_v2(
  p_review_id uuid, p_food smallint, p_service smallint, p_ambience smallint, p_value smallint,
  p_comment text default null, p_photos text[] default '{}')
returns void
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v_avg numeric;
  me uuid := auth.uid();
begin
  v_avg := public._review_check(p_food, p_service, p_ambience, p_value, p_comment, p_photos);
  if exists (select 1 from unnest(coalesce(p_photos, '{}')) ph where split_part(ph, '/', 1) <> me::text) then
    raise exception 'forbidden' using errcode = '42501';
  end if;
  perform public.update_review(p_review_id, round(v_avg)::smallint, p_comment);
  update public.reviews
     set rating_food = p_food, rating_service = p_service, rating_ambience = p_ambience, rating_value = p_value,
         rating_avg = v_avg, photos = coalesce(p_photos, '{}'), updated_at = now()
   where id = p_review_id;
end;
$$;

create or replace function public.delete_review(p_review_id uuid)
returns text[]
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  v record;
begin
  select id, couple_id, photos into v from public.reviews where id = p_review_id for update;
  if v.id is null then raise exception 'not_found' using errcode = 'P0002'; end if;
  if v.couple_id is distinct from auth.uid() then raise exception 'forbidden' using errcode = '42501'; end if;
  delete from public.reviews where id = p_review_id;
  -- As fotos apagam-se a seguir, na app (a pasta é de quem escreveu).
  return v.photos;
end;
$$;

revoke all on function public._review_check(smallint, smallint, smallint, smallint, text, text[]) from public;
revoke all on function public.submit_review_v2(uuid, smallint, smallint, smallint, smallint, text, text[]) from public;
revoke all on function public.update_review_v2(uuid, smallint, smallint, smallint, smallint, text, text[]) from public;
revoke all on function public.delete_review(uuid) from public;
grant execute on function public.submit_review_v2(uuid, smallint, smallint, smallint, smallint, text, text[]) to authenticated;
grant execute on function public.update_review_v2(uuid, smallint, smallint, smallint, smallint, text, text[]) to authenticated;
grant execute on function public.delete_review(uuid) to authenticated;

insert into public.applied_migrations (id) values ('273') on conflict do nothing;

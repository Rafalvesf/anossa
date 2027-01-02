-- 278 · Ligar e desligar o separador Explorar no admin (pedido do Rafael,
-- 2027-01-02: «no admin faz uma secção para desligar a aba de explorar,
-- visto que vamos fazer o piloto apenas de parceiros (restaurantes)»).
-- Desligado, a navbar da app e da web não mostra o Explorar e quem abria a
-- app nele vai para os Parceiros. O «Só restaurantes» do piloto desliga-o.
begin;

alter table public.platform_settings
  add column if not exists explore_enabled boolean not null default true;

insert into public.applied_migrations (id) values ('278') on conflict do nothing;
commit;

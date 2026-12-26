-- 267 · Taxa de serviço sem o teto dos 2 000 € (pedido do Rafael,
-- 2026-12-26: «remove o cap de 2000 euros»).
-- Antes a percentagem baixava acima de 2 000 € (organizador 4 % → 3 %,
-- parceiro 4 % → 0 %). Agora é a mesma em todo o valor da reserva:
--   * quem paga: 4 % + 1 € (cartões do Reino Unido 5 % + 1 €, de fora da
--     Europa 6 % + 1 €);
--   * parceiro: 4 % + 1 € (Premium 2 %), 0,50 € fixos nos pedidos até 15 €.
-- O valor fixo, os descontos (convites, vales, Premium) e o destaque não mudam.
begin;

update public.platform_settings
   set organizer_fee_tiers = '[{"pct":4,"up_to":null}]'::jsonb,
       partner_fee_tiers   = '[{"pct":4,"up_to":null}]'::jsonb,
       region_fees = '{
         "EEA":   {"organizer":[{"pct":4,"up_to":null}]},
         "GB":    {"organizer":[{"pct":5,"up_to":null}]},
         "OTHER": {"organizer":[{"pct":6,"up_to":null}]}
       }'::jsonb,
       updated_at = now()
 where id = 1;

alter table public.platform_settings
  alter column region_fees set default '{
    "EEA":   {"organizer":[{"pct":4,"up_to":null}]},
    "GB":    {"organizer":[{"pct":5,"up_to":null}]},
    "OTHER": {"organizer":[{"pct":6,"up_to":null}]}
  }'::jsonb;

insert into public.applied_migrations (id) values ('267') on conflict do nothing;

commit;

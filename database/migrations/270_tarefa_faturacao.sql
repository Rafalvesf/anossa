-- 270 · Tarefa IMPORTANTE no «Pendentes» do admin: a faturação (pedido do
-- Rafael, 2026-12-27; mockups 41f′, 41h, 41h′ e 41h″). Só junta a tarefa.
insert into public.admin_tasks (title, detail, area, owner, sort)
select
  'IMPORTANTE: faturação antes de cobrar a sério',
  'Falta: 1) conta InvoiceXpress da empresa e os segredos INVOICEXPRESS_ACCOUNT e INVOICEXPRESS_API_KEY no Supabase (Edge Functions, Secrets; nunca no chat); 2) dados verdadeiros da empresa (nome, NIF, morada) no InvoiceXpress e nos Termos; 3) confirmar com o contabilista o IVA de 23 % na taxa de serviço, a fatura mensal do plano e que a fatura da refeição é do restaurante; 4) depois, ligar aos programas dos restaurantes.',
  'Pagamentos e faturação',
  'tu',
  0
where not exists (
  select 1 from public.admin_tasks where title = 'IMPORTANTE: faturação antes de cobrar a sério'
);

insert into public.applied_migrations (id) values ('270') on conflict do nothing;

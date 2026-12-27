-- 270 · Tarefa IMPORTANTE no «Pendentes» do admin: a faturação (pedido do
-- Rafael, 2026-12-27; mockups 41f′, 41h, 41h′ e 41h″). Só junta a tarefa.
insert into public.admin_tasks (title, detail, area, owner, sort)
select
  'IMPORTANTE: faturação antes de cobrar a sério',
  'A app já tem a ligação ao InvoiceXpress (função issue-commission-invoices, de hora a hora): passa a fatura-recibo da taxa de serviço a quem paga (com o NIF dos dados de faturação) e a da taxa da À Nossa! ao parceiro, e notas de crédito nos reembolsos. Ainda não saiu nenhuma fatura porque falta: 1) criar a conta InvoiceXpress da empresa e pôr os segredos INVOICEXPRESS_ACCOUNT e INVOICEXPRESS_API_KEY no Supabase (Edge Functions, Secrets; nunca no chat); 2) os dados verdadeiros da empresa (nome, NIF, morada) no InvoiceXpress e nos Termos; 3) confirmar com o contabilista: o IVA a 23 % na taxa de serviço, a fatura do plano aos restaurantes uma vez por mês e que os restaurantes passam a fatura da refeição no programa deles (a app só dá o comprovativo, que não é fatura); 4) depois: ligar a app aos programas dos restaurantes para a fatura da refeição sair sozinha.',
  'Pagamentos e faturação',
  'tu',
  0
where not exists (
  select 1 from public.admin_tasks where title = 'IMPORTANTE: faturação antes de cobrar a sério'
);

insert into public.applied_migrations (id) values ('270') on conflict do nothing;

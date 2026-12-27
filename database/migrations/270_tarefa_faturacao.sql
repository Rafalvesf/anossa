-- 270 · Tarefa IMPORTANTE no «Pendentes» do admin: a faturação (pedido do
-- Rafael, 2026-12-27; mockups 41f′, 41h, 41h′ e 41h″). Só junta a tarefa.
insert into public.admin_tasks (title, detail, area, owner, sort)
select
  'IMPORTANTE: faturação antes de cobrar a sério',
  '1) Escolher um programa de faturação certificado pela AT com API (Moloni, InvoiceXpress, Vendus…) e ligá-lo à app: a cada pagamento sai sozinha a fatura-recibo da taxa de serviço da À Nossa! (mockup 41h″), com o NIF do cliente, a série e o ATCUD, e fica comunicada às Finanças. A chave fica nos Secrets do Supabase, nunca no chat. 2) Pôr os dados verdadeiros da empresa (nome, NIF, morada) na fatura. 3) Confirmar com o contabilista: o IVA a 23 % na taxa de serviço; a fatura do plano aos restaurantes uma vez por mês; os restaurantes passam a fatura da refeição no programa deles (a app só dá o comprovativo, que não é fatura). 4) Depois: ligar a app aos programas dos restaurantes para a fatura da refeição sair sozinha.',
  'Pagamentos e faturação',
  'tu',
  0
where not exists (
  select 1 from public.admin_tasks where title = 'IMPORTANTE: faturação antes de cobrar a sério'
);

insert into public.applied_migrations (id) values ('270') on conflict do nothing;

-- 002: Segurança (RLS) do MIP DOCUMENTOS
create or replace function is_gestor() returns boolean
language sql security definer stable as $$
  select exists(select 1 from app_users where auth_id = auth.uid() and role = 'gestor');
$$;

alter table companies enable row level security;
alter table documents enable row level security;
alter table renewals enable row level security;
alter table app_users enable row level security;
alter table audit_log enable row level security;

drop policy if exists "acesso_demo" on companies;
drop policy if exists "acesso_demo" on documents;
drop policy if exists "acesso_demo" on renewals;
drop policy if exists "acesso_demo" on app_users;
drop policy if exists "acesso_demo" on audit_log;

create policy "ler"     on companies for select to authenticated using (true);
create policy "inserir" on companies for insert to authenticated with check (true);
create policy "editar"  on companies for update to authenticated using (true) with check (true);
create policy "apagar"  on companies for delete to authenticated using (is_gestor());

create policy "ler"     on documents for select to authenticated using (true);
create policy "inserir" on documents for insert to authenticated with check (true);
create policy "editar"  on documents for update to authenticated using (true) with check (true);
create policy "apagar"  on documents for delete to authenticated using (is_gestor());

create policy "ler"     on renewals for select to authenticated using (true);
create policy "inserir" on renewals for insert to authenticated with check (true);
create policy "apagar"  on renewals for delete to authenticated using (is_gestor());

create policy "perfil_proprio" on app_users for select to authenticated
  using (auth_id = auth.uid());

create policy "ler"     on audit_log for select to authenticated using (true);
create policy "inserir" on audit_log for insert to authenticated with check (true);

-- ============================================================
-- MIP DOCUMENTOS — PRODUÇÃO
-- Autenticação real (Supabase Auth) + permissões apertadas (RLS)
-- Correr no SQL Editor do Supabase
-- ============================================================

-- ---------- MIGRAÇÃO (se já correu o schema anterior) ----------
alter table app_users drop column if exists pass;
alter table app_users add column if not exists auth_id uuid references auth.users(id) on delete cascade;
drop policy if exists "acesso_demo" on companies;
drop policy if exists "acesso_demo" on documents;
drop policy if exists "acesso_demo" on renewals;
drop policy if exists "acesso_demo" on app_users;
drop policy if exists "acesso_demo" on audit_log;
drop policy if exists "anexos_demo" on storage.objects;

-- ---------- TABELAS ----------
create table if not exists companies (
  id bigint generated always as identity primary key,
  nome text not null,
  nuit text,
  cont text,
  loc text,
  created_at timestamptz not null default now()
);

create table if not exists documents (
  id bigint generated always as identity primary key,
  empresa_id bigint not null references companies(id) on delete cascade,
  tipo text not null,
  num text,
  ent text,
  emi date,
  val date not null,
  per text default 'Anual',
  valor numeric default 0,
  resp text,
  loc text,
  obs text,
  regime text,
  anexo text,
  created_at timestamptz not null default now()
);
create index if not exists documents_empresa_idx on documents(empresa_id);
create index if not exists documents_val_idx on documents(val);

create table if not exists renewals (
  id bigint generated always as identity primary key,
  documento_id bigint not null references documents(id) on delete cascade,
  d date not null,
  v numeric default 0,
  n text,
  anexo text,
  created_at timestamptz not null default now()
);
create index if not exists renewals_doc_idx on renewals(documento_id);

-- Perfis: ligados às contas reais do Supabase Auth (sem passwords aqui!)
create table if not exists app_users (
  id bigint generated always as identity primary key,
  auth_id uuid references auth.users(id) on delete cascade,
  email text not null unique,
  nome text not null,
  role text not null default 'operador' check (role in ('gestor','operador'))
);

create table if not exists audit_log (
  id bigint generated always as identity primary key,
  quem text,
  papel text,
  acao text not null,
  detalhe text,
  created_at timestamptz not null default now()
);

-- ---------- FUNÇÃO: É GESTOR? ----------
create or replace function is_gestor() returns boolean
language sql security definer stable as $$
  select exists(
    select 1 from app_users where auth_id = auth.uid() and role = 'gestor'
  );
$$;

-- ---------- SEGURANÇA (RLS) ----------
alter table companies enable row level security;
alter table documents enable row level security;
alter table renewals enable row level security;
alter table app_users enable row level security;
alter table audit_log enable row level security;

-- Todas as contas autenticadas: ler, criar e editar
create policy "ler"     on companies for select to authenticated using (true);
create policy "inserir" on companies for insert to authenticated with check (true);
create policy "editar"  on companies for update to authenticated using (true) with check (true);
-- Apagar: apenas gestores
create policy "apagar"  on companies for delete to authenticated using (is_gestor());

create policy "ler"     on documents for select to authenticated using (true);
create policy "inserir" on documents for insert to authenticated with check (true);
create policy "editar"  on documents for update to authenticated using (true) with check (true);
create policy "apagar"  on documents for delete to authenticated using (is_gestor());

create policy "ler"     on renewals for select to authenticated using (true);
create policy "inserir" on renewals for insert to authenticated with check (true);
create policy "apagar"  on renewals for delete to authenticated using (is_gestor());

-- Cada um vê apenas o seu próprio perfil
create policy "perfil_proprio" on app_users for select to authenticated
  using (auth_id = auth.uid());

-- Auditoria: ler e inserir, mas NUNCA apagar ou alterar
create policy "ler"     on audit_log for select to authenticated using (true);
create policy "inserir" on audit_log for insert to authenticated with check (true);

-- ---------- ANEXOS (Storage) ----------
insert into storage.buckets (id, name, public)
values ('documentos', 'documentos', true)
on conflict (id) do nothing;

-- Ler anexos: público (links de download) | Enviar: autenticados | Apagar: gestores
create policy "anexos_ler"    on storage.objects for select using (bucket_id = 'documentos');
create policy "anexos_enviar" on storage.objects for insert to authenticated with check (bucket_id = 'documentos');
create policy "anexos_apagar" on storage.objects for delete to authenticated using (bucket_id = 'documentos' and is_gestor());

-- ============================================================
-- CRIAR UTILIZADORES (fazer DEPOIS de criar as contas em
-- Authentication -> Users -> Add User):
--
-- insert into app_users (auth_id, email, nome, role)
-- values ('UUID-DO-UTILIZADOR', 'amelia@mip.co.mz', 'Amélia Sitoe', 'gestor');
-- ============================================================

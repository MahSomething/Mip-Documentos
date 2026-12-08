# Migrations — MIP DOCUMENTOS (produção)

As migrations estão em `supabase/migrations/` (formato standard do Supabase CLI):

| Ficheiro | Conteúdo |
|----------|----------|
| `20261208000100_tabelas_base.sql` | Tabelas + migração da versão demo |
| `20261208000200_seguranca_rls.sql` | Função `is_gestor()` + políticas RLS |
| `20261208000300_storage_anexos.sql` | Bucket `documentos` + políticas de storage |

Todas as migrations são **idempotentes** (podem ser executadas várias vezes sem erro).

## Opção A — SQL Editor (mais simples)

1. Abra o ficheiro `supabase/schema-producao.sql`
2. Cole tudo no **SQL Editor** do Supabase → **Run**

## Opção B — CLI (recomendado)

```bash
npm install -g supabase
supabase login
supabase link --project-ref O-SEU-PROJECT-REF --password A-PASSWORD-DA-BD
supabase db push
```

O Project Ref está em: Supabase Dashboard → Settings → General → Reference ID.

## Opção C — GitHub Actions (automático)

1. No repositório: **Settings → Secrets and variables → Actions**
2. Criar os secrets:
   - `SUPABASE_ACCESS_TOKEN` — Account → Access Tokens
   - `SUPABASE_PROJECT_REF` — Reference ID
   - `SUPABASE_DB_PASSWORD` — password da base de dados
3. Em cada push de uma nova migration, o workflow aplica-a automaticamente.

## Verificar estado

```bash
supabase migration list --linked
supabase db diff
```

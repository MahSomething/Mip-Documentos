# Migrations — MIP DOCUMENTOS

As migrations estão em `supabase/migrations/` (formato standard do Supabase CLI):
- `001` tabelas base · `002` segurança RLS · `003` storage de anexos

## Opção A — Executar a partir do seu computador (1 comando)

```bash
# 1. Instalar o CLI (uma vez)
npm install -g supabase

# 2. Login e ligar ao projecto
supabase login
supabase link --project-ref O-SEU-PROJECT-REF --password A-PASSWORD-DA-BD

# 3. Executar todas as migrations
supabase db push
```
O Project Ref está em: Supabase Dashboard → Settings → General → Reference ID.

## Opção B — Automático via GitHub (executa sozinha a cada push)

1. Suba esta pasta para um repositório GitHub
2. No repositório: **Settings → Secrets and variables → Actions → New repository secret**:
   - `SUPABASE_ACCESS_TOKEN` — Supabase Dashboard → Account → Access Tokens → Generate
   - `SUPABASE_PROJECT_REF` — Reference ID do projecto
   - `SUPABASE_DB_PASSWORD` — password da base de dados (definida ao criar o projecto)
3. Sempre que alguém fizer push de uma nova migration em `supabase/migrations/`,
   o GitHub executa-a automaticamente (ou manualmente em Actions → workflow_dispatch).

## Verificar o estado
```bash
supabase migration list   --linked   # lista migrations aplicadas/pendentes
supabase db diff                               # compara local vs remoto
```

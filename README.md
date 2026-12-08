# MIP Documentos

Aplicação web para gestão de documentos, taxas, anexos, vencimentos e actividade. **A única aplicação publicada está na raiz do repositório** (`index.html`, `config.js` e `vercel.json`); a raiz é também o Root Directory a usar na Vercel. As antigas pastas de versões locais/demo foram removidas para evitar publicar por engano uma variante diferente.

## Deploy na Vercel

1. Importe este repositório e mantenha **Root Directory** como `.` (raiz).
2. Configure `config.js` com o Project URL e a chave pública (publishable/anon) do mesmo projecto Supabase.
3. Faça deploy. Não use chave `service_role` no browser.

Para testar localmente, use `npm install -g vercel` e `vercel dev` na raiz. Verificações: `npm test` ou `npm run check` (Node.js 18+).

## Configuração do Supabase e login

A aplicação usa **Supabase Auth por email/password**. Uma conta criada em Authentication → Users, por si só, ainda não tem autorização/perfil na aplicação: é necessário criar uma linha correspondente em `public.app_users`, com `auth_id` igual ao UUID da conta Auth. Sem essa associação, o login Auth pode validar a password, mas a aplicação não sabe o nome/papel do utilizador e bloqueia a sessão.

1. No Supabase, execute `supabase/schema-producao.sql` pelo SQL Editor (ou aplique as migrations em `supabase/migrations/`).
2. Aplique também `supabase/migrations/20261208000400_auth_profile_autoprovision.sql` (ou volte a executar o schema completo). Um trigger cria automaticamente `app_users` para cada conta Auth e associa contas preexistentes por email; o papel atribuído automaticamente é sempre `operador`.
3. Crie contas em **Authentication → Users → Add user**. Para promover alguém a gestor, use o SQL Editor com o email exacto:

```sql
update public.app_users
set role = 'gestor'
where email = 'pessoa@exemplo.com';
```

Papéis aceites: `gestor` (inclui operações de gestão) e `operador`. O perfil automático remove o passo manual de associação e não concede papel de gestor automaticamente. Mantenha o cadastro público desactivado no Supabase se só administradores devem criar contas. O ecrã continua a reportar erros de Auth, RLS e perfil de forma distinta.

## Estrutura

- `index.html` — aplicação web canónica, servida pela Vercel.
- `config.js` — configuração pública do cliente Supabase.
- `vercel.json` — configuração de headers e rotas do deploy.
- `supabase/schema-producao.sql` — schema recomendado para produção.
- `supabase/migrations/` — migrations SQL correspondentes.
- `supabase/schema-demo.sql` — schema legado/demo; **não usar em produção**.
- `tests/` — testes da lógica da aplicação e verificações de integridade.

## Segurança e dados

A chave publishable/anon é pública por desenho; a segurança depende das políticas RLS no Supabase. Nunca publique a chave `service_role`. Antes de executar alterações de schema ou ligar dados reais, faça backup da base de dados. Os utilizadores e documentos da versão de produção devem ser geridos no Supabase; não use os logins de demonstração legados.

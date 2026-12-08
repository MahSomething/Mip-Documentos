# MIP DOCUMENTOS — Versão com Base de Dados (Supabase)

Sistema de gestão de documentos e taxas com dados PARTILHADOS entre utilizadores:
base de dados PostgreSQL (Supabase) + armazenamento de anexos na nuvem.

## Passo 1 — Criar o projecto Supabase (gratuito)

1. Vá a https://supabase.com e crie conta (ou entre com GitHub)
2. **New Project** → dê um nome (ex.: `mip-documentos`) → defina uma password
   da base de dados (guarde-a) → região: a mais próxima de África (Frankfurt)
3. Aguarde ~2 minutos enquanto o projecto é criado

## Passo 2 — Criar as tabelas

1. No menu lateral: **SQL Editor** → **New query**
2. Abra o ficheiro `supabase/schema.sql` desta pasta, copie TODO o conteúdo
   e cole no editor
3. Clique **Run** — cria as tabelas, políticas de segurança, o bucket de
   anexos e os 3 utilizadores de exemplo

## Passo 3 — Ligar o sistema à base de dados

1. No menu lateral: **Project Settings → API**
2. Copie:
   - **Project URL** (ex.: https://xyzxyzxyz.supabase.co)
   - **anon public** key (a chave pública longa)
3. Abra `config.js` e cole:
```js
var SUPABASE_URL = 'https://xyzxyzxyz.supabase.co';
var SUPABASE_ANON_KEY = 'eyJhbGciOi...';
```

## Passo 4 — Publicar na Vercel

1. Envie esta pasta para um repositório GitHub (ou arraste em vercel.com/new)
2. **Import** → **Deploy** (a Vercel detecta site estático automaticamente)
3. O site fica no ar com dados partilhados por toda a equipa

## Passo 5 — Utilizadores

Os utilizadores de exemplo (criados pelo schema.sql):

| Utilizador | Password | Papel |
|---|---|---|
| amelia@mip.co.mz | gestor123 | Gestor (apaga) |
| carlos@mip.co.mz | rh123 | Operador |
| dina@mip.co.mz | conta123 | Operador |

Para criar mais, corra no SQL Editor:
```sql
insert into app_users (email, nome, role, pass)
values ('novo@mip.co.mz', 'Nome Completo', 'operador', 'password123');
```

## Notas importantes

- **Primeira ligação**: ao abrir o site ligado à base de dados, os dados
  locais do navegador são substituídos pelos dados da nuvem. Antes de ligar
  uma base de dados com dados reais, exporte/guarde os dados locais. Evite
  `localStorage.clear()`: apaga também preferências e todos os dados locais
  desta origem, sem possibilidade de recuperação. Para limpar apenas os dados
  da aplicação, faça primeiro uma cópia de segurança e remova as chaves
  `gd_companies` e `gd_docs` nas ferramentas do navegador.
- **Modo offline**: se `config.js` não estiver preenchido, o sistema abre
  em modo local (dados só nesse navegador) — serve para testar sem conta.
- **Segurança (antes de dados reais)**: as políticas RLS estão permissivas
  para arranque rápido. Para produção: activar Supabase Auth (email +
  password), remover a coluna `pass` e ajustar as políticas.
- **Anexos**: os comprovativos digitalizados ficam no bucket `documentos`
  do Supabase (2 GB gratuitos, amplamente suficiente para PDFs de recibos).

# MIP DOCUMENTOS — VERSÃO DE PRODUÇÃO

Igual à versão com base de dados, mas com **autenticação real** e **permissões
apertadas** — pronto para dados verdadeiros de clientes.

## O que mudou em relação à versão anterior

| | Versão anterior | Versão de produção |
|---|---|---|
| Passwords | Texto simples na tabela | **Supabase Auth** (encriptadas, gestão profissional) |
| Apagar dados | Regra só no ecrã | Bloqueado **também no servidor** (só gestores, verificado pela base de dados) |
| Auditoria | Podia ser alterada | **Só leitura + inserção** — ninguém apaga nem edita |
| Perfis | Visíveis por todos | Cada um vê **apenas o seu** perfil |
| Anexos | Qualquer um apagava | Apagar anexos: **só gestores** |

## Passo 1 — Base de dados

1. No Supabase, abra **SQL Editor** → cole TODO o `supabase/schema-producao.sql` → **Run**
2. O script faz a migração automática (remove passwords antigas, cria as regras novas)

## Passo 2 — Criar as contas de utilizador

1. Supabase → **Authentication → Users → Add User → Create new user**
2. Preencha email + password (esta é a password real, encriptada)
3. Copie o **UUID** do utilizador (clicando nele na lista)
4. No **SQL Editor**, ligar o perfil ao papel:
```sql
insert into app_users (auth_id, email, nome, role)
values ('COLE-O-UUID-AQUI', 'amelia@mip.co.mz', 'Amélia Sitoe', 'gestor');
```
Papel `gestor` = pode apagar. Papel `operador` = faz tudo o resto.
Repetir para cada elemento da equipa.

## Passo 3 — Configurar e publicar

1. **Settings → API**: copiar Project URL + anon key para `config.js` (igual à versão anterior)
2. Enviar esta pasta para o GitHub → **vercel.com/new** → Import → Deploy
3. Ao abrir o site: cada pessoa entra com o **seu email e password**

## Como funciona a segurança agora

- O login é validado pelo **servidor do Supabase** (não pelo browser) — ninguém
  consegue entrar alterando código no ecrã
- Quando um operador tenta apagar algo, a **base de dados recusa** mesmo que o
  botão apareça (política `is_gestor()`)
- A auditoria é um registo único: quem apagou o quê fica sempre visível
- As passwords nunca passam pelo código da aplicação — são geridas pelo
  Supabase Auth (padrão da indústria)

## Notas

- **Recuperar password**: o utilizador clica em "Forgot password" no ecrã de
  login do Supabase (activar em Authentication → Settings → "Allow users to
  reset their password" e configurar o email SMTP, ou usar o template por defeito)
- **Novo gestor**: criar conta + inserir perfil com role 'gestor' (Passo 2)
- Remover alguém da equipa: apagar em Authentication → Users (o perfil e os
  acessos desaparecem em cascata)

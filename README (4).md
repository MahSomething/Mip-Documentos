# MIP DOCUMENTOS

Sistema web de gestão de documentos, taxas e anexos com alertas de vencimento,
multi-empresas (clientes), utilizadores com papéis (Gestor/Operador) e registo de actividade.

## Funcionalidades

- Dashboard com semáforo de vencimentos (expirado / crítico / atenção / OK)
- Regra especial de 90 dias para contratos de mão-de-obra estrangeira, vistos e autorizações
- Cálculo automático de vencimentos: IVA crédito (dia 15), IVA pagamento (último dia), IRPC ISPC trimestral
- Anexo obrigatório de comprovativos com download
- Multi-empresas: NUIT, localização e contacto no dashboard
- Login com utilizadores e papéis: Gestores apagam, Operadores fazem o resto
- Registo de actividade (auditoria): quem fez o quê e quando

## Deploy na Vercel — 3 formas

### Opção 1: Sem instalar nada (mais rápido)
1. Abra https://vercel.com/new
2. Arraste a pasta `mip-documentos` para a página
3. Clique em **Deploy** — pronto em ~30 segundos

### Opção 2: Com GitHub (recomendado para actualizações)
1. Crie um repositório no GitHub e envie esta pasta
2. Em https://vercel.com/new escolha **Import Git Repository**
3. A Vercel detecta automaticamente como site estático — clique **Deploy**
4. Cada `git push` actualiza o site automaticamente

### Opção 3: Com Vercel CLI
```bash
npm i -g vercel
cd mip-documentos
vercel          # pré-visualização
vercel --prod   # produção
```

## Notas importantes (produção)

- Os dados guardam-se no `localStorage` do navegador de cada utilizador.
  Para dados partilhados entre utilizadores é preciso backend + base de dados
  (próxima fase do projecto).
- As passwords actuais são de demonstração (no cliente). Em produção,
  a autenticação deve ser no servidor com passwords encriptadas.

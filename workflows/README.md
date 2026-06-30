# Workflows n8n — Aurora Assistente de Triagem

Esta pasta contém os fluxos exportados do **n8n**.

## Arquivos

| Arquivo | Descrição | Autor principal |
|---------|-----------|-----------------|
| **`aurora-triagem-final.json`** | Fluxo completo com Supabase | Integração do grupo |
| `aurora-triagem-mvp.json` | MVP sem banco (formulário + IA simulada) | Arthur / grupo |
| `Aurora – Coleta de Dados (Parte 1).json` | Só coleta e estruturação | Ícaro |
| `data/node_supabase_n8n.json` | Referência do node Postgres | Wenderson |

**Use `aurora-triagem-final.json` para a entrega e apresentação.**

## Pré-requisitos

- [n8n](https://n8n.io/) local ou nuvem
- Conta [Supabase](https://supabase.com/) (opcional para demo — fluxo funciona sem credencial)

```bash
npx n8n
```

Acesse `http://localhost:5678`.

---

## 1. Criar tabela no Supabase

1. Abra o projeto no Supabase → **SQL Editor**.
2. Cole e execute o conteúdo de [`data/script_supabase.sql`](../data/script_supabase.sql).
3. Confirme em **Table Editor** que a tabela `triagens` foi criada.

O script foi criado por **Wenderson Azevedo** e revisado na integração (RLS, índices, comentário em `proximos_passos`).

---

## 2. Configurar credenciais no n8n (IMPORTANTE)

**Nunca commite senha real no GitHub.**

1. No Supabase: **Project Settings → Database** → copie host, usuário (`postgres`) e senha.
2. No n8n: **Credentials → Add credential → Postgres**.
3. Preencha:
   - **Host:** `db.SEU_PROJECT_REF.supabase.co` (veja em Connect → URI)
   - **Port:** `5432`
   - **Database:** `postgres`
   - **User:** `postgres`
   - **Password:** sua senha (não vai para o Git)
   - **SSL:** ativado
4. Nome sugerido: `Supabase PostgreSQL`
5. No workflow, abra o node **Supabase - Inserir Triagem** e selecione essa credencial.

Referência de mapeamento: [`data/node_supabase_n8n.json`](../data/node_supabase_n8n.json) (contém placeholder `COLOCAR_SUA_SENHA_AQUI` apenas como exemplo).

---

## 3. Importar o workflow final

1. n8n → **Workflows** → **Import from File**.
2. Selecione `workflows/aurora-triagem-final.json`.
3. Abra o workflow **Aurora Triagem Final**.
4. Configure credencial Postgres no node **Supabase - Inserir Triagem** (se for usar banco).
5. Clique em **Publish** / **Active**.
6. Copie a URL do node **Formulário Aurora**.

---

## 4. Testar o formulário

1. Abra a URL do formulário.
2. Preencha Nome, Mensagem e Autorização.
3. Envie e abra **Executions** no n8n.
4. Verifique cada node:
   - **Estruturar Dados** — JSON camelCase
   - **IA de Triagem - MVP** — classificação preenchida
   - **Supabase - Inserir Triagem** — sucesso ou aviso (se sem credencial)
   - **Resultado Final** — JSON completo + `registroSupabase`

### Como saber se inseriu no banco

- No n8n: node **Supabase** sem erro e **Resultado Final** com `registroSupabase: inserido` e `idRegistro` preenchido.
- No Supabase: **Table Editor → triagens** → nova linha com nome e mensagem enviados.

---

## 5. Modo MVP sem IA real

O node **IA de Triagem - MVP** (Code) classifica por palavras-chave. Funciona **sem API externa**.

Testes sugeridos:

| Mensagem contém | areaPrincipal |
|-----------------|---------------|
| faculdade, curso | educação |
| emprego, vaga | trabalho |
| carreira | carreira |
| programação | tecnologia |
| dívida, dinheiro | finanças |
| ansiedade, tristeza | saúde emocional + alertaHumano |

Exemplos completos: [`prompts/exemplos-entrada-saida.md`](../prompts/exemplos-entrada-saida.md)

---

## 6. Modo MVP sem Supabase conectado

Se não houver credencial Postgres:

- O node Supabase falha, mas o workflow **continua** (`onError: continueRegularWorkflow`).
- **Resultado Final** ainda mostra a triagem com `registroSupabase: nao_inserido`.
- Útil para apresentação em sala sem internet ou sem banco configurado.

---

## 7. Trocar por IA real

1. Remova ou desative **IA de Triagem - MVP**.
2. Adicione node OpenAI / Gemini entre **Estruturar Dados** e **Supabase**.
3. Use o prompt de [`prompts/prompt-triagem.md`](../prompts/prompt-triagem.md).
4. Garanta que `proximosPassos` saia como **array** de 3 strings.
5. Reconecte: Estruturar → IA real → Supabase → Resultado Final.

---

## Montagem manual (se importação falhar)

1. **Form Trigger** — campos do formulário (ver `docs/fluxo-tecnico.md`).
2. **Set** Estruturar Dados — mapeamento camelCase.
3. **Code** IA de Triagem - MVP — copie `jsCode` de `aurora-triagem-final.json`.
4. **Postgres** Supabase - Inserir Triagem — copie de `data/node_supabase_n8n.json`.
5. **Set** Resultado Final — referências `$('IA de Triagem - MVP').item.json`.
6. Conecte na ordem do fluxo final.

---

## Decisões de integração

| Tema | Decisão |
|------|---------|
| `proximos_passos` no banco | TEXT com um passo por linha (mantido do script de Wenderson) |
| `proximosPassos` na IA | Array JSON (prompt de Nívea) |
| Conversão | `join('\n')` no node Postgres |
| Credenciais | Só no painel n8n, nunca no Git |
| Workflows antigos | Preservados (`mvp`, Parte 1) |

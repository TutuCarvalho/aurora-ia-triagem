# Aurora Assistente de Triagem

MVP acadêmico integrado do Projeto Aurora: triagem inicial com IA, automação n8n e registro em Supabase/PostgreSQL para pessoas em fase de recomeço pessoal, profissional ou social.

## Resumo

O Aurora Assistente de Triagem recebe a mensagem de uma pessoa por formulário, classifica sua principal necessidade com IA (ou simulação no MVP) e registra o resultado no Supabase para acompanhamento futuro.

## Problema

Muitas pessoas querem melhorar de vida — estudar, trabalhar, mudar de carreira, organizar finanças ou buscar apoio emocional —, mas não sabem por onde começar.

## Solução

1. A pessoa preenche o **Formulário Aurora** no n8n.
2. **Estruturar Dados** padroniza as informações em JSON.
3. **IA de Triagem** analisa a mensagem e gera orientação inicial.
4. **Supabase - Inserir Triagem** grava o caso no PostgreSQL.
5. **Resultado Final** exibe o JSON completo para demonstração.

## Fluxo final

```
Formulário Aurora → Estruturar Dados → IA de Triagem → Supabase → Resultado Final
```

Detalhes: [docs/fluxo-tecnico.md](docs/fluxo-tecnico.md)

## O que foi feito no MVP

| Parte | Responsável | Entrega |
|-------|-------------|---------|
| Formulário + Estruturar Dados | Ícaro | Form Trigger, node Set, Parte 1 |
| Prompt + IA | Nívea | `prompts/prompt-triagem.md`, classificação |
| Supabase + dados | Wenderson | `script_supabase.sql`, node Postgres |
| Documentação + integração | Arthur | README, docs, workflow final |

## Tecnologias

| Tecnologia | O que é | Uso no projeto |
|------------|---------|----------------|
| **n8n** | Automação visual de fluxos | Formulário, IA, Supabase, orquestração |
| **IA** | Inteligência Artificial | Classificação e orientação (real ou simulada) |
| **Supabase/PostgreSQL** | Banco de dados na nuvem | Registro persistente em `public.triagens` |
| **JSON** | Formato de dados em texto | Padronização entre etapas |
| **GitHub** | Repositório | Documentação e versionamento |

## Como testar

### Opção A — Fluxo completo (recomendado)

1. Execute [`data/script_supabase.sql`](data/script_supabase.sql) no Supabase.
2. Configure credencial Postgres no n8n (sem commitar senha).
3. Importe [`workflows/aurora-triagem-final.json`](workflows/aurora-triagem-final.json).
4. Publique o workflow e teste o formulário.
5. Confira execução no n8n e linha em **Supabase → triagens**.

### Opção B — Demo sem banco

1. Importe `aurora-triagem-final.json` sem configurar credencial.
2. O fluxo roda até **Resultado Final** (`registroSupabase: nao_inserido`).
3. IA simulada funciona normalmente.

Instruções completas: [workflows/README.md](workflows/README.md)

## Onde está cada artefato

| Artefato | Caminho |
|----------|---------|
| Workflow final | `workflows/aurora-triagem-final.json` |
| Script do banco | `data/script_supabase.sql` |
| Node Supabase (referência) | `data/node_supabase_n8n.json` |
| Estrutura de dados | `data/estrutura-dados.md` |
| Prompt da IA | `prompts/prompt-triagem.md` |
| Exemplos | `prompts/exemplos-entrada-saida.md` |
| Documentação | `docs/` |
| Guia de apresentação | `ENTREGA_FINAL.md` |

## Organização das pastas

```
aurora-ia-triagem/
├── README.md
├── ENTREGA_FINAL.md
├── docs/
├── prompts/
├── data/           ← script SQL, node Supabase, estrutura
├── workflows/      ← aurora-triagem-final.json (+ versões anteriores)
└── assets/prints/
```

## Observação ética

**A IA não substitui profissionais** da saúde, psicologia, direito ou assistência social. O Aurora oferece apenas um primeiro direcionamento. Em casos de risco, busque ajuda humana ou profissional imediatamente (ex.: CVV 188).

## Integrantes

- Ícaro — formulário e fluxo base no n8n
- Nívea — prompt da IA e classificação
- Wenderson Azevedo — Supabase, estrutura de dados e registro
- Arthur Carvalho — documentação, integração, testes e apresentação

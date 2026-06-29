# Aurora Assistente de Triagem

## Sobre o projeto

O Aurora Assistente de Triagem é uma continuação do Projeto Aurora, um aplicativo pensado para ajudar pessoas em fase de recomeço pessoal, profissional ou social.

A ideia deste projeto é usar Inteligência Artificial e automação para receber a mensagem de uma pessoa, identificar sua principal necessidade e gerar uma orientação inicial simples e acolhedora.

## Problema

Muitas pessoas querem melhorar de vida, estudar, trabalhar, organizar suas finanças ou mudar de carreira, mas não sabem por onde começar.

## Solução

O sistema recebe uma mensagem do usuário, usa IA para classificar a dor principal e registra o caso automaticamente em uma base de dados.

## Fluxo principal

1. Usuário envia uma mensagem pelo formulário ou webhook.
2. O n8n recebe os dados.
3. A IA analisa a mensagem.
4. O sistema classifica a área principal.
5. A IA gera uma resposta inicial.
6. Os dados são salvos em uma planilha ou banco.
7. O usuário recebe uma orientação.

## Tecnologias previstas

- n8n
- Inteligência Artificial
- Webhook/Form Trigger
- Google Sheets, MockAPI ou outra base simples
- GitHub para organização do projeto

## Áreas de classificação

- Educação
- Trabalho
- Carreira
- Tecnologia
- Finanças
- Saúde emocional

## Integrantes

- Ícaro: Entrada do usuário e fluxo base no n8n
- Nívea: Prompt da IA e classificação
- Wenderson Azevedo: Registro dos dados
- Arthur Carvalho: Documentação, apresentação, testes e acessibilidade
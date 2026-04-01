# Amazon Trips

Amazon Trips é uma aplicação Rails para planejar roteiros de viagem, organizando itinerários, dias e atividades com atualização em tempo real usando Hotwire.

## Stack

- Ruby on Rails
- Hotwire: Turbo Drive, Turbo Frames, Turbo Streams e Stimulus
- PostgreSQL
- Devise
- Docker Compose

## Funcionalidades

- Criação de itinerários
- Adição de dias ao roteiro
- Adição, edição e exclusão de atividades com custo
- Reordenação de dias
- Atualização em tempo real entre usuários logados
- Cálculo automático do valor total do roteiro

## Rodando com Docker

Suba a aplicacao e o banco:

```bash
docker compose up --build
```

A aplicacao ficara disponivel em:

```text
http://localhost:3000
```

## Hotwire no projeto

Neste projeto, o Hotwire é usado para:

- deixar a navegação mais fluida com Turbo Drive
- atualizar partes específicas da interface com Turbo Frames
- refletir criação e alterações em tempo real com Turbo Streams
- complementar o front-end com comportamento leve via Stimulus

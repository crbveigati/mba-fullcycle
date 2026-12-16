# Desafio 5: A Ponte: um agente A2A com MCP por dentro

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

Entregar, em um repositório público no GitHub (fork do starter), os dois processos funcionando e verificáveis:

- Um servidor MCP em Streamable HTTP, com três tools, um resource, os dois tipos de erro e o ciclo completo de MRTR na tool de reserva
- Um agente que é host MCP por dentro, descobrindo e chamando as tools do seu próprio servidor
- O mesmo agente como servidor A2A por fora, com Agent Card publicado, `SendMessage` e `GetTask`, e Task passando por `TASK_STATE_INPUT_REQUIRED`
- A propagação do `traceparent` do cliente A2A até o servidor MCP, registrada em log
- Um `README.md` com os comandos de subida e a explicação de onde a ponte acontece
- A execução do validador do starter passando em todas as verificações

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

Tecnologias exigidas pelo enunciado:

- SDK oficial do MCP na v2, alinhado à revisão `2026-07-28` da spec: `@modelcontextprotocol/server` (Node.js 20 ou superior, ESM) ou o pacote `mcp` do Python (3.10 ou superior). A escolha da linguagem é sua e não influencia a nota
- A2A v1.0. Binding JSON-RPC 2.0 sobre HTTP
- Python 3.10 ou superior para executar o validador
- Versões travadas no `package.json` ou no `pyproject.toml`

É proibido alterar `dados/`, `validador/` e `exemplos/`. O avaliador roda o validador a partir do repositório original, então alterar esses arquivos no fork não muda nada além de invalidar a sua entrega.

É proibido usar LLM no caminho de execução do agente. Dado o mesmo pedido, o agente deve produzir sempre o mesmo resultado.

As duas stacks foram verificadas contra este enunciado e ambas dão conta dele, por caminhos diferentes. Onde os SDKs divergem entre si, ou divergem da letra da spec, os critérios aceitam as duas formas, e isso está dito no ponto em que aparece. Não tente forçar o seu SDK a imitar o outro.

## 3. Aulas sugeridas antes de codar (29 itens, em ordem)

> O módulo Protocolos de Comunicação (MCP/A2A) ainda não tinha aulas liberadas no índice. As aulas abaixo são as mais próximas (tools e subagentes).

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Desenvolvimento de Agentes com IA**

_Tools_
1. [O Que É Uma Tool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18098) — 07:26
2. [Como Criar Uma Boa Tool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18099) — 10:09
3. [Fluxo de Invocação da Tool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18100) — 04:57
4. [Rodando Agentes com Adk Web](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18101) — 09:49
5. [Aprovando Execução de Tools](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18102) — 20:42

_Subagents_
6. [Introdução aos Subagents](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18256) — 11:00
7. [Primeiro Exemplo de Subagents](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18257) — 07:19
8. [Tool Transfer To Agent e Autoflow](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18258) — 18:13
9. [Autoflow e Agent Description](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18259) — 11:04
10. [Bloqueio Transfer To Agent para Coordenador e Subagents](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18260) — 10:15
11. [Agente Mode Chat](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18261) — 03:26
12. [Agente Mode Single Turn](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18262) — 19:20
13. [Agenttool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18263) — 07:14
14. [Agente Mode Task](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18264) — 13:49
15. [Material Didático Sobre o Capítulo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18265) — 00:49

_Session app and runners_
16. [Introdução a session, app and runners](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18476) — 02:57
17. [Primeiro execução personalizada de um agente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18477) — 14:17
18. [O artefato App](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18478) — 07:26
19. [Primeiro contato com o padrão async](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18479) — 11:25
20. [Primeiro contato com aplicação web agêntica](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18480) — 05:22
21. [O que seria uma aplicação agêntica](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18481) — 02:59
22. [Primeiro exemplo de conversação usando a WEB](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18482) — 12:27
23. [Padrão generators](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18483) — 09:55
24. [Padrão async e event loop](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18484) — 11:50
25. [Persistência da sessão no banco de dados](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18485) — 22:37
26. [Arqutietura do runtime do ADK](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18486) — 13:31
27. [States](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18487) — 19:54
28. [Hands-on com state delta e outros detalhes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18488) — 19:41
29. [Output schema](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18489) — 16:43

## 4. Setup

Repositório base público: https://github.com/devfullcycle/desafio-a2a-com-mcp

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/05-a-ponte-um-agente-a2a-com-mcp-por-dentro
GIT_TERMINAL_PROMPT=0 git clone https://github.com/devfullcycle/desafio-a2a-com-mcp.git
# Depois do fork para crbveigati (precisa do login do Carlos no GitHub):
cd desafio-a2a-com-mcp
git remote set-url origin https://github.com/crbveigati/desafio-a2a-com-mcp.git
git remote add upstream https://github.com/devfullcycle/desafio-a2a-com-mcp.git
# Siga o "Como rodar" / "Ordem de execução" do README do repositório
```

## 5. O que entregar

- Link do repositório público no GitHub, fork do starter, com a entrega na branch `main`
- README com os comandos de subida verificados, a explicação de onde a ponte acontece, as decisões técnicas e a saída do validador

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

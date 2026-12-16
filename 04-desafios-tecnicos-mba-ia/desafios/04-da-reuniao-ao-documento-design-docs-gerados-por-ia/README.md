# Desafio 4: Da Reunião ao Documento: Design Docs Gerados por IA

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

Entregar, em um repositório público no GitHub (fork do repositório base), o seguinte pacote de documentação:

- PRD (Product Requirement Document) da feature
- RFC (Request for Comments) com a proposta técnica da solução, submetida à equipe para revisão
- FDD (Feature Design Document) da feature
- Entre 5 e 8 ADRs (Architecture Decision Records) das decisões discutidas
- Tracker de rastreabilidade ligando cada item à origem na transcrição ou no código
- README atualizado documentando o processo de produção

Toda informação registrada nos documentos deve ser rastreável à transcrição ou ao código fonte da aplicação. Não é permitido inventar requisitos, decisões ou restrições sem origem identificável.

### O pacote de documentos e o papel de cada um

Os documentos não se repetem: cada um opera em uma **altura** diferente. Antes de produzir, entenda a fronteira entre eles: conteúdo duplicado entre documentos é sinal de que algo está no lugar errado.

| Documento | Papel | Altura | Pergunta que responde |
| --- | --- | --- | --- |
| **PRD** | Problema, público, escopo e métricas de sucesso | Produto / negócio | *Por que e o quê?* |
| **RFC** | Proposta técnica da solução para revisão: abordagem geral, alternativas e questões em aberto | Arquitetura | *Como pretendemos resolver, e o que ainda está em aberto?* |
| **ADRs** | Cada decisão arquitetural isolada, com contexto e consequências | Decisão pontual | *Por que decidimos exatamente assim?* |
| **FDD** | Especificação de implementação: fluxos, contratos, erros, integração com o código | Implementação | *Como construir, em detalhe?* |
| **Tracker** | Rastreabilidade de cada item ao código ou à transcrição | Transversal | *De onde veio cada coisa?* |


_(trecho; texto completo no README do repositório base)_

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

Tecnologias exigidas pelo enunciado:

Liberdade total na escolha de ferramentas de IA. Você pode usar qualquer combinação de Claude, ChatGPT, Cursor, Copilot Chat, Gemini, agentes, prompts customizados, skills ou plugins. Aproveite os prompts e plugins disponibilizados pelo professor durante o curso como ponto de partida.

Os documentos devem ser entregues em formato Markdown.

A entrega é puramente documental: você não deve mexer no código da aplicação (`src/`, `prisma/`, `tests/`, configurações). O código serve de contexto e referência.

## 3. Aulas sugeridas antes de codar (62 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Design Docs com IA**

_Introdução_
1. [Alinhando expectativas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16959) — 03:38
2. [Contextualizando o mundo da documentação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16960) — 07:45
3. [RUP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16961) — 07:50
4. [Agile](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16962) — 03:24
5. [Problemas conhecidos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16963) — 05:24

_Documentação na era da IA_
6. [Documentação na era da IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16964) — 04:42
7. [Tipos de documentação e Design Docs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16965) — 05:42
8. [PRDs - Product Requirement Document](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16966) — 07:26
9. [Seções de um PRD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16967) — 04:44
10. [PRDs de Alto Nivel](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16968) — 02:49
11. [PRDs de Feature e casos de uso](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16969) — 06:42
12. [Principais Seções em um PRD de Feature](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16970) — 03:15
13. [Exemplo 1 de PRD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16971) — 07:13
14. [Exemplo 2 de PRD e JSON Opcional](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16972) — 04:52
15. [Prompt para geração de PRD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16973) — 06:55

_Design e Arquitetura_
16. [Documentos de Design e Arquitetura](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17052) — 02:44
17. [Documentos comuns](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17053) — 06:47
18. [High Level Design](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17054) — 05:13
19. [Exemplo de um High Level Design Document](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17055) — 12:09
20. [Prompt para High Level Design](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17056) — 05:42
21. [Feature Design Doc](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17057) — 04:24
22. [Exemplo de um FDD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17058) — 10:54
23. [Prompt para FDD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17059) — 05:16
24. [Realizando Deep Research](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17060) — 11:24
25. [Adaptando Deep Research a um novo formato](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17061) — 08:58
26. [Gerando um FDD a partir da Deep Research](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17062) — 11:08

_Diagramas - Design e Arquitetura_
27. [Introdução a diagramas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17070) — 04:33
28. [Introdução aos diagramas C](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17071) — 404:21
29. [C1-System Context](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17072) — 07:12
30. [C2-Containers](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17073) — 07:33
31. [C3-Component](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17074) — 07:34
32. [C4-Code](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17075) — 08:31
33. [Prompts e agentes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17076) — 08:38
34. [Gerando diagrama C](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17077) — 412:13
35. [Diagramas Mermaid](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17078) — 04:13
36. [Flowchart e Sequence Diagram](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17079) — 04:32
37. [Prática, Class e ER Diagram](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17080) — 08:01
38. [State Diagram](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17081) — 03:27
39. [Gerando diagramas Mermaid com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17082) — 13:26
40. [Acesso aos prompts](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17083) — 03:52

_Architecture Decision Record_
41. [Introdução a ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17118) — 02:00
42. [Estrutura clássica](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17119) — 07:43
43. [MADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17120) — 08:37
44. [Status, Metadados e Fluxos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17121) — 05:26
45. [Boas práticas e dicas importantes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17122) — 06:09
46. [Quando e recomendável utilizar ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17123) — 08:07
47. [Quando ADRs são opcionais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17124) — 07:46
48. [Quando não devemos usar ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17125) — 06:08
49. [Agente de mapeamento na prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17126) — 21:21
50. [Criando potenciais ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17127) — 10:11
51. [Gerando ADRs com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17128) — 15:43
52. [Linkando e relacionando ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17129) — 07:22
53. [Considerações finais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17130) — 02:35

_Engineering Guidelines_
54. [Software Development Guidelines](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17225) — 01:04
55. [Guidelines na era da IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17226) — 10:45
56. [Seções sugeridas de um guideline](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17227) — 06:16
57. [Project Stack](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17228) — 02:35
58. [Documento como um todo e pre-commit](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17229) — 07:11
59. [Comando para geracao de guidelines - Parte](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17230) — 107:39
60. [Comando para geracao de guidelines - Parte](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17231) — 205:12
61. [Gerando guidelines na prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17232) — 08:30
62. [Classificação de Documentos e Considerações finais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17233) — 06:47

## 4. Setup

Repositório base público: https://github.com/devfullcycle/mba-ia-desafio-design-docs-com-ia

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/04-da-reuniao-ao-documento-design-docs-gerados-por-ia
GIT_TERMINAL_PROMPT=0 git clone https://github.com/devfullcycle/mba-ia-desafio-design-docs-com-ia.git
# Depois do fork para crbveigati (precisa do login do Carlos no GitHub):
cd mba-ia-desafio-design-docs-com-ia
git remote set-url origin https://github.com/crbveigati/mba-ia-desafio-design-docs-com-ia.git
git remote add upstream https://github.com/devfullcycle/mba-ia-desafio-design-docs-com-ia.git
# Siga o "Como rodar" / "Ordem de execução" do README do repositório
```

## 5. O que entregar

```
.
├── README.md                              (substituído pelo aluno)
├── TRANSCRICAO.md                         (não alterar)
├── docs/
│   ├── PRD.md                             (preenchido pelo aluno)
│   ├── RFC.md                             (preenchido pelo aluno)
│   ├── FDD.md                             (preenchido pelo aluno)
│   ├── TRACKER.md                         (preenchido pelo aluno)
│   └── adrs/
│       ├── ADR-001-titulo-curto.md
│       ├── ADR-002-titulo-curto.md
│       ├── ADR-003-titulo-curto.md
│       ├── ADR-004-titulo-curto.md
│       ├── ADR-005-titulo-curto.md
│       └── ... (até 8 ADRs)
├── src/                                   (não alterar)
├── prisma/                                (não alterar)
├── tests/                                 (não alterar)
└── ... (demais arquivos do boilerplate)
```

A entrega deve ser feita como repositório público no GitHub, a partir de fork do repositório base do desafio.

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

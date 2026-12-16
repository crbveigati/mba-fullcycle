# Desafio 11: Do incidente à arquitetura confiável

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

Entregar, num fork público do repositório base, a análise dos seis incidentes, a suíte de avaliação que os cobre (com a baseline da aplicação recebida), a telemetria passando por um OpenTelemetry Collector, a aplicação corrigida, o gate de qualidade pareado rodando localmente e no GitHub Actions, e as decisões registradas em ADRs e num threat model curto. O detalhe de cada peça está em Entregável, e os caminhos, em Estrutura obrigatória do entregável.

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

Tecnologias exigidas pelo enunciado:

- Docker e Docker Compose v2
- Git, com a tag `v1-baseline` publicada no fork (`git push --tags`)
- OpenTelemetry Collector rodando como serviço `otel-collector` no compose, com a configuração versionada em `otel/`. A imagem `otel/opentelemetry-collector-contrib` é a sugestão.
- O Jaeger do repositório base como backend de traces. Outros backends (ex.: Langfuse) podem ser adicionados, mas não são cobrados.
- GitHub Actions no fork, para o gate de qualidade
- A aplicação continua em Python 3.12 com FastAPI. Biblioteca de testes e de avaliação à sua escolha, desde que rode sem chave paga e sem serviço externo.

É proibido alterar `provider-fake/`, `hr-fake/`, `edge/`, `incidents/` e `app/knowledge_base/`.

## 3. Aulas sugeridas antes de codar (134 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Arquitetura na Era da IA**

_Cache_
1. [Código-fonte](https://github.com/devfullcycle/mba-ia-cache)
2. [Cache em aplicações com IA não é só performance](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18336) — 07:17
3. [Hit, miss e cache-aside](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18337) — 04:06
4. [TTL, resposta stale e invalidação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18338) — 03:47
5. [Analisador sem cache](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18339) — 07:11
6. [Cache de resposta em chamadas de IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18340) — 03:57
7. [Cache exato com cache-aside](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18342) — 04:56
8. [Fingerprint de prompt e contexto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18343) — 04:44
9. [Cache com fingerprint](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18344) — 07:32
10. [O que é um modelo de embedding](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18345) — 05:25
11. [Gerando embeddings de textos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18346) — 06:20
12. [Similaridade, distância e threshold](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18347) — 05:27
13. [Cache semântico não é RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18348) — 04:20
14. [Preparando pgvector e salvando embeddings](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18349) — 08:12
15. [Buscando respostas parecidas com pgvector](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18350) — 08:00
16. [Threshold e falso positivo no cache semântico](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18351) — 07:04
17. [Entendendo a integração do cache semântico no fluxo principal](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18352) — 04:02
18. [Integrando cache semântico no endpoint de tickets](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18353) — 10:12
19. [Miss semântico e gravação automática no pgvector](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18354) — 04:26
20. [Refazendo exemplo utilizando LangChain](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18355) — 12:16
21. [Camadas de cache em aplicações com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18356) — 05:55
22. [Cache da aplicação não é cache do provider](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18357) — 06:11
23. [Como OpenAI, Anthropic e Gemini tratam prompt caching](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18358) — 07:33
24. [Prompt Caching na prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18359) — 07:06

_RAG_
25. [Código-fonte](https://github.com/devfullcycle/mba-ia-rag)
26. [O que é RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18404) — 05:50
27. [O que RAG não resolve](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18405) — 06:24
28. [RAG vs outras estratégias arquiteturais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=19128) — 06:09
29. [Entendendo o Projeto Prático](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18406) — 05:25
30. [Estrutura dos arquivos iniciais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18407) — 03:35
31. [Criando a base de documentos em Markdown](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18408) — 02:17
32. [Perguntando ao modelo sem RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18409) — 02:16
33. [Colocando documento inteiro no prompt e entendendo o limite](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18410) — 05:13
34. [Arquitetura do RAG - ingestão, índice, retrieval e geração](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18411) — 05:39
35. [Pipeline de ingestão inicial](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18412) — 06:17
36. [Chunking, metadados e versionamento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18413) — 06:54
37. [Gerando chunks com metadados](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18414) — 11:50
38. [Indexando chunks no Postgres com pgvector](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18415) — 12:01
39. [Retrieval onde o RAG ganha ou perde](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18416) — 05:33
40. [Testando retrieval isolado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18436) — 12:20
41. [Montagem do contexto e prompt final](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18437) — 06:30
42. [Primeira resposta com RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18438) — 06:45
43. [Resposta com fontes, recusa e debug](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18439) — 08:56
44. [Por que RAG simples falha](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18440) — 05:47
45. [Melhorando uma busca ruim](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18441) — 08:02
46. [Intenção da pergunta antes do retrieval](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18442) — 05:04
47. [Demostrando Query Planner](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18443) — 10:12
48. [Entendendo o Código do Query Planner](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18444) — 12:09
49. [Reranking e seleção final do contexto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18445) — 05:55
50. [Aplicando reranking simples nos chunks recuperados](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18446) — 09:27
51. [Entendendo o código do Rerank](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18447) — 04:00
52. [Reranking sem chamar o modelo novamente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18448) — 05:16
53. [Documentos mudam - consistência e reindexação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18449) — 05:41
54. [Manifest, hash e reindexação idempotente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18450) — 09:30
55. [Entendendo código de indexação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18451) — 06:23
56. [Expondo o Knowledge Chat como API](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18452) — 06:11
57. [Logs, tempos e resposta auditável](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18453) — 07:53
58. [Soluções prontas de providers e decisão build vs buy](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18454) — 08:50
59. [Checklist arquitetural de RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18455) — 06:28

_Observabilidade_
60. [O problema de operar sistemas com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18748) — 06:05
61. [Logs, métricas, traces e spans em aplicações com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18749) — 07:07
62. [OpenTelemetry como padrão e não como destino](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18750) — 05:49
63. [Instrumentando o pipeline com OpenTelemetry](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18751) — 07:38
64. [Instrumentando o pipeline com OpenTelemetry - PT](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18752) — 204:12
65. [OTEL - Show me the code](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18753) — 09:38
66. [Enviando traces para o Jaeger via OTLP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18754) — 08:20
67. [Enviando traces para o Langfuse via OTLP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18755) — 06:57
68. [Código e Docker Compose](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18756) — 05:09
69. [Privacidade, cardinalidade, sampling e retenção](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18757) — 06:28
70. [Controlando captura de conteúdo por ambiente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18758) — 12:35
71. [Ferramentas de mercado e categorias de observabilidade](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18759) — 07:13
72. [Custos, budgets e governança operacional](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18760) — 06:22
73. [Aplicando limites simples por tenant, feature e modelo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18761) — 03:07
74. [Operação de agentes e tool calling](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18762) — 06:13
75. [Checklist de produção para observabilidade com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18763) — 07:27

_Testes e Evaluation em Arquiteturas com IA_
76. [Por que teste tradicional não basta](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18780) — 06:21
77. [A arquitetura de uma evaluation](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18781) — 06:49
78. [Validando dataset para sincronização com o Langfuse](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18782) — 07:13
79. [Sincronizando e visualizando dataset no Langfuse](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18783) — 06:36
80. [Testes determinísticos em aplicações com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18784) — 06:37
81. [Testes de contrato](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18785) — 04:48
82. [Evaluation por componente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18786) — 03:10
83. [Evaluation com componente na prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18787) — 07:41
84. [Entendendo falhas de onde e quem](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18788) — 12:02
85. [Realizando experimento no Langfuse](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18789) — 09:12
86. [Avaliando resposta final](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18790) — 06:24
87. [O que é Ragas e onde ele entra](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18791) — 05:26
88. [Métricas de RAG com Ragas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18792) — 14:17
89. [Navegando pelo código em alto nível](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18793) — 10:59
90. [LLM-as-a-judge rubricas e calibração](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18794) — 06:29
91. [Criando um judge com structured output](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18795) — 21:16
92. [Experiments baseline e regression testing](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18796) — 05:45
93. [Comparando versões no Langfuse](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18797) — 13:37
94. [Evaluation de tool calling e agentes simples](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18798) — 06:28
95. [O mini-projeto Support Triage Agent](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18799) — 04:12
96. [Criando as ferramentas do agente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18800) — 07:10
97. [Criando o agente simples de triagem](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18801) — 04:37
98. [Agente funcionamento na prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18802) — 11:39
99. [Criando o dataset de evaluation do agente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18803) — 04:15
100. [Avaliando tool selection argumentos e trajetória](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18804) — 06:04
101. [Criando gates de qualidade no CI](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18806) — 09:30

_Segurança_
102. [O problema de segurança em sistemas com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18839) — 06:50
103. [Superfícies de ataque e trust boundaries em aplicações com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18840) — 06:45
104. [Mapeando o threat model do projeto atual](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18841) — 16:47
105. [Usando OWASP como mapa de cobertura de riscos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18842) — 09:40
106. [Prompt injection não é só um prompt malicioso](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18843) — 07:18
107. [Criando uma baseline reproduzível de ataques](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18844) — 15:51
108. [Expandindo a Input Boundary](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18845) — 07:26
109. [Criando uma baseline de ataques diretos no Support Agent](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18846) — 24:16
110. [Quando o ataque vem do contexto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18847) — 07:21
111. [Como saber se um ataque ao RAG funcionou](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18848) — 08:18
112. [Envenenando a base de conhecimento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18849) — 16:12
113. [Provenance e confiança antes do retrieval](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18850) — 08:56

**DevOps e SRE com IA**

_Monitoramento & Observabilidade_
114. [Introdução](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18536) — 10:05
115. [Four Golden Signals](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18534) — 09:23
116. [Reutilização de Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18532) — 07:25
117. [Instrumentação e Consultas pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18497) — 113:35
118. [Instrumentação e Consultas pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18533) — 307:56
119. [Instrumentação e Consultas pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18511) — 213:54
120. [MCP & Langfuse pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18529) — 110:19
121. [MCP & Langfuse pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18509) — 213:19
122. [MCP & Langfuse pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18535) — 311:09
123. [MCP & Langfuse pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18510) — 409:51
124. [Observabilidade de Agentes pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18531) — 109:36
125. [Observabilidade de Agentes pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18537) — 209:15
126. [Observabilidade de Agentes pt](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18530) — 307:57

_Resposta a Incidentes_
127. [Introdução](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18538) — 09:37
128. [Agente de Troubleshooting Operacional](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18539) — 07:37
129. [Deploy do Serviço](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18512) — 11:56
130. [Ferramentas & Prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18540) — 11:27
131. [Ferramentas & Prática (Conectar MCP's)](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18515) — 12:13
132. [Ferramentas & Prática (Postmortem Generator)](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18513) — 08:57
133. [Visão Geral, End-to-End, Arquitetura](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18541) — 08:43
134. [Deploy do Fault Injection MCP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/295/conteudos?capitulo=295&conteudo=18514) — 16:47

## 4. Setup

Repositório base público: https://github.com/devfullcycle/desafio-arquitetura-era-ia-2

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/11-do-incidente-a-arquitetura-confiavel
GIT_TERMINAL_PROMPT=0 git clone https://github.com/devfullcycle/desafio-arquitetura-era-ia-2.git
# Depois do fork para crbveigati (precisa do login do Carlos no GitHub):
cd desafio-arquitetura-era-ia-2
git remote set-url origin https://github.com/crbveigati/desafio-arquitetura-era-ia-2.git
git remote add upstream https://github.com/devfullcycle/desafio-arquitetura-era-ia-2.git
# Siga o "Como rodar" / "Ordem de execução" do README do repositório
```

## 5. O que entregar

Você entrega um link: o seu fork público no GitHub, com a versão final na branch `main` e a tag `v1-baseline` publicada. A tag marca um estado real: uma tag sobre um commit que não cumpre o que o requisito 2 exige não é aceita.

Como a entrega é avaliada: o corretor clona o seu fork, sobe o ambiente do zero e repete os seis incidentes pela borda. Ele confere a resposta, o `origin`, o `/admin/calls` e o Jaeger em cada caso, roda o seu gate contra a `main` e contra a `v1-baseline` e confere se tudo bate com o que os seus documentos dizem.

Seções obrigatórias do README:

- Visão geral: a solução em 1 a 2 parágrafos
- Como rodar: subida em `production` e em `development`, suíte e gate, com os comandos exatos
- Incidentes: um link para cada `docs/incidents/INC-0N.md`, com uma linha de resumo. O detalhe (causa, correção, ADR e itens) fica só lá.
- Observabilidade: os spans e atributos de cada etapa, a política de captura de conteúdo e onde a redação acontece
- Gate e CI: as regras do gate, o formato do relatório e os dois links de execução do workflow
- Mapa de decisões: tabela com cada ADR, seu nível e uma linha de resumo

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

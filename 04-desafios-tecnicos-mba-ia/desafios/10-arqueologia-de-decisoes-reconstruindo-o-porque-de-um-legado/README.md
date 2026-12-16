# Desafio 10: Arqueologia de Decisões: Reconstruindo o Porquê de um Legado

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

Ao final, o seu fork do repositório base precisa ter:

- as ADRs das decisões arquiteturais da Horalis, de 2019 a 2025, com ciclo de vida e evidências;
- um índice dessas ADRs com a linha do tempo, o grafo de relações e a lista do que você avaliou e concluiu que não pedia ADR;
- o HLD do sistema como ele está hoje;
- os diagramas C4 dos níveis 1 a 3, também do sistema de hoje;
- um README contando como você conduziu a IA nesse trabalho.

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

## 3. Aulas sugeridas antes de codar (48 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Design Docs com IA**

_Documentação na era da IA_
1. [Documentação na era da IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16964) — 04:42
2. [Tipos de documentação e Design Docs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16965) — 05:42
3. [PRDs - Product Requirement Document](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16966) — 07:26
4. [Seções de um PRD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16967) — 04:44
5. [PRDs de Alto Nivel](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16968) — 02:49
6. [PRDs de Feature e casos de uso](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16969) — 06:42
7. [Principais Seções em um PRD de Feature](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16970) — 03:15
8. [Exemplo 1 de PRD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16971) — 07:13
9. [Exemplo 2 de PRD e JSON Opcional](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16972) — 04:52
10. [Prompt para geração de PRD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=16973) — 06:55

_Design e Arquitetura_
11. [Documentos de Design e Arquitetura](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17052) — 02:44
12. [Documentos comuns](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17053) — 06:47
13. [High Level Design](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17054) — 05:13
14. [Exemplo de um High Level Design Document](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17055) — 12:09
15. [Prompt para High Level Design](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17056) — 05:42
16. [Feature Design Doc](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17057) — 04:24
17. [Exemplo de um FDD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17058) — 10:54
18. [Prompt para FDD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17059) — 05:16
19. [Realizando Deep Research](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17060) — 11:24
20. [Adaptando Deep Research a um novo formato](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17061) — 08:58
21. [Gerando um FDD a partir da Deep Research](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17062) — 11:08

_Diagramas - Design e Arquitetura_
22. [Introdução a diagramas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17070) — 04:33
23. [Introdução aos diagramas C](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17071) — 404:21
24. [C1-System Context](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17072) — 07:12
25. [C2-Containers](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17073) — 07:33
26. [C3-Component](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17074) — 07:34
27. [C4-Code](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17075) — 08:31
28. [Prompts e agentes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17076) — 08:38
29. [Gerando diagrama C](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17077) — 412:13
30. [Diagramas Mermaid](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17078) — 04:13
31. [Flowchart e Sequence Diagram](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17079) — 04:32
32. [Prática, Class e ER Diagram](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17080) — 08:01
33. [State Diagram](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17081) — 03:27
34. [Gerando diagramas Mermaid com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17082) — 13:26
35. [Acesso aos prompts](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17083) — 03:52

_Architecture Decision Record_
36. [Introdução a ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17118) — 02:00
37. [Estrutura clássica](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17119) — 07:43
38. [MADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17120) — 08:37
39. [Status, Metadados e Fluxos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17121) — 05:26
40. [Boas práticas e dicas importantes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17122) — 06:09
41. [Quando e recomendável utilizar ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17123) — 08:07
42. [Quando ADRs são opcionais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17124) — 07:46
43. [Quando não devemos usar ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17125) — 06:08
44. [Agente de mapeamento na prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17126) — 21:21
45. [Criando potenciais ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17127) — 10:11
46. [Gerando ADRs com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17128) — 15:43
47. [Linkando e relacionando ADRs](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17129) — 07:22
48. [Considerações finais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/276/conteudos?capitulo=276&conteudo=17130) — 02:35

## 4. Setup

Repositório base público: https://github.com/devfullcycle/mba-ia-desafio-arqueologia-de-decisoes

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/10-arqueologia-de-decisoes-reconstruindo-o-porque-de-um-legado
GIT_TERMINAL_PROMPT=0 git clone https://github.com/devfullcycle/mba-ia-desafio-arqueologia-de-decisoes.git
# Depois do fork para crbveigati (precisa do login do Carlos no GitHub):
cd mba-ia-desafio-arqueologia-de-decisoes
git remote set-url origin https://github.com/crbveigati/mba-ia-desafio-arqueologia-de-decisoes.git
git remote add upstream https://github.com/devfullcycle/mba-ia-desafio-arqueologia-de-decisoes.git
# Siga o "Como rodar" / "Ordem de execução" do README do repositório
```

## 5. O que entregar

Envie o link do seu fork público no GitHub, com tudo na branch `main`. Estrutura sugerida:

```
.
├── README.md
└── docs/
    ├── adrs/
    │   ├── README.md
    │   └── ADR-001-....md
    ├── HLD.md
    └── c4/
        ├── horalis-c1.puml
        ├── horalis-c2.puml
        └── horalis-c3.puml
```

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

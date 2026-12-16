# Desafio 7: Catraca: do brief ao produto em modo agente

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

**Enunciado não encontrado em fonte pública.** Não existe repositório público com o enunciado do Catraca no GitHub da Full Cycle. Ele só aparece na plataforma (item Iniciar).

Não inventei requisitos. Abra o item **Iniciar** do desafio na plataforma e cole o enunciado em `anotacoes/enunciado.md`.

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

## 3. Aulas sugeridas antes de codar (39 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Desenvolvimento em modo agente**

_SDD - Fundamentos_
1. [Introdução a SDD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17765) — 03:38
2. [3 níveis do SDD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17766) — 08:20
3. [Pontos importantes sobre SDD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17767) — 07:39
4. [Limites de SDD com Harness](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17768) — 05:16
5. [Fases de desenvolvimento do projeto pratico](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17769) — 07:18
6. [Entendimento da estrutura da Skill de PRD](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17770) — 06:18
7. [Entendendo Skill mais de perto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17771) — 06:05
8. [Desafio de Integração entre Features](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17772) — 02:51
9. [Detalhes finais da Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17773) — 03:22
10. [Interagindo com a Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17774) — 05:27
11. [Entendendo o PRD gerado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17775) — 09:16
12. [Spec-writer](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17776) — 13:23
13. [Criando especificação e plano](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17777) — 04:07
14. [Analisando especificação e planos gerados](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17778) — 07:30

_SDD em um projeto prático_
15. [Iniciando desenvolvimento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17779) — 09:02
16. [Instalando Skill para Next.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17780) — 04:28
17. [Desenvolvendo primeira feature e PR](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17781) — 11:40
18. [Feature de autenticação e guidance](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17782) — 12:03
19. [Playwright-cli e potenciais problemas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17783) — 05:23
20. [Acessando feature e entendendo problemas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17784) — 05:56
21. [Claude Desktop e Testes E2E com preview](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17785) — 09:47
22. [Codex App - Avaliando critérios](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17786) — 07:27
23. [Agentes com Cursor](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17787) — 05:06
24. [PR e proximos passos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17788) — 04:22
25. [Finalizando feature bloqueante](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17789) — 04:36

_Desenvolvimento paralelo com SDD_
26. [Integração entre features](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17790) — 09:54
27. [Regra de ouro em integrações entre features](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17791) — 03:40
28. [Gerando features em batch com subagentes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17792) — 09:35
29. [Arquitetura do orquestrador para economia de tokens](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17793) — 07:43
30. [Desafios do desenvolvimento paralelo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17794) — 15:59
31. [Guidance mínima no CLAUDE.md](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17795) — 10:21
32. [Skill de implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17796) — 08:12
33. [Entendendo o prompt da Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17797) — 12:36
34. [Executando agentes em paralelo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17798) — 15:34
35. [Background processing finalizado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17799) — 10:56
36. [Video library implementada](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17800) — 08:42
37. [Resolução de conflitos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17801) — 07:07
38. [Finalizando wave](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17802) — 307:03
39. [Considerações finais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17803) — 08:12

## 4. Setup

Sem repositório base público conhecido. Crie o repositório quando tiver o enunciado.

## 5. O que entregar

Desconhecido até ler o enunciado na plataforma. Pelo padrão do módulo, a entrega é um repositório público no GitHub com código e README.

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

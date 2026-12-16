# Desafio 3: Continuando o StreamTube com IA

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

**Enunciado não encontrado em fonte pública.** O repositório público `mba-ia-greenfield-project` é o projeto StreamTube da disciplina (base), mas o enunciado do desafio "Continuando o StreamTube com IA" não está publicado no GitHub da Full Cycle. Ele só aparece na plataforma (item Iniciar).

Não inventei requisitos. Abra o item **Iniciar** do desafio na plataforma e cole o enunciado em `anotacoes/enunciado.md`.

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

## 3. Aulas sugeridas antes de codar (118 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Desenvolvimento de Software e Aplicações com IA**

_Projetos green field_
1. [Projetos Green Field](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17567) — 02:53
2. [Abordagem padrão dos nossos frameworks](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17568) — 05:52
3. [O problema do Hello World](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17569) — 07:50
4. [Skill personalizada](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17570) — 05:18
5. [Fazendo o bootstrap de um projeto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17571) — 06:08
6. [Executando projeto e analisando regras](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17572) — 06:30
7. [Navegando pela Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17573) — 07:13

_Testes automatizados vs IA_
8. [Testes no dia ZERO](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17574) — 02:12
9. [Falsa sensação de segurança](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17575) — 02:30
10. [Definição e categorização de testes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17589) — 10:09
11. [Cobertura de código pode ser um vilão](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17590) — 02:51
12. [Testes desnecessários](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17591) — 08:11
13. [Criando na prática planejamento para remoção de testes sem valor](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17592) — 11:36
14. [Report dos testes que poderiam ser removidos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17593) — 15:23
15. [Caminho feliz vs caminho teste e Edge Cases](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17594) — 03:45
16. [Gerando report the Edge Cases](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17595) — 12:29
17. [Skill para Test Guidelines](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17596) — 15:13
18. [Worth vs NOT worth testing](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17597) — 08:10
19. [Explorando Modos de Criação e de Auditoria](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17598) — 09:34
20. [Executando Skill e recebendo report](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17599) — 11:25
21. [Testes E2E de navegação e playwright-cli](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17600) — 12:11
22. [Realizando primeiros testes de navegação com playwright-cli](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17601) — 06:45
23. [E2E-Nav-Test Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17602) — 10:01
24. [Testando navegação na prática com test case gerado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17603) — 20:24
25. [TDD - Test Driven Developement com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17604) — 04:37
26. [TDD na prática e analise de edge cases](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17605) — 22:40
27. [Case - Reescrita do Next.js através de testes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17606) — 11:00

_Projeto prático - Workflow base - Fundamentos_
28. [Arquitetura do projeto - StreamTube](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17642) — 04:39
29. [Dinâmica de desenvolvimento do projeto Greenfield](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17643) — 01:43
30. [Nossos workflows de desenvolvimento com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17644) — 04:33
31. [Artefatos do Claude Code que vamos usar](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17645) — 04:31
32. [Criando projeto backend com Nest.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17646) — 04:05
33. [Configurando Docker no projeto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17647) — 04:52
34. [Guia de instalação do Docker](https://gist.github.com/argentinaluiz/211ac4389a3d6fefede270c01b2acb5c) — 25:00
35. [Prova dos noves - Usando a IA crua](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17648) — 09:55
36. [A fundação de IA que vamos implementar](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17650) — 03:48
37. [Criando arquivo CLAUDE.md global](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17651) — 08:58
38. [Criando o sub CLAUDE.md do Nest.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17652) — 11:48
39. [Criando as rules](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17653) — 11:21
40. [Dicas de curadoria de skills no projeto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17656) — 10:45
41. [Curadoria da skill de boas práticas do Nest.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17657) — 15:44
42. [Curadoria da skill de boas práticas do TypeORM](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17658) — 08:49
43. [Confrontando rules e skills](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17659) — 07:33
44. [Introdução ao MCP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17693) — 10:35
45. [Workflow dos servidores MCP do projeto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17694) — 02:35
46. [Configurando MCP do Context](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17695) — 712:57
47. [Configurando MCP do PostgreSQL](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17696) — 08:27

_Projeto prático - Workflow base - Implementação_
48. [Introdução ao workflow de desenvolvimento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17697) — 08:26
49. [Introdução ao RPI (Research, Plan e Implement)](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17698) — 05:14
50. [Criando skill de research](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17699) — 12:02
51. [Testando skill de pesquisa](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17700) — 11:37
52. [Visão geral da skill de planejamento da implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17701) — 09:52
53. [Entendendo o conteúdo da skill de planejamento da implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17702) — 22:16
54. [Gerando plano de implementação da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17703) — 0112:52
55. [Implementando fase 01 do projeto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17704) — 10:08
56. [Refatoração e ajustes na fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17705) — 0116:32
57. [Feedback do projeto e ajustes nas rules](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17706) — 10:04
58. [Simplificando código implementado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17714) — 09:43
59. [Fazendo commits com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17715) — 07:45
60. [Criando planejamento de implementação da fase 02 - auth](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17716) — 18:51
61. [Fazendo a skill plan-phase identificar detalhes obscuros](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17717) — 13:25
62. [Gerando plano de implementação da fase 02 otimizado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17718) — 14:41
63. [Revisão do planejamento de implementação da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17719) — 0220:49
64. [Gestão da janela de contexto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17720) — 06:45
65. [Porque deveríamos ter uma SKILL de implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17721) — 06:15
66. [Criando skill de implementação da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17722) — 17:43
67. [Implementando fase 02 de autenticação, usuários e canais](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17723) — 44:06
68. [Avaliando código implementado da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17896) — 0228:24
69. [Primeiro teste humano no projeto - falhou](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17897) — 13:21
70. [Planejamento das correções na fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17898) — 0220:19
71. [Executando as correções da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17899) — 0225:21
72. [Testando fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17900) — 0213:55
73. [Feedback da fundação de IA pós implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17901) — 16:06

_Projeto prático - Workflow base - Design system_
74. [Front-end na era da IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17919) — 13:50
75. [Overview de ferramentas de design](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17920) — 12:57
76. [Teste piloto no Figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17921) — 09:55
77. [Plano do figma e limites do MCP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17922) — 07:26
78. [Configuração do MCP do Figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17923) — 12:19
79. [Usando os servidores MCP do Figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17924) — 15:35
80. [Dicas sobre uso de models e tokens com o MCP do Figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17925) — 07:47
81. [Processo de iniciar um design system](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17926) — 07:47
82. [Problemas na primeira versão do design](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17927) — 17:50
83. [Design final do StreamTube](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17928) — 16:41
84. [Criando projeto Next.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17929) — 12:45
85. [Configuração remota do Figma MCP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17930) — 02:20
86. [Teste falho de puxar tokens do figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17931) — 16:47
87. [Visão sobre a sincronização dos tokens do Figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17932) — 06:19
88. [Skill de auditoria dos tokens do Figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17933) — 19:40
89. [Skill de aplicação dos tokens no código](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17934) — 31:43
90. [Instalação e configuração do shadcn](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17935) — 09:34
91. [Sincronizando globals.css com o Figma](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17936) — 19:53
92. [Criando botão com o novo design system](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17937) — 15:18
93. [Criando regras do design system](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17938) — 29:30

_Projeto prático - Workflow base - RPI & Frontend_
94. [Introdução ao novo clico de desenvolvimento com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17939) — 02:44
95. [Revisando workflow de planejamento da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17940) — 08:05
96. [Entendendo workflow de desenvolvimento expandido](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17941) — 12:58
97. [Adaptando as decisões técnicas existentes para o novo formato](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17942) — 11:47
98. [Adaptando as fases implementadas para o novo formato](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17943) — 14:56
99. [Criando openapi do projeto - planejamento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17944) — 18:24
100. [Criando OpenAPI do projeto - implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17945) — 28:23
101. [Entendendo subagents do workflow de desenvolvimento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17946) — 15:20
102. [Criando fundação de IA para o Next.js e atualizado do Nest.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17947) — 14:44
103. [Estratégias de testes no front-end que iremos usar](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17948) — 09:24
104. [Defindo instrução de testes no CLAUDE.md](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17949) — 09:41
105. [Criando skill guia de testes do Next.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17950) — 06:33
106. [Desenvolvendo config, openapi e msw do Next.js - parte](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17951) — 123:16
107. [Desenvolvendo config, openapi e msw do Next.js - parte](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17952) — 229:24
108. [Entendendo a skill de inventário das telas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17954) — 13:47
109. [Criando arquivo de decisões técnicas da fase 02 de frontend](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17953) — 06:40
110. [Criando inventários das telas da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17955) — 0215:06
111. [Planejamento o contexto da fase 02 de front-end](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17956) — 23:31
112. [Melhorias nas instruções de playwright e msw](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17957) — 08:44
113. [Gerando guia de testes do Next.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17958) — 02:47
114. [Criando plano de implementação da fase 02 de frontend](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17959) — 23:23
115. [Criando specs para testes e2e](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17960) — 10:34
116. [Implementação da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17961) — 0227:34
117. [Avaliando implementação da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17962) — 0215:53
118. [Avaliando implementação da fase](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17963) — 0204:24

## 4. Setup

Repositório base público: https://github.com/devfullcycle/mba-ia-greenfield-project

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/03-continuando-o-streamtube-com-ia
GIT_TERMINAL_PROMPT=0 git clone https://github.com/devfullcycle/mba-ia-greenfield-project.git
# Depois do fork para crbveigati (precisa do login do Carlos no GitHub):
cd mba-ia-greenfield-project
git remote set-url origin https://github.com/crbveigati/mba-ia-greenfield-project.git
git remote add upstream https://github.com/devfullcycle/mba-ia-greenfield-project.git
# Siga o "Como rodar" / "Ordem de execução" do README do repositório
```

## 5. O que entregar

Desconhecido até ler o enunciado na plataforma. Pelo padrão do módulo, a entrega é um repositório público no GitHub com código e README.

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

# Desafio 8: Balcão: domando um legado para agentes

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

Entregar, num fork público do repositório base:

- um comando que sobe o Balcão inteiro a partir de um clone limpo, e outro que derruba;
- duas cópias do projeto (worktrees) rodando ao mesmo tempo, sem dividir porta, banco, anexos nem worker;
- um comando de gates que barra as dez invariantes deste enunciado e pelo menos duas regras suas, com o código passando em todas;
- um hook do Git que roda gates antes de cada commit;
- um `AGENTS.md` enxuto, como porta de entrada dos agentes;
- um registro de incidentes que mostra o harness aprendendo com os erros do agente;
- a API funcionando exatamente como antes.

Esforço de referência: de 5 a 8 horas, somando o tempo dos agentes e o seu.

Enunciado completo: `mba-ia-desafio-harness-legado/ENUNCIADO.md` (repositório público devfullcycle/mba-ia-desafio-harness-legado).

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork público do repositório base)
- Node.js 22+, Docker com Docker Compose

Tecnologias e restrições do enunciado:

- Agente de código: Claude Code, Codex, Gemini CLI ou Cursor (pode combinar).
- Git e GitHub.
- Docker.

A máquina do avaliador tem só Linux ou macOS, Docker, Git e Node.js LTS. Seus scripts precisam rodar nela; qualquer outra coisa roda em container. No Windows, desenvolva no WSL.

## 3. Aulas sugeridas antes de codar (47 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Desenvolvimento em modo agente**

_Introdução a Harness Engineering_
1. [Introdução e o que esperar](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17877) — 02:11
2. [O que é Agent Harness](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17878) — 05:21
3. [General-purpose harness](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17879) — 06:01
4. [User Harness](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17880) — 05:03
5. [Harness vs Context vs Prompt Engineering](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17881) — 07:06
6. [Parenteses para artigos importantes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17882) — 02:25
7. [Desafios para domar o Agente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17883) — 08:29
8. [Context anexiety e Self-evaluation](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17884) — 04:52

_Princípios de Harness Engeering_
9. [Principios e Ambiente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17885) — 02:25
10. [Orquestração de subagentes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17886) — 08:00
11. [Artefatos e estado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17887) — 05:25
12. [Unidades pequenas e verificaveis](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17888) — 03:33
13. [Guardrails e enforcements mecânicos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17889) — 04:35
14. [Evaluation](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17890) — 04:45
15. [Criterios de qualidade e rubrics](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17891) — 04:45
16. [Verificação funcional](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17892) — 04:06
17. [Observabilidade](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17893) — 02:57
18. [Gestão de degradação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17894) — 04:59

_Projeto prático_
19. [Criação da Skill e Entrevista](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17966) — 04:45
20. [SKILL.md e Referencias](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17967) — 05:03
21. [Scaffolding e scripts na skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17968) — 05:13
22. [AGENTS.md](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17969) — 05:51
23. [Gates do Projeto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17970) — 09:27
24. [Gates do projeto e scripts de inicialização](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17971) — 07:03
25. [Guidelines de UI](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17972) — 04:20
26. [Tokens e Design System](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17973) — 03:51
27. [Design System e AGENTS.md](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17974) — 02:33

_Desenvolvendo projeto prático_
28. [PDR Writer e Tracking](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17975) — 04:04
29. [Gerando arquivo de tracking](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17976) — 03:05
30. [SpecWriter na prática](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17978) — 03:19
31. [Avaliando arquivos gerados e contract.md](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17979) — 04:58
32. [Desenvolvendo Landing Page](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17980) — 08:31
33. [Evaluator](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17981) — 03:31
34. [Avaliação e report gerado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17982) — 04:26

_Pós implementação_
35. [Especificando login para implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17983) — 04:59
36. [Realizando ciclo completo de imlpementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17984) — 17:18
37. [Entendendo Workflow](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17985) — 09:36
38. [Avaliando aspectos importantes pós-implementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17986) — 07:56
39. [Seeds e atualizando init.sh](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17987) — 10:21
40. [Revisando AGENTS.md e criando PR](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17988) — 12:30

_Nova feature - desafio inicial_
41. [Organizando documentações](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17989) — 05:14
42. [Assets estáticos e problemas relacionados no contrato](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17990) — 04:48
43. [Geração de script de assets](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17991) — 17:59
44. [Implementando feature de upload](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17992) — 10:27
45. [Validando imlpementação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17993) — 04:37
46. [Executando simplify](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17994) — 05:31
47. [AGENTS.md improver](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/288/conteudos?capitulo=288&conteudo=17995) — 10:19

## 4. Setup

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/08-balcao-domando-um-legado-para-agentes/mba-ia-desafio-harness-legado
# Depois do fork (login do Carlos no GitHub):
git remote set-url origin https://github.com/crbveigati/mba-ia-desafio-harness-legado.git
git remote add upstream https://github.com/devfullcycle/mba-ia-desafio-harness-legado.git
# Node 22 portátil instalado em ~/mba-fullcycle/.tools/node (coloque no PATH):
export PATH=~/mba-fullcycle/.tools/node/bin:$PATH
# Siga "Como subir" do README.md do repositório
```

## 5. O que entregar

Um fork público do repositório base, com tudo na branch `main`, cujo README tenha:

- Como rodar: pré-requisitos, os comandos de subir, derrubar e gates, e o que a subida informa.
- Contas da seed.
- Gates: as regras (G1 a G10 e as suas), a ferramenta de cada uma e como aplicar o exemplo de violação de cada regra própria.
- Decisões: como as cópias foram isoladas, como as violações que já existiam foram corrigidas e o que mudou na documentação para agentes.
- O link para o registro de incidentes.

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

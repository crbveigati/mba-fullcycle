# Desafio 2: Skill de Auditoria e Refatoração Arquitetural

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

Você deve entregar uma Skill capaz de:

- Analisar uma codebase detectando linguagem, framework e arquitetura atual
- Identificar anti-patterns e code smells, classificando por severidade com arquivo e linha exatos
- Gerar um relatório de auditoria estruturado com todos os achados
- Refatorar o projeto para o padrão MVC (Model-View-Controller), eliminando os problemas encontrados
- Validar o resultado garantindo que a aplicação continua funcionando após as mudanças

A skill deve ser agnóstica de tecnologia, funcionando com diferentes linguagens e frameworks.

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

Tecnologias exigidas pelo enunciado:

- **Ferramenta:** uma das três opções abaixo (não são aceitas outras ferramentas):
  - Claude Code
  - Gemini CLI
  - OpenAI Codex
- **Recurso:** Custom Skills (ou o equivalente na ferramenta escolhida)
- **Formato dos arquivos de referência:** Markdown
- **Projetos-alvo:** Python/Flask (2 projetos) e Node.js/Express (1 projeto) (fornecidos no repositório base)

> **Nota sobre a ferramenta:** Os exemplos deste documento usam o Claude Code (`.claude/skills/`) como referência, pois é a ferramenta utilizada no curso. Se você optar por Gemini CLI ou Codex, adapte o nome da pasta e o comando de invocação conforme a convenção dela — o conceito de skill e a estrutura interna (SKILL.md + arquivos de referência) permanecem os mesmos.

## 3. Aulas sugeridas antes de codar (42 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Desenvolvimento de Software e Aplicações com IA**

_Skills_
1. [Introdução ao Project Skills](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17520) — 01:30
2. [Os problemas que as Skills resolvem](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17521) — 08:40
3. [Mapeamento de Skills em um projeto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17522) — 04:12
4. [Racionais para mapeamento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17523) — 08:28
5. [Racionais para Linguagens, Frameworks e Ferramentas](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17524) — 08:34
6. [Skills oficiais da Anthropic](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17525) — 04:09
7. [Skills.sh](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17526) — 08:35
8. [Skills em workflows](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17527) — 04:07
9. [Frontmatter](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17528) — 12:20
10. [Skills e arquivos de referencia](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17529) — 16:22
11. [Criando servidor MCP com Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17530) — 12:44
12. [Skill Personalizada da Full Cycle](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17531) — 08:18
13. [Página gerada com a Skill da Full Cycle](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17532) — 03:17
14. [Progressive disclosure](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17542) — 07:20
15. [Conditional details](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17543) — 07:26
16. [Agents.md vs Skills e Progressive disclosure](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17544) — 08:10
17. [Criando nossa primeira skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17545) — 18:13
18. [Utilizando nossa Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17546) — 13:31
19. [Skill como comando e formatos de invocação](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17547) — 06:26
20. [Entendendo contexto da Skill de Next.js](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17548) — 06:53
21. [Colocando Skill em Pratica usando tmux](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17549) — 15:45
22. [Deep diving na Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17550) — 07:15
23. [AgentSkills.io e Finalização](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/283/conteudos?capitulo=283&conteudo=17551) — 04:20

**IA Labs**

_Skills_
24. [Código-fonte](https://github.com/devfullcycle/mba-ia-labs-skills) — 200:00
25. [O que é uma skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18267) — 14:26
26. [Frontmatter e progressive discloure](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18268) — 14:57
27. [Arquitetura por trás da Skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18269) — 14:26
28. [Primeira skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18270) — 06:10
29. [Frontmatter](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18271) — 18:00
30. [Framework de decisão - vira ou não skill](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18272) — 16:11
31. [Melhorando description](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18273) — 07:49
32. [Skill N](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18274) — 311:26
33. [Conectando skill ao mundo externo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18275) — 12:57
34. [Best practice - skills](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18276) — 16:46
35. [Orquestração de Skills e subskills](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18277) — 35:11
36. [Orquestração com script deterministico](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18278) — 21:01
37. [Skills e subagents](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18279) — 16:55
38. [Evalution skills](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18280) — 29:34
39. [Evaluation trigger](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18281) — 11:11
40. [Skill com MCP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18282) — 17:40
41. [Evalution com promptfoo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18283) — 19:45
42. [Finalizando](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/294/conteudos?capitulo=294&conteudo=18284) — 01:56

**Arquitetura na Era da IA**

## 4. Setup

Repositório base público: https://github.com/devfullcycle/mba-ia-refactor-projects-skill

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/02-skill-de-auditoria-e-refatoracao-arquitetural
GIT_TERMINAL_PROMPT=0 git clone https://github.com/devfullcycle/mba-ia-refactor-projects-skill.git
# Depois do fork para crbveigati (precisa do login do Carlos no GitHub):
cd mba-ia-refactor-projects-skill
git remote set-url origin https://github.com/crbveigati/mba-ia-refactor-projects-skill.git
git remote add upstream https://github.com/devfullcycle/mba-ia-refactor-projects-skill.git
# Siga o "Como rodar" / "Ordem de execução" do README do repositório
```

## 5. O que entregar

Repositório público no GitHub (fork do repositório base) contendo:

- Skill completa em `.claude/skills/refactor-arch/` (dentro dos 3 projetos)
- Código refatorado dos 3 projetos (resultado da execução da Fase 3, commitado no repositório)
- Relatórios de auditoria em `reports/` (3 arquivos)
- `README.md` atualizado

### Estrutura do repositório

Faça um fork do repositório base contendo os três projetos com code smells.

> **Nota:** A estrutura abaixo usa Claude Code como exemplo (`.claude/skills/`). Se estiver usando outra ferramenta, adapte os caminhos conforme a convenção dela.

```
desafio-skills/
├── README.md                              # Sua documentação
│
├── code-smells-project/                   # Projeto 1 — Python/Flask (API de E-commerce)
│   ├── .claude/
│   │   └── skills/
│   │       └── refactor-arch/             # ← SUA SKILL AQUI
│   │           ├── SKILL.md
│   │           └── (arquivos de referência)
│   ├── app.py
│   ├── controllers.py
│   ├── models.py
│   ├── database.py
│   └── requirements.txt
│
├── ecommerce-api-legacy/                  # Projeto 2 — Node.js/Express (LMS API com checkout)
│   ├── .claude/
│   │   └── skills/
│   │       └── refactor-arch/             # ← CÓPIA DA SKILL
│   │           └── ...
│   ├── src/
│   │   ├── app.js
│   │   ├── AppManager.js
│   │   └── utils.js
│   ├── api.http
│   └── package.json
│
├── task-manager-api/                      # Projeto 3 — Python/Flask (API de Task Manager)
│   ├── .claude/
│   │   └── skills/
│   │       └── refactor-arch/             # ← CÓPIA DA SKILL
│   │           └── ...
│   ├── app.py
│   ├── database.py
│   ├── seed.py
│   ├── requirements.txt
│   ├── models/
│   ├── routes/
│   ├── services/
│   └── utils/
│
└── reports/                               # Relatórios gerados
    ├── audit-project-1.md                 # Saída da Fase 2 no projeto 1
    ├── audit-project-2.md                 # Saída da Fase 2 no projeto 2
    └── audit-project-3.md                 # Saída da Fase 2 no projeto 3
```

**O que você vai criar:**

- `.claude/skills/refactor-arch/` — A skill completa (SKILL.md + arquivos de referência)
- Código refatorado dos 3 projetos — resultado da execução da Fase 3, commitado no repositório
- `reports/audit-project-{1,2,3}.md` — Relatório de auditoria de cada projeto
- `README.md` — Documentação do seu processo

**O que já vem pronto:**

- `code-smells-project/` — API de E-commerce Python/Flask com code smells intencionais

_(trecho; texto completo no README do repositório base)_

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

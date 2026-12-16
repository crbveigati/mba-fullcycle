# Desafio 9: Acesso na medida: a esteira de acessos da Nimbus

Passo a passo para começar e concluir o desafio. Nada é enviado nem concluído na plataforma Full Cycle por aqui: a entrega é feita pelo Carlos.

## 1. Objetivo

Entregar, num fork público do repositório base:

- uma API em Python que recebe pedidos de admissão e de desligamento em texto livre e segue o contrato deste enunciado;
- um agente que interpreta o pedido, com o diretório da empresa consultado pelo servidor MCP;
- um workflow que aplica a política em código, provisiona nos quatro sistemas em paralelo e espera aprovação do gestor para o que é sensível;
- uma trilha de auditoria por pedido;
- um README com a arquitetura, o lugar de cada garantia no código e como rodar.

## 2. Pré-requisitos

- Conta na plataforma Full Cycle e acesso ao módulo Desafios Técnicos - MBA IA
- Conta GitHub crbveigati (fork do repositório base e repositório público de entrega)
- Git, Docker com Docker Compose

Tecnologias exigidas pelo enunciado:

- Python 3.12 ou superior, com o projeto gerenciado por uv. O `pyproject.toml` já existe: adicione suas dependências nele.
- Google ADK na série 2, na versão 2.2.0 (a do curso) ou mais nova, com a versão exata fixada.
- Modelos Gemini, com chave do Google AI Studio. O modelo de cada agente é escolha sua: consulte os limites ativos do seu projeto no próprio Google AI Studio. Como ordem de grandeza, o fluxo do avaliador faz algumas dezenas de chamadas ao modelo.
- As pastas `dados/`, `nimbus/` e `testes/` não podem ser alteradas, e o código da sua solução não importa nada de `nimbus/`: aquele pacote é o mundo externo, não biblioteca. Os serviços simulados sobem com os comandos acima, na configuração padrão.
- A sua API responde em `http://localhost:8000` e sobe com um comando documentado no README.
- O diretório da empresa é consultado pelo servidor MCP, nunca lendo `dados/diretorio.json` direto.
- Nenhuma chave de API versionada: o `.env` fica fora do Git e o `.env.example` é versionado com os nomes das variáveis e sem nenhum segredo.
- Se esbarrar em uma limitação do framework, documente no README o que encontrou e como contornou, em vez de abandonar a garantia.

## 3. Aulas sugeridas antes de codar (56 itens, em ordem)

Fonte: índice de aulas do MBA (Notion: https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e).

**Desenvolvimento de Agentes com IA**

_Tools_
1. [O Que É Uma Tool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18098) — 07:26
2. [Como Criar Uma Boa Tool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18099) — 10:09
3. [Fluxo de Invocação da Tool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18100) — 04:57
4. [Rodando Agentes com Adk Web](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18101) — 09:49
5. [Aprovando Execução de Tools](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18102) — 20:42

_Workflows_
6. [Introdução aos workflows](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18565) — 11:18
7. [O grafo do workflows](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18566) — 05:09
8. [Primeiro exemplo com workflow](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18567) — 11:53
9. [Criando nó function code para triage do ticket](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18568) — 15:46
10. [Roteamento do grafo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18569) — 11:46
11. [Criando agente de atendimento com MCP](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18570) — 22:28
12. [Agentool e integração ao atendimento ao grafo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18571) — 20:33
13. [Reflexão sobre determinismo e não-determinismo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18572) — 05:05
14. [Agente investigador de estorno](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18573) — 09:54
15. [Estorno automatizado](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18574) — 14:02
16. [Linear, InputSchema e agente de escalonamento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18575) — 20:24
17. [Adicionando escalonamento no workflow](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18576) — 12:14
18. [Finalizando o workflow com RequestInput](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18577) — 13:35
19. [Limitação do Workflow com Tool Confirmation](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18578) — 05:16
20. [Exemplo de aplicação WEB com os agentes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18579) — 17:31

_Subagents_
21. [Introdução aos Subagents](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18256) — 11:00
22. [Primeiro Exemplo de Subagents](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18257) — 07:19
23. [Tool Transfer To Agent e Autoflow](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18258) — 18:13
24. [Autoflow e Agent Description](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18259) — 11:04
25. [Bloqueio Transfer To Agent para Coordenador e Subagents](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18260) — 10:15
26. [Agente Mode Chat](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18261) — 03:26
27. [Agente Mode Single Turn](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18262) — 19:20
28. [Agenttool](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18263) — 07:14
29. [Agente Mode Task](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18264) — 13:49
30. [Material Didático Sobre o Capítulo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18265) — 00:49

_Session app and runners_
31. [Introdução a session, app and runners](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18476) — 02:57
32. [Primeiro execução personalizada de um agente](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18477) — 14:17
33. [O artefato App](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18478) — 07:26
34. [Primeiro contato com o padrão async](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18479) — 11:25
35. [Primeiro contato com aplicação web agêntica](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18480) — 05:22
36. [O que seria uma aplicação agêntica](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18481) — 02:59
37. [Primeiro exemplo de conversação usando a WEB](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18482) — 12:27
38. [Padrão generators](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18483) — 09:55
39. [Padrão async e event loop](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18484) — 11:50
40. [Persistência da sessão no banco de dados](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18485) — 22:37
41. [Arqutietura do runtime do ADK](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18486) — 13:31
42. [States](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18487) — 19:54
43. [Hands-on com state delta e outros detalhes](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18488) — 19:41
44. [Output schema](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/290/conteudos?capitulo=290&conteudo=18489) — 16:43

**Arquitetura na Era da IA**

_Segurança_
45. [O problema de segurança em sistemas com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18839) — 06:50
46. [Superfícies de ataque e trust boundaries em aplicações com IA](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18840) — 06:45
47. [Mapeando o threat model do projeto atual](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18841) — 16:47
48. [Usando OWASP como mapa de cobertura de riscos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18842) — 09:40
49. [Prompt injection não é só um prompt malicioso](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18843) — 07:18
50. [Criando uma baseline reproduzível de ataques](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18844) — 15:51
51. [Expandindo a Input Boundary](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18845) — 07:26
52. [Criando uma baseline de ataques diretos no Support Agent](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18846) — 24:16
53. [Quando o ataque vem do contexto](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18847) — 07:21
54. [Como saber se um ataque ao RAG funcionou](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18848) — 08:18
55. [Envenenando a base de conhecimento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18849) — 16:12
56. [Provenance e confiança antes do retrieval](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18850) — 08:56

## 4. Setup

Repositório base público: https://github.com/devfullcycle/mba-ia-desafio-esteira-de-acessos

```bash
cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/09-acesso-na-medida-a-esteira-de-acessos-da-nimbus
GIT_TERMINAL_PROMPT=0 git clone https://github.com/devfullcycle/mba-ia-desafio-esteira-de-acessos.git
# Depois do fork para crbveigati (precisa do login do Carlos no GitHub):
cd mba-ia-desafio-esteira-de-acessos
git remote set-url origin https://github.com/crbveigati/mba-ia-desafio-esteira-de-acessos.git
git remote add upstream https://github.com/devfullcycle/mba-ia-desafio-esteira-de-acessos.git
# Siga o "Como rodar" / "Ordem de execução" do README do repositório
```

## 5. O que entregar

- Link do fork público do repositório base, com tudo na branch `main`.
- `README.md` na raiz, substituindo este enunciado.

O README tem três seções. Arquitetura descreve o grafo do workflow, cada nó e cada agente, com o motivo de cada escolha. Garantias mostra, para cada uma das cinco, o arquivo e o trecho do código que a implementam e por que ela não depende do que o modelo decide. Como rodar traz os pré-requisitos, as variáveis do `.env`, os comandos para subir os serviços da Nimbus e a sua API.

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/), arquivo [anotacoes/progresso.md](anotacoes/progresso.md).

# Desafio 1: Ingestão e busca semântica com LangChain e PostgreSQL

- **Módulo:** 04. Desafios Técnicos - MBA IA (Projeto Integrador / TCC)
- **Índice de aulas no Notion:** [Aulas — Desafios Técnicos - MBA IA](https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e)
- **Entrega:** repositório público no GitHub (código + README)
- **Status:** em andamento
- **Progresso:** registre em [anotacoes/progresso.md](anotacoes/progresso.md)
- **Repositório oficial de entrega:** [crbveigati/mba-ia-desafio-ingestao-busca](https://github.com/crbveigati/mba-ia-desafio-ingestao-busca) (aqui o código aparece só como espelho; a entrega vale pelo fork).

## 1. Objetivo

Construir um sistema que lê o `document.pdf`, guarda seus trechos como vetores no PostgreSQL com pgvector e responde perguntas feitas no terminal (CLI) usando **somente** o conteúdo do PDF.

## 2. Pré-requisitos

- [ ] Python 3.10 ou superior (`python3 --version`)
- [ ] Docker e Docker Compose (`docker compose version`)
- [ ] Conta na plataforma Full Cycle
- [ ] Acesso às aulas do módulo Desafios Técnicos - MBA IA
- [ ] Uma chave de API: OpenAI **ou** Gemini (Google)
- [ ] Conta no GitHub: **crbveigati**

## 3. Aulas para assistir antes de codar

Siga esta ordem.

**a) Desafios Técnicos - MBA IA** — Notion: [Aulas — Desafios Técnicos - MBA IA](https://app.notion.com/p/438df321755b81a4ba42d834f8f00b2e)

1. [Como funciona este módulo](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/266/conteudos?capitulo=266&conteudo=16565)
2. [Perguntas Frequentes (Q&A)](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/266/conteudos?capitulo=266&conteudo=16566)
3. Capítulo "Ingestão e busca semântica com LangChain e PostgreSQL": item [Iniciar (desafio)](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/266/conteudos) — é o enunciado do desafio, com o repositório template.

**b) Fundamentos de IA Generativa** — Notion: [Aulas — Fundamentos de IA Generativa](https://app.notion.com/p/438df321755b810689c1ff49f66426fd)

4. [Hands on - Similaridade](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/263/conteudos?capitulo=263&conteudo=16401)
5. [Arquitetura RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/263/conteudos?capitulo=263&conteudo=16404)

**c) Arquitetura na Era da IA** — Notion: [Aulas — Arquitetura na Era da IA](https://app.notion.com/p/438df321755b8197b4fceff6e267ebb0). É aqui que estão as aulas práticas de embeddings, pgvector, LangChain e RAG.

6. [O que é um modelo de embedding](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18345)
7. [Gerando embeddings de textos](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18346)
8. [Preparando pgvector e salvando embeddings](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18349)
9. [Buscando respostas parecidas com pgvector](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18350)
10. [Refazendo exemplo utilizando LangChain](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18355)
11. [O que é RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18404)
12. [Arquitetura do RAG - ingestão, índice, retrieval e geração](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18411)
13. [Chunking, metadados e versionamento](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18413)
14. [Gerando chunks com metadados](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18414)
15. [Indexando chunks no Postgres com pgvector](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18415)
16. [Primeira resposta com RAG](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/291/conteudos?capitulo=291&conteudo=18438)
17. Código-fonte do capítulo RAG: [devfullcycle/mba-ia-rag](https://github.com/devfullcycle/mba-ia-rag)

Obs.: no índice de aulas, o módulo **Desenvolvimento de Software e Aplicações com IA** ([Notion](https://app.notion.com/p/438df321755b818aba52d7f9f1aabcee)) não tem aula de LangChain, RAG, embeddings ou pgvector. Opcional: [Embedding distance](https://plataforma.fullcycle.com.br/courses/a091b0fe-a5c6-4287-a3d3-1ec61defcfd3/413/224/267/conteudos?capitulo=267&conteudo=16867), em Prompt Engineering.

## 4. Preparação do ambiente

**Stack:** Python, LangChain, PostgreSQL com pgvector via Docker Compose, OpenAI ou Gemini.

1. **Fork.** No GitHub, faça o fork de https://github.com/devfullcycle/mba-ia-desafio-ingestao-busca para a conta **crbveigati**.

2. **Clone** o fork nesta pasta (o fork ainda não existe; comando pendente, sem login, repositório público):

   ```bash
   cd ~/mba-fullcycle/04-desafios-tecnicos-mba-ia/desafios/01-ingestao-e-busca-semantica-com-langchain-e-postgresql
   GIT_TERMINAL_PROMPT=0 git clone https://github.com/crbveigati/mba-ia-desafio-ingestao-busca.git
   cd mba-ia-desafio-ingestao-busca
   ```

   O clone cria a subpasta `mba-ia-desafio-ingestao-busca/`, porque esta pasta já tem este README. Todo o código do desafio fica dentro dela.

3. **Ambiente virtual e dependências:**

   ```bash
   python3 -m venv venv
   source venv/bin/activate
   pip install -r requirements.txt
   ```

   Pacotes esperados: `langchain`, `langchain-openai` e/ou `langchain-google-genai`, `langchain-postgres`, `langchain-community`, `pypdf`, `psycopg`, `python-dotenv`. Confira o `requirements.txt` do template e complete o que faltar.

4. **Banco (PostgreSQL + pgvector):**

   ```bash
   docker compose up -d
   ```

5. **Variáveis de ambiente:**

   ```bash
   cp .env.example .env
   ```

   Preencha no `.env` a chave da API (OpenAI ou Gemini), os modelos e a conexão com o banco. **O `.env` deve estar no `.gitignore`.** Nunca faça push de segredos. Se a chave não estiver disponível, deixe um placeholder no `.env`.

6. **Ingestão do PDF:**

   ```bash
   python src/ingest.py
   ```

   Usa `PyPDFLoader` para ler o `document.pdf`, `RecursiveCharacterTextSplitter` com chunk 1000 e overlap 150, e grava os embeddings no `PGVector`.

7. **Chat no terminal:**

   ```bash
   python src/chat.py
   ```

   A busca usa `similarity_search_with_score(query, k=10)` (implementada em `src/search.py`) e o prompt fixo do enunciado.

## 5. O que entregar

**Entregável oficial:** um repositório **público** no GitHub com todo o código-fonte e um README com instruções claras de execução.

Checklist do que o enunciado exige:

- [ ] Estrutura obrigatória:
  ```
  ├── docker-compose.yml
  ├── requirements.txt
  ├── .env.example
  ├── src/
  │   ├── ingest.py
  │   ├── search.py
  │   └── chat.py
  ├── document.pdf
  └── README.md
  ```
- [ ] Ingestão: PDF dividido em chunks de **1000 caracteres com overlap de 150**, cada chunk convertido em embedding e salvo no PostgreSQL com pgvector.
- [ ] Busca: os **10 resultados mais relevantes (k=10)** via `similarity_search_with_score`.
- [ ] **Prompt fixo** do enunciado (CONTEXTO + REGRAS), respondendo só com base no contexto e, quando a informação não estiver nele, respondendo: **"Não tenho informações necessárias para responder sua pergunta."**
- [ ] **Chat via CLI** (`python src/chat.py`).
- [ ] `.env.example` preenchido como modelo, **sem a chave real**; `.env` fora do Git.
- [ ] README com instruções de execução (venv, `.env`, `docker compose up -d`, `python src/ingest.py`, `python src/chat.py`).

**Testes:** o enunciado **não exige testes automatizados**. Eles são opcionais, mas recomendados. Faça pelo menos um teste manual no chat:
- uma pergunta cuja resposta **está** no PDF → deve responder com base no PDF;
- uma pergunta **fora** do PDF (ex.: "Qual é a capital da França?") → deve responder "Não tenho informações necessárias para responder sua pergunta."

**Documento:** o "documento" do desafio é o `document.pdf` (o PDF que é ingerido) mais o `README.md` com as instruções. Não há outro documento a entregar.

A entrega na plataforma Full Cycle é feita por você. Nada foi enviado nem concluído por aqui.

## 6. Onde acompanhar o progresso

Na subpasta [anotacoes/](anotacoes/) deste desafio. O checklist dos passos está em [anotacoes/progresso.md](anotacoes/progresso.md). Use a pasta também para anotações das aulas.

# Progresso — Desafio 1: Ingestão e busca semântica com LangChain e PostgreSQL

Guia completo: [../README.md](../README.md)

Status em 16/12/2026: **EM ANDAMENTO — código pronto e enviado ao fork; falta a chave de API para ingerir e testar o chat.**

## 2. Pré-requisitos
- [x] Python 3.10+ (3.12.3 no WSL Dataprev)
- [x] Docker e Docker Compose (Docker Engine 29.9.3; crbveiga adicionado ao grupo docker)
- [x] Conta na plataforma Full Cycle
- [ ] Acesso às aulas do módulo Desafios Técnicos - MBA IA
- [ ] Chave de API OpenAI ou Gemini — BLOQUEADO: sem chave; .env tem OPENAI_API_KEY=COLOQUE_SUA_CHAVE_AQUI
- [x] Conta GitHub crbveigati

## 3. Aulas
- [ ] Como funciona este módulo (Desafios Técnicos)
- [ ] Perguntas Frequentes (Q&A) (Desafios Técnicos)
- [ ] Iniciar (desafio) — enunciado
- [ ] Hands on - Similaridade (Fundamentos de IA Generativa)
- [ ] Arquitetura RAG (Fundamentos de IA Generativa)
- [ ] O que é um modelo de embedding (Arquitetura na Era da IA)
- [ ] Gerando embeddings de textos
- [ ] Preparando pgvector e salvando embeddings
- [ ] Buscando respostas parecidas com pgvector
- [ ] Refazendo exemplo utilizando LangChain
- [ ] O que é RAG
- [ ] Arquitetura do RAG - ingestão, índice, retrieval e geração
- [ ] Chunking, metadados e versionamento
- [ ] Gerando chunks com metadados
- [ ] Indexando chunks no Postgres com pgvector
- [ ] Primeira resposta com RAG

## 4. Ambiente
- [x] Fork do template para crbveigati (https://github.com/crbveigati/mba-ia-desafio-ingestao-busca)
- [x] Clone nesta pasta (mba-ia-desafio-ingestao-busca/; origin = fork, upstream = devfullcycle)
- [x] `python3 -m venv venv` e `source venv/bin/activate`
- [x] `pip install -r requirements.txt` (pip check: sem conflitos)
- [x] `docker compose up -d` (postgres_rag na porta 5433 do host, porque a 5432 já está ocupada no Windows; extensão vector 1.0.0 ativa; pg_isready OK)
- [x] `.env` criado a partir do `.env.example` (`.env` no `.gitignore`) — chave é placeholder
- [x] Implementar `src/ingest.py`
- [ ] Rodar `python src/ingest.py` — BLOQUEADO: openai.AuthenticationError 401 invalid_api_key (placeholder). PDF lido: 34 páginas, 67 chunks.
- [x] Implementar `src/search.py`
- [x] Implementar `src/chat.py`
- [ ] Rodar `python src/chat.py` com resposta — BLOQUEADO: mesma 401

## 5. Entrega
- [x] Estrutura obrigatória completa
- [x] Chunks 1000 / overlap 150
- [x] `similarity_search_with_score` com k=10
- [x] Prompt fixo com o fallback "Não tenho informações necessárias para responder sua pergunta."
- [ ] Chat via CLI funcionando — BLOQUEADO: chave de API
- [ ] Teste manual: pergunta dentro do PDF ("Qual o faturamento da empresa Alfa Energia S.A.?" — esperado R$ 722.875.391,46) — BLOQUEADO: 401
- [ ] Teste manual: pergunta fora do PDF ("Qual é a capital da França?") — BLOQUEADO: 401
- [x] README com instruções de execução (COMO_EXECUTAR.md + aviso no topo do README)
- [x] Nenhum segredo no repositório (varredura feita antes do push)
- [x] Push para o repositório público no GitHub (commit 6c7c6b2 em main)
- [ ] Entrega na plataforma (feita pelo Carlos)

## Anotações
- Para destravar: colocar a chave real no .env (OPENAI_API_KEY=... ou LLM_PROVIDER=gemini + GOOGLE_API_KEY=...), depois `python src/ingest.py` e `python src/chat.py`.

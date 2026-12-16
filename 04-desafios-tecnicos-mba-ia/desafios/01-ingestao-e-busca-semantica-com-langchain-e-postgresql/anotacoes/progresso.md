# Progresso — Desafio 1: Ingestão e busca semântica com LangChain e PostgreSQL

Guia completo: [../README.md](../README.md)

## 2. Pré-requisitos
- [ ] Python 3.10+
- [ ] Docker e Docker Compose
- [ ] Conta na plataforma Full Cycle
- [ ] Acesso às aulas do módulo Desafios Técnicos - MBA IA
- [ ] Chave de API OpenAI ou Gemini
- [ ] Conta GitHub crbveigati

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
- [ ] Fork do template para crbveigati (pendente: fork ainda não existe)
- [ ] Clone do fork nesta pasta
- [ ] `python3 -m venv venv` e `source venv/bin/activate`
- [ ] `pip install -r requirements.txt`
- [ ] `docker compose up -d`
- [ ] `cp .env.example .env` e preencher a chave (`.env` no `.gitignore`)
- [ ] Implementar `src/ingest.py` e rodar `python src/ingest.py`
- [ ] Implementar `src/search.py`
- [ ] Implementar `src/chat.py` e rodar `python src/chat.py`

## 5. Entrega
- [ ] Estrutura obrigatória completa (docker-compose.yml, requirements.txt, .env.example, src/ingest.py, src/search.py, src/chat.py, document.pdf, README.md)
- [ ] Chunks 1000 / overlap 150
- [ ] `similarity_search_with_score` com k=10
- [ ] Prompt fixo com o fallback "Não tenho informações necessárias para responder sua pergunta."
- [ ] Chat via CLI funcionando
- [ ] Teste manual: pergunta dentro do PDF
- [ ] Teste manual: pergunta fora do PDF
- [ ] README com instruções de execução
- [ ] Nenhum segredo no repositório
- [ ] Push para o repositório público no GitHub
- [ ] Entrega na plataforma (feita pelo Carlos)

## Anotações
- 

set -x
cd "$(dirname "$0")"
[ -d venv ] || python3 -m venv venv
. venv/bin/activate
pip install -q --upgrade pip
pip install -q -r requirements.txt && echo PIP_OK
sg docker -c "docker compose up -d" 
for i in $(seq 1 30); do sg docker -c "docker exec postgres_rag pg_isready -U postgres -d rag" && break; sleep 3; done
sleep 5
sg docker -c "docker compose ps -a"
sg docker -c "docker exec postgres_rag psql -U postgres -d rag -c 'select extname, extversion from pg_extension;'"
python - <<'PY'
from pypdf import PdfReader
r=PdfReader("document.pdf"); print("PAGES",len(r.pages)); print("PDFTEXT", r.pages[0].extract_text()[:1500])
PY
python src/ingest.py; echo INGEST_EXIT=$?
echo RUN1_DONE

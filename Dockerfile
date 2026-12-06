# NOT VERIFIED: no Docker daemon was available where this was written. See README.
FROM node:22-slim AS web
WORKDIR /web
COPY frontend/package.json ./
RUN npm install --no-audit --no-fund
COPY frontend/ ./
RUN node build.mjs

FROM python:3.13-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY src ./src
COPY data ./data
COPY --from=web /web/dist ./frontend/dist
RUN useradd --create-home app && mkdir /data && chown app /data
USER app
ENV PYTHONPATH=/app/src VOICEGUARD_HOST=0.0.0.0 VOICEGUARD_DB=/data/voiceguard.db VOICEGUARD_ALLOWED_HOSTS=localhost,127.0.0.1
EXPOSE 8000
HEALTHCHECK --interval=15s --timeout=3s CMD python -c "import urllib.request as u; u.urlopen('http://127.0.0.1:8000/health')"
CMD ["python", "-m", "voiceguard.main"]

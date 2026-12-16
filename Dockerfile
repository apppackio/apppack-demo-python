FROM python:3.12-slim
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY . .
CMD ["sh", "-c", "gunicorn --access-logfile - --bind 0.0.0.0:${PORT:-8000} --forwarded-allow-ips '*' app:app"]

FROM python:3.9-slim

WORKDIR /app

RUN apt-get update && apt-get install -y \
    libpq-dev \
    gcc \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

RUN mkdir -p /app/static /app/media && \
    chown -R 1000:1000 /app && \
    chmod -R 755 /app

RUN useradd -m -u 1000 appuser
USER appuser

RUN chmod +x start.sh

EXPOSE 8000

CMD ["./start.sh"]

# Пока работает не прикасайся !
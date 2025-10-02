# Use imagem oficial leve do Python
FROM python:3.11-slim

WORKDIR /app

# Copia requirements e instala dependencias (cache-friendly)
COPY requirements.txt .

RUN pip install --no-cache-dir -r requirements.txt

# Copia resto do código
COPY . .

# Expõe porta (mesma do app)
EXPOSE 5000

# Comando de execução (bom para produção)
CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app", "--workers", "2"]

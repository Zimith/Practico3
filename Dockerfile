From python:3.12-slim

# Ver logs en tiempo real
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Instalar dependencias
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el código fuente
COPY crud/ .

# Arrancar el servidor de desarrollo
CMD ["python","manage.py","runserver","0.0.0.0:8000"] 
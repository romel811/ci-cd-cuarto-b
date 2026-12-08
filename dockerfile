# Usar una imagen base oficial y ligera de Python
FROM python:3.11-slim

# Evitar que Python genere archivos .pyc y permitir logs en tiempo real
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# Establecer el directorio de trabajo dentro del contenedor
WORKDIR /app

# Copiar e instalar dependencias primero (aprovecha la caché de Docker)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copiar el resto del código de la aplicación
COPY . .

# Exponer el puerto 5000
EXPOSE 5000

# Comando para ejecutar la aplicación (usando Flask directamente)
CMD ["python", "app.py"]

# Nota: Para producción, reemplaza la línea CMD anterior por Gunicorn:
# CMD ["gunicorn", "--bind", "0.0.0.0:5000", "app:app"]
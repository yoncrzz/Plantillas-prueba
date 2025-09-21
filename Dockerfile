# Imagen base ligera de Ubuntu
FROM ubuntu:24.04

# Actualizar e instalar dependencias
RUN apt-get update && \
    apt-get install -y nginx curl && \
    apt-get clean && rm -rf /var/lib/apt/lists/*

# Copia una página HTML básica
RUN echo '<!DOCTYPE html><html><head><title>VPS Docker</title></head><body><h1>¡Contenedor desplegado con éxito!</h1></body></html>' > /var/www/html/index.html

# Exponer el puerto (las plataformas suelen usar PORT env var)
EXPOSE 8080

# Configurar NGINX para escuchar en PORT
RUN sed -i 's/listen 80 default_server;/listen 8080 default_server;/' /etc/nginx/sites-available/default

# Comando de inicio
CMD ["nginx", "-g", "daemon off;"]

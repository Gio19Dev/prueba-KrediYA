# Prueba KrediYA - 17-Junio-2026 - Giovanni Martinez Ortega

# 1. Imagen ligera de Node.js basada en Alpine Linux
FROM node:20-alpine

# 2. Directorio de trabajo dentro del contenedor
WORKDIR /app

# 3. Copiamos el archivo de la aplicación
COPY server.js .

# 4. Puerto Google Cloud Run
EXPOSE 8080

# 5. Iniciar la aplicación
CMD ["node", "server.js"]
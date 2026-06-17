#KrediYA - Prueba técnica - Giovanni M.

# 1. Imagen base.
FROM node:20-alpine

# 2. Directorio
WORKDIR /app

# 3. Archivo de la aplicación
COPY --chown=node:node server.js .

# 4. Cambiar a usuario sin privilegios para evitar brechas de seguridad
USER node

# 5. Puerto
EXPOSE 8080

# 6. Comando de arranque
CMD ["node", "server.js"]
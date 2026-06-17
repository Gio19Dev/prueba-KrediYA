# 1. Imagen base ligera y segura
FROM node:20-alpine

# 2. Directorio de trabajo
WORKDIR /app

# 3. Copiar archivo de la aplicación con los permisos correctos para el usuario no-root
COPY --chown=node:node server.js .

# 4. Cambiar a usuario sin privilegios para evitar brechas de seguridad
USER node

# 5. Puerto expuesto documentado
EXPOSE 8080

# 6. Comando de arranque nativo
CMD ["node", "server.js"]
FROM node:18-alpine

WORKDIR /app

# Copiar dependencias e instalarlas
COPY package*.json ./
RUN npm install

# Copiar el resto del código y compilar la aplicación
COPY . .
RUN npm run build

# Exponer el puerto 80 (como configuramos en la Tarea 2)
EXPOSE 80
ENV PORT=80

# Comando para iniciar Next.js en producción
CMD ["npm", "start"]
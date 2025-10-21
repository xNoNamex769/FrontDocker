# Etapa 1: construir la app
FROM node:20-alpine AS builder
WORKDIR /app

# Copiar dependencias e instalarlas
COPY package*.json ./
RUN npm ci

# Copiar el resto del código
COPY . .

# Compilar el proyecto Vite
RUN npm run build

# Etapa 2: usar nginx para servir la app
FROM nginx:stable-alpine

# Elimina archivos html por defecto
RUN rm -rf /usr/share/nginx/html/*

# Copia los archivos construidos de Vite (dist)
COPY --from=builder /app/dist /usr/share/nginx/html

# Copia la configuración de nginx personalizada
COPY nginx.conf /etc/nginx/conf.d/default.conf

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]

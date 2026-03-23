# Dockerfile para Pinol App

FROM node:20-alpine AS build

WORKDIR /app

# Copiar package files
COPY package*.json ./

# Instalar dependencias
RUN npm ci

# Copiar source
COPY . .

# Compilar
RUN npm run build

# Stage de producción
FROM node:20-alpine

WORKDIR /app

# Instalar servidor estático
RUN npm install -g serve

# Copiar build desde stage anterior
COPY --from=build /app/dist ./dist

# Puerto
EXPOSE 3000

# Comando de inicio
CMD ["serve", "-s", "dist", "-l", "3000"]

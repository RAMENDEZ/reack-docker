# ETAPA # 1

# Imagen base para levantar el proyecto
# este proyecto trabaja con nodejs, por lo que se debe usar una imagen de nodejs
FROM node:22-alpine as build 

# Establecer el directorio de trabajo dentro del contenedor
WORKDIR /app

# Instalar pnpm globalmente
RUN corepack enable

# copiar primero solo los archivos de dependencias
COPY package.json pnpm-lock.yaml ./

# Instalar dependencias
RUN pnpm install --frozen-lockfile

# Copiar el codigo del proyecto al contenedor
COPY . .

# Ejecutar el proyecto para generar la carpeta de build
RUN pnpm build

# ETAPA # 2 Production
FROM nginx:alpine AS production

# Copiar haicia nginx el resultado de la build
COPY --from=build /app/dist /usr/share/nginx/html

# Puerto a exponer
EXPOSE 80

# Comando para iniciar el contenedor
CMD ["nginx", "-g", "daemon off;"]


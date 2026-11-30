# --- Stage 1: build the static SPA ---
FROM node:20-alpine AS build

WORKDIR /app

# Install deps first for layer caching
COPY package.json package-lock.json ./
RUN npm ci

# Build
COPY . .
RUN npm run build

# --- Stage 2: serve with unprivileged nginx (UID 101, port 8080) ---
FROM nginxinc/nginx-unprivileged:alpine

# SPA fallback + /api proxy config. Placed under /etc/nginx/templates so the
# nginx image's entrypoint runs envsubst on it at container start, injecting
# BACKEND_URL / NGINX_DNS_RESOLVER. Defaults below keep docker-compose /
# standalone `docker run` working; the Helm chart overrides them in K8s.
ENV BACKEND_URL=http://api:8000
ENV NGINX_DNS_RESOLVER=127.0.0.11
ENV OTEL_ENDPOINT=""
ENV TENANT_ID=""
COPY default.conf.template /etc/nginx/templates/default.conf.template

# Static assets from the build stage
COPY --from=build /app/dist /usr/share/nginx/html

EXPOSE 8080

CMD ["nginx", "-g", "daemon off;"]

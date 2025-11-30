# 1. Build stage
FROM node:20-alpine AS builder

WORKDIR /app

# Copy package files (for better caching)
COPY package.json package-lock.json* ./

# Install dependencies
RUN npm install --silent

# Copy all project files
COPY . .

# Build production assets
RUN npm run build

# 2. Nginx stage to serve static files
FROM nginx:stable-alpine AS runner

# Replace default Nginx config with your own
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Copy built files to Nginx web directory
COPY --from=builder /app/dist /usr/share/nginx/html

# Nginx exposes port 80 internally
EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]


# # Lightweight multi-stage Dockerfile for Vite + React app
# # Builder: build static files using Node
# FROM node:20-alpine AS builder
# WORKDIR /app

# # Copy package manifests first to leverage Docker layer caching
# COPY package.json package-lock.json* bun.lockb* ./

# # Copy everything and install/build
# COPY . .
# RUN npm ci --silent
# RUN npm run build

# # Runner: serve built files with nginx (small runtime)
# FROM nginx:stable-alpine AS runner

# # Replace default nginx config with SPA fallback
# COPY nginx.conf /etc/nginx/conf.d/default.conf

# # Copy built files
# COPY --from=builder /app/dist /usr/share/nginx/html

# EXPOSE 3001
# CMD ["nginx", "-g", "daemon off;"]

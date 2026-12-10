# Recipe for the Site image. Two stages: the first builds the site,
# the second keeps only the built files and a small web server.

# Stage 1: build the site with Node
FROM node:22-alpine AS build
WORKDIR /app

# Install packages first, so Docker can reuse this step when only code changes
COPY package.json package-lock.json ./
RUN npm ci

# Copy only what the build needs (never the private notes in the repo root)
COPY index.html vite.config.ts tsconfig.json tsconfig.app.json tsconfig.node.json ./
COPY public ./public
COPY src ./src
RUN npm run build

# Make every built file readable by anyone, so the image is the same no matter
# which computer built it (files copied from a Mac can be owner-only)
RUN find dist -type d -exec chmod 755 {} + && find dist -type f -exec chmod 644 {} +

# Stage 2: serve the built files with nginx, running as a normal user (not root)
FROM nginxinc/nginx-unprivileged:1.27-alpine
COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html

# The site answers on port 8080 inside the container
EXPOSE 8080

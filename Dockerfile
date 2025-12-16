# Stage 1: Dev
FROM node:18-alpine AS dev
WORKDIR /src

# Install browser-sync globally
RUN npm install -g browser-sync

# Expose port for browser-sync
EXPOSE 3000

# Dev command: serve with live reload
CMD ["browser-sync", "start", "--server", "src", "--files", "src/**/*", "--host", "0.0.0.0", "--port", "3000", "--no-ui", "--no-open"]

# Stage 2: Prod
FROM nginx:alpine AS prod

# Remove default nginx content
RUN rm -rf /usr/share/nginx/html/*

# Copy static site into nginx
COPY src/ /usr/share/nginx/html/

EXPOSE 80

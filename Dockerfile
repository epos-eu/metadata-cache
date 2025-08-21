# Deploy website via nginx
FROM nginx:stable

# Build ARG for passing http token
ARG HTTP_TOKEN

ENV URL_HOSTNAME metadata-cache

RUN apt-get update && apt-get install -y curl git

# Copy nginx config from build container
COPY nginx-docker-sites-enabled-default /etc/nginx/conf.d/default.conf

COPY metadatas /opt/metadata-cache/

EXPOSE 80
# Lightweight nginx image serving the static site
FROM nginx:alpine

# Copy nginx config (uses /etc/nginx/conf.d/default.conf)
COPY docker/nginx.docker.conf /etc/nginx/conf.d/default.conf

# Copy site files
COPY . /usr/share/nginx/html

# Drop dev/repo files from the image
RUN rm -rf /usr/share/nginx/html/Dockerfile \
           /usr/share/nginx/html/docker \
           /usr/share/nginx/html/nginx.conf \
           /usr/share/nginx/html/.git \
           /usr/share/nginx/html/.gitignore \
           /usr/share/nginx/html/README.md \
           /usr/share/nginx/html/deploy.sh

EXPOSE 80

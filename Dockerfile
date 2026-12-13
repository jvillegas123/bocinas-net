FROM nginx:1.27-alpine

# Configuracion nginx del sitio
COPY nginx.conf /etc/nginx/conf.d/default.conf

# Archivos del proyecto; despues se retiran los que no son publicos
COPY . /usr/share/nginx/html/
RUN rm -f \
      /usr/share/nginx/html/Dockerfile \
      /usr/share/nginx/html/docker-compose.yml \
      /usr/share/nginx/html/nginx.conf \
      /usr/share/nginx/html/README.md \
      /usr/share/nginx/html/.dockerignore

EXPOSE 80

HEALTHCHECK --interval=30s --timeout=3s --start-period=5s --retries=3 \
  CMD wget -qO- http://127.0.0.1/ >/dev/null 2>&1 || exit 1

CMD ["nginx", "-g", "daemon off;"]

FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/*
# www.zapynai.com -> https://zapynai.com (301, conserva ruta y parámetros)
RUN printf '%s\n' \
    'server {' \
    '    listen 80;' \
    '    server_name www.zapynai.com;' \
    '    return 301 https://zapynai.com$request_uri;' \
    '}' > /etc/nginx/conf.d/www-redirect.conf
COPY . /usr/share/nginx/html/
EXPOSE 80

FROM nginx:alpine

COPY index.html /usr/share/nginx/html/index.html

RUN sed -i 's/listen\s*80;/listen 8000;/g' /etc/nginx/conf.d/default.conf \
 && sed -i 's/listen\s*\[::\]:80;/listen [::]:8000;/g' /etc/nginx/conf.d/default.conf

EXPOSE 8000

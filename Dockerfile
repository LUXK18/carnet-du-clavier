FROM nginx:stable-alpine
COPY index.html /usr/share/nginx/html/index.html
RUN printf '%s\n' 'server {' '  listen 80;' '  server_name _;' '  root /usr/share/nginx/html;' '  index index.html;' '  gzip on;' '  gzip_vary on;' '  gzip_min_length 1024;' '  gzip_comp_level 4;' '  location / { try_files $uri $uri/ =404; }' '}' > /etc/nginx/conf.d/default.conf
EXPOSE 80

FROM nginx:alpine
# Copy our custom Nginx config
COPY nginx.conf /etc/nginx/conf.d/default.conf
# Copy the static website HTML files to Nginx's serving directory
COPY . /usr/share/nginx/html
EXPOSE 80

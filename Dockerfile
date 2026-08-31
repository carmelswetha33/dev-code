FROM nginx:alpine
COPY pf/ /usr/share/nginx/html/
EXPOSE 80

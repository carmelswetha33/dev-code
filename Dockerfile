FROM nginx:alpine
RUN rm -rf /usr/share/nginx/html/*
COPY pf/ /usr/share/nginx/html/
EXPOSE 80

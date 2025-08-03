FROM debian:bullseye

RUN apt update -y && apt upgrade -y && \
    apt install -y nginx

COPY conf/index.html /var/www/html/index.html

EXPOSE 80

CMD ["nginx", "-g", "daemon off;"]

FROM debian:bookworm

RUN apt-get update && \
    apt-get install -y --no-install-recommends nginx openssl && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /etc/nginx/ssl && \
    openssl req \
            -x509 \
            -nodes \
            -out /etc/nginx/ssl/inception.crt \
            -keyout /etc/nginx/ssl/inception.key \
            -subj "/C=FR/ST=IDF/L=Paris/O=42/OU=42/CN=pbailly.42.fr/UID=pbailly" && \
    mkdir -p /var/run/nginx && \
    chmod 755 /var/www/html && chown -R www-data:www-data /var/www/html
    
COPY conf/nginx.conf /etc/nginx/nginx.conf

EXPOSE 443

CMD ["nginx", "-g", "daemon off;"]
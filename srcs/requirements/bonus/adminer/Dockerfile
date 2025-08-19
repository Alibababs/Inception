FROM debian:bullseye

RUN apt-get update && apt-get install -y --no-install-recommends \
    apache2 \
    php \
    php-mysql \
    wget \
    unzip \
    ca-certificates && \
    rm -rf /var/lib/apt/lists/* && \
    mkdir -p /var/www/html && \
    wget "https://github.com/vrana/adminer/releases/download/v4.8.1/adminer-4.8.1.php" -O /var/www/html/adminer.php && \
    rm -f /var/www/html/index.html && \
    ln -s /var/www/html/adminer.php /var/www/html/index.php && \
    echo "ServerName localhost" >> /etc/apache2/apache2.conf && \
    sed -i 's/80/8080/' /etc/apache2/ports.conf /etc/apache2/sites-available/000-default.conf

EXPOSE 8080

CMD ["apachectl", "-D", "FOREGROUND"]
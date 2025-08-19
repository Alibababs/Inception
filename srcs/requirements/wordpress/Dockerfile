FROM debian:bullseye

RUN apt-get update && apt-get install -y \
    wget \
    php-fpm \
    php-mysql \
    mariadb-client \
    less \
    php-redis \
    redis-tools && \
    rm -rf /var/lib/apt/lists/* && \
    wget https://fr.wordpress.org/wordpress-6.8.2-fr_FR.tar.gz -P /var/www && \
    cd /var/www && tar -xzf wordpress-6.8.2-fr_FR.tar.gz && rm wordpress-6.8.2-fr_FR.tar.gz && \
    wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar && \
    chmod +x wp-cli.phar && \
    mv wp-cli.phar /usr/local/bin/wp
    
COPY conf/www.conf /etc/php/7.4/fpm/pool.d/www.conf
COPY tools/autoscript.sh /autoscript.sh

EXPOSE 9000

ENTRYPOINT ["sh", "/autoscript.sh" ]

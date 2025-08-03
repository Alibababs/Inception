FROM debian:bullseye

RUN apt update -y && apt upgrade -y && \
    apt install -y wget php-fpm php-mysql mariadb-client less php-redis redis-tools
    
COPY conf/www.conf /etc/php/7.4/fpm/pool.d/www.conf
    
RUN wget https://fr.wordpress.org/wordpress-6.8.2-fr_FR.tar.gz -P /var/www
RUN cd /var/www && tar -xzf wordpress-6.8.2-fr_FR.tar.gz && rm wordpress-6.8.2-fr_FR.tar.gz
RUN chown -R root:root /var/www/wordpress
RUN chown -R www-data:www-data /var/www/wordpress
#BIEN VERIFIER QUE LES PERMISSIONS SONT BONNES

RUN wget https://raw.githubusercontent.com/wp-cli/builds/gh-pages/phar/wp-cli.phar
RUN chmod +x wp-cli.phar
RUN mv wp-cli.phar /usr/local/bin/wp

COPY tools/autoscript.sh /tmp/autoscript.sh
RUN chmod +x /tmp/autoscript.sh
ENTRYPOINT [ "/tmp/autoscript.sh" ]


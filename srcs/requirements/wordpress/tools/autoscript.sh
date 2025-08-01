#!/bin/sh
sleep 3
if [ ! -f /var/www/wordpress/wp-config.php ]; then
	wp config create --allow-root \
			--dbname=$SQL_DATABASE \
			--dbuser=$SQL_USER \
			--dbpass=$SQL_PASSWORD \
			--dbhost=mariadb:3306 --path='/var/www/wordpress'
	# wp --allow-root core install --url=pbailly.42.fr --title=inception --admin_user=$WP_ADMIN --admin_email=pbailly@student.42.fr --path='/var/www/wordpress'
	# wp --allow-root user update $WP_ADMIN --user_pass=$WP_APASS --path='/var/www/wordpress'
	# wp --allow-root user create $WP_USER pbailly --user_pass=$WP_UPASS --path='/var/www/wordpress'
fi
[ -d /run/php ] || mkdir /run/php
exec /usr/sbin/php-fpm7.4 -F
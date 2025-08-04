#!/bin/sh

echo "⏳ Waiting for MariaDB..."
while ! mariadb -h mariadb -u"$SQL_USER" -p"$SQL_PASSWORD" -e "SELECT 1;" "$SQL_DATABASE" >/dev/null 2>&1; do
	sleep 1
done
echo "⌛ MariaDB is ready, proceeding with WordPress setup..."

chown -R www-data:www-data /var/www/wordpress

if [ ! -f /var/www/wordpress/wp-config.php ]; then
	wp config create --allow-root \
			--dbname=$SQL_DATABASE \
			--dbuser=$SQL_USER \
			--dbpass=$SQL_PASSWORD \
			--dbhost=mariadb:3306 \
			--path='/var/www/wordpress'
	
	wp --allow-root core install \
		--url=pbailly.42.fr \
		--title=inception \
		--admin_user=$WP_ADMIN \
		--admin_email=pbailly@student.42.fr \
		--path='/var/www/wordpress'

	wp --allow-root user update $WP_ADMIN \
		--user_pass=$WP_APASS \
		--path='/var/www/wordpress'

	wp --allow-root user create $WP_USER travailbidule@gmail.com \
		--user_pass=$WP_UPASS \
		--path='/var/www/wordpress'
	
	# Redis configuration
	# wp config set WP_REDIS_PASSWORD "$REDIS_PASSWORD" --allow-root --path='/var/www/wordpress'
	wp config set WP_REDIS_HOST redis --allow-root --path='/var/www/wordpress'
	wp config set WP_REDIS_PORT 6379 --raw --allow-root --path='/var/www/wordpress'
	wp config set WP_REDIS_CLIENT phpredis --allow-root --path='/var/www/wordpress'
	wp plugin install redis-cache --activate --allow-root --path='/var/www/wordpress'
	wp plugin update --all --allow-root --path='/var/www/wordpress'
	wp redis enable --allow-root --path='/var/www/wordpress'
fi

echo "✅ WordPress setup completed successfully."
[ -d /run/php ] || mkdir /run/php
exec /usr/sbin/php-fpm7.4 -F

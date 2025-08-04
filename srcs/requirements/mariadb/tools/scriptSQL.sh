#!/bin/sh

# Démarrer MariaDB temporairement en arrière-plan
mysqld_safe &

# Attendre que MySQL soit prêt à accepter les connexions
until mysqladmin ping --silent; do
    echo "⏳ Waiting for MariaDB to start..."
    sleep 1
done

# Exécuter les commandes de configuration
mysql -u root << EOF
CREATE DATABASE IF NOT EXISTS \`${SQL_DATABASE}\`;
CREATE USER IF NOT EXISTS \`${SQL_USER}\`@'%' IDENTIFIED BY '${SQL_PASSWORD}';
GRANT ALL PRIVILEGES ON \`${SQL_DATABASE}\`.* TO \`${SQL_USER}\`@'%';
ALTER USER 'root'@'localhost' IDENTIFIED BY '${SQL_ROOT_PASSWORD}';
FLUSH PRIVILEGES;
EOF

# Arrêter proprement MariaDB pour laisser la main au CMD final
mysqladmin -u root -p"${SQL_ROOT_PASSWORD}" shutdown

# Lancer MariaDB au premier plan (process principal)
exec mysqld_safe

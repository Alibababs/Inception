# Inception

A small web infrastructure made of 8 containers. Each service runs in its own container, built from a Dockerfile based on `debian:bookworm`, and Docker Compose ties them together.

## Architecture

```mermaid
flowchart LR
    user((Browser))
    user -->|HTTPS 443| nginx[NGINX]
    nginx -->|FastCGI 9000| wp[WordPress + PHP-FPM]
    wp -->|3306| db[(MariaDB)]
    wp -->|6379| redis[(Redis)]
    user -->|8080| adminer[Adminer]
    adminer --> db
    user -->|8081| cadvisor[cAdvisor]
    user -->|80| site[Static site]
    user -->|21| ftp[vsftpd]
    ftp --- files[/WordPress files/]
    wp --- files
```

| Service | Role | Published port |
| --- | --- | --- |
| `nginx` | HTTPS access to WordPress, TLS 1.2 and 1.3 only | 443 |
| `wordpress` | WordPress running on PHP-FPM | internal |
| `mariadb` | WordPress database | internal |
| `redis` | Object cache for WordPress | 6379 |
| `adminer` | Web interface for the database | 8080 |
| `cadvisor` | CPU, memory and network usage of the containers | 8081 |
| `ftp` | FTP access to the WordPress files | 21, 21100-21110 |
| `site` | Static page served by a second NGINX | 80 |

## How it works

- **Network:** all containers share one bridge network and reach each other by service name.
- **Persistence:** two volumes keep the database and the WordPress files on the host, in `/home/$USER/data`.
- **Startup order:** the WordPress container waits until MariaDB answers a query, then installs and configures the site with WP-CLI. Later starts skip the installation.
- **Recovery:** every container uses `restart: always`.
- **TLS:** the NGINX image generates a self-signed certificate at build time.
- **Secrets:** passwords live in a `.env` file that is not in the repository.

## Getting started

You need Linux, Docker with the Compose plugin, `make` and `sudo`.

1. Create the data folders:

   ```bash
   mkdir -p /home/$USER/data/mariadb /home/$USER/data/wordpress
   ```

2. Create `/home/$USER/data/.env`. The Makefile copies it into `srcs/`.

   ```env
   SQL_DATABASE=wordpress
   SQL_USER=wp_user
   SQL_PASSWORD=change_me
   SQL_ROOT_PASSWORD=change_me

   WP_ADMIN=site_owner
   WP_APASS=change_me
   WP_USER=author
   WP_UPASS=change_me

   FTP_USR=ftp_user
   FTP_PWD=change_me
   ```

3. Point the domain to your machine:

   ```bash
   echo "127.0.0.1 pbailly.42.fr" | sudo tee -a /etc/hosts
   ```

4. Build and start everything:

   ```bash
   make
   ```

Open <https://pbailly.42.fr>. The browser shows a warning because the certificate is self-signed.

## Commands

| Command | Effect |
| --- | --- |
| `make` or `make up` | Start the containers, building the images if they are missing |
| `make down` | Stop and remove the containers |
| `make re` | Stop, rebuild and start |
| `make restart` | Stop and start without rebuilding |
| `make logs` | Show the logs |
| `make clean` | Delete the site data and unused Docker data (run `make down` first) |

> **Warning:** `make clean` runs `docker system prune -af --volumes`. It removes unused images, containers and volumes for the whole machine, not only for this project.

## Limits

This setup is meant for a local virtual machine, not for a public server:

- Redis is published without a password.
- The FTP server accepts anonymous connections.
- cAdvisor runs in privileged mode, and its page has no login.

## Project structure

```text
.
├── Makefile
└── srcs
    ├── docker-compose.yml
    └── requirements
        ├── mariadb
        ├── nginx
        ├── wordpress
        └── bonus
            ├── adminer
            ├── cadvisor
            ├── ftp
            ├── redis
            └── site
```

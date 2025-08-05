DOCKER_COMPOSE = srcs/docker-compose.yml

up:
	sudo cp /home/pbailly/data/env ./srcs/.env
	docker compose -f $(DOCKER_COMPOSE) up

down:
	docker compose -f $(DOCKER_COMPOSE) down

re:
	docker compose -f $(DOCKER_COMPOSE) down
	docker compose -f $(DOCKER_COMPOSE) up --build

clean:

	docker system prune -af
	docker volume rm srcs_wordpress
	docker volume rm srcs_mariadb
	rm ./srcs/.env
	sudo rm -rf /home/pbailly/data/mariadb/*
	sudo rm -rf /home/pbailly/data/wordpress/*

restart: down up

.PHONY: up down re clean restart
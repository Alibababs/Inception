up:
	docker compose -f srcs/docker-compose.yml up

down:
	docker compose -f srcs/docker-compose.yml down

re:
	docker compose -f srcs/docker-compose.yml down
	docker compose -f srcs/docker-compose.yml up --build

restart: down up

clean:
	docker system prune -af --volumes
	sudo rm -rf /home/pbailly/data/mariadb/*
	sudo rm -rf /home/pbailly/data/wordpress/*

logs: 
	docker compose -f srcs/docker-compose.yml logs

.PHONY: up down re clean restart logs
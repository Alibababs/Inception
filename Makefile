up:
	sudo cp /home/${USER}/data/.env ./srcs/.env
	docker compose -f srcs/docker-compose.yml up

down:
	docker compose -f srcs/docker-compose.yml down

re:
	docker compose -f srcs/docker-compose.yml down
	docker compose -f srcs/docker-compose.yml up --build

restart: down up

clean:
	docker system prune -af --volumes
	rm -f ./srcs/.env
	sudo rm -rf /home/${USER}/data/mariadb/*
	sudo rm -rf /home/${USER}/data/wordpress/*

logs: 
	docker compose -f srcs/docker-compose.yml logs

.PHONY: up down re clean restart logs
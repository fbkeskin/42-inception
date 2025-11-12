COMPOSE_FILE := ./srcs/docker-compose.yml

DC := docker-compose -f $(COMPOSE_FILE)

DATA_DIR := $(HOME)/data
MARIADB_DIR := $(DATA_DIR)/mariadb
WORDPRESS_DIR := $(DATA_DIR)/wordpress

all:
	@echo "Creating data directories..."
	mkdir -p $(MARIADB_DIR)
	mkdir -p $(WORDPRESS_DIR)
	
	@echo "Building and starting all services..."
	$(DC) up -d --build

down:
	@echo "Stopping all services..."
	$(DC) down


clean:
	@echo "Stopping services and removing volumes (ALL DATA)..."
	$(DC) down -v


fclean:
	@echo "Stopping services, removing volumes, and images..."
	$(MAKE) clean
	
	@echo "Removing project images..."
	$(DC) down --rmi all
	
	@echo "Removing data from host bind mounts (FULL CLEAN)..."
	#rm -rf $(MARIADB_DIR)
	#rm -rf $(WORDPRESS_DIR)

re:
	@echo "Rebuilding project from scratch..."
	$(MAKE) fclean
	$(MAKE) all

.PHONY: all down clean fclean re


ENV ?= dev
DC  = ENV=$(ENV) docker compose -f docker-compose.yml

.PHONY: up down build rebuild logs ps

up:
	$(DC) up -d

down:
	$(DC) down

build:
	$(DC) up -d --build

rebuild:
	$(DC) up -d --force-recreate --build

logs:
	$(DC) logs -f

ps:
	$(DC) ps

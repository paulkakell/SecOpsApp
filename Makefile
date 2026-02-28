.PHONY: up-python up-node down build-python build-node logs ps test-python test-node lint-python lint-node

up-python:
	docker compose --profile python up --build

up-node:
	docker compose --profile node up --build

down:
	docker compose down -v

ps:
	docker compose ps

logs:
	docker compose logs -f

build-python:
	docker compose --profile python build

build-node:
	docker compose --profile node build

test-python:
	docker compose --profile python run --rm app-python pytest -q

lint-python:
	docker compose --profile python run --rm app-python ruff check .

mypy:
	docker compose --profile python run --rm app-python mypy .

test-node:
	docker compose --profile node run --rm app-node npm test

lint-node:
	docker compose --profile node run --rm app-node npm run lint

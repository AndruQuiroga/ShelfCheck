# Makefile Starter

```makefile
.PHONY: up down logs test lint migrate backend

up:
	docker compose up --build

down:
	docker compose down

logs:
	docker compose logs -f

backend:
	cd backend && poetry run uvicorn app.main:app --reload

test:
	cd backend && poetry run pytest

lint:
	cd backend && poetry run ruff check .

format:
	cd backend && poetry run ruff format .

migrate:
	cd backend && poetry run alembic upgrade head
```

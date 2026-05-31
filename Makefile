.PHONY: help setup up down logs check format lint test docs-lint secret-scan \
        backend backend-format backend-lint backend-test backend-migrate \
        android-format android-lint android-test

help:
	@echo "ShelfCheck make targets:"
	@echo "  setup           Install backend and Android toolchains"
	@echo "  up / down       Start / stop the dev stack (docker compose)"
	@echo "  logs            Follow dev stack logs"
	@echo "  check           Run all quality gates (format, lint, test, docs-lint, secret-scan)"
	@echo "  format          Format backend and Android code"
	@echo "  lint            Lint and type-check backend and Android code"
	@echo "  test            Run backend and Android tests"
	@echo "  docs-lint       Lint Markdown docs"
	@echo "  secret-scan     Scan the repo for secrets"

# --- Aggregate gates ---------------------------------------------------------

check: format lint test docs-lint secret-scan

format: backend-format android-format

lint: backend-lint android-lint

test: backend-test android-test

# --- Dev stack ---------------------------------------------------------------

setup:
	@if [ -d backend ]; then cd backend && poetry install; else echo "skip: backend/ not scaffolded"; fi
	@if [ -d android ]; then cd android && ./gradlew --version; else echo "skip: android/ not scaffolded"; fi

up:
	docker compose -f docker-compose.dev.yml up --build

down:
	docker compose -f docker-compose.dev.yml down

logs:
	docker compose -f docker-compose.dev.yml logs -f

# --- Backend -----------------------------------------------------------------

backend:
	cd backend && poetry run uvicorn app.main:app --reload

backend-format:
	@if [ -d backend ]; then cd backend && poetry run ruff format .; else echo "skip: backend/ not scaffolded"; fi

backend-lint:
	@if [ -d backend ]; then cd backend && poetry run ruff check . && poetry run mypy app tests; else echo "skip: backend/ not scaffolded"; fi

backend-test:
	@if [ -d backend ]; then cd backend && poetry run pytest; else echo "skip: backend/ not scaffolded"; fi

backend-migrate:
	cd backend && poetry run alembic upgrade head

# --- Android -----------------------------------------------------------------

android-format:
	@if [ -d android ]; then cd android && ./gradlew ktlintFormat; else echo "skip: android/ not scaffolded"; fi

android-lint:
	@if [ -d android ]; then cd android && ./gradlew lint detekt; else echo "skip: android/ not scaffolded"; fi

android-test:
	@if [ -d android ]; then cd android && ./gradlew test; else echo "skip: android/ not scaffolded"; fi

# --- Docs & security ---------------------------------------------------------

docs-lint:
	markdownlint "**/*.md" --ignore node_modules

secret-scan:
	gitleaks detect --source . --redact --no-banner

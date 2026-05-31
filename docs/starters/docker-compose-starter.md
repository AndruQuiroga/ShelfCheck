# Docker Compose Starter

```yaml
services:
  api:
    build: ./backend
    env_file: .env
    command: uvicorn app.main:app --host 0.0.0.0 --port 8000
    ports:
      - "8000:8000"
    depends_on:
      - db
      - redis
    volumes:
      - shelf_data:/data

  worker:
    build: ./backend
    env_file: .env
    command: python -m app.workers.jobs
    depends_on:
      - db
      - redis
    volumes:
      - shelf_data:/data

  db:
    image: postgres:16
    environment:
      POSTGRES_DB: shelf
      POSTGRES_USER: shelf
      POSTGRES_PASSWORD: shelf
    ports:
      - "5432:5432"
    volumes:
      - postgres_data:/var/lib/postgresql/data

  redis:
    image: redis:7
    ports:
      - "6379:6379"

volumes:
  postgres_data:
  shelf_data:
```

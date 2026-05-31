# ShelfCheck — Deployment

## Target Environment

- Linux server running in Proxmox.
- Docker Compose inside an LXC or VM.
- Private household use.
- Optional VPN access via Tailscale/WireGuard.
- Optional public domain with TLS.

## Services

```yaml
services:
  api:
    build: ./backend
    env_file: .env
    depends_on:
      - db
      - redis

  worker:
    build: ./backend
    command: python -m app.workers.jobs
    env_file: .env
    depends_on:
      - db
      - redis

  db:
    image: postgres:16
    volumes:
      - postgres_data:/var/lib/postgresql/data

  redis:
    image: redis:7

  caddy:
    image: caddy:2
    ports:
      - "80:80"
      - "443:443"
    volumes:
      - ./Caddyfile:/etc/caddy/Caddyfile
      - caddy_data:/data
      - caddy_config:/config

volumes:
  postgres_data:
  caddy_data:
  caddy_config:
```

## Environment Variables

```env
APP_ENV=production
APP_NAME=ShelfCheck
API_BASE_URL=https://shelf.example.com
DATABASE_URL=postgresql+psycopg://shelf:shelf@db:5432/shelf
REDIS_URL=redis://redis:6379/0
SECRET_KEY=change-me
ACCESS_TOKEN_EXPIRE_MINUTES=10080
CORS_ORIGINS=https://shelf.example.com
GOOGLE_BOOKS_API_KEY=
OPEN_LIBRARY_ENABLED=true
COVER_CACHE_DIR=/data/covers
IMPORT_UPLOAD_DIR=/data/imports
```

## Backup Strategy

Back up:

- Postgres database.
- Cover cache.
- Import files if retained.
- Generated QR labels if stored.
- `.env` separately and securely.

Minimum backup:

- Nightly `pg_dump`.
- Keep 7 daily, 4 weekly, 6 monthly.
- Periodic restore test.

## Remote Access

Recommended first:

- Tailscale or WireGuard VPN.
- Keep service private.

Optional later:

- Public HTTPS with Caddy.
- Strong authentication.
- Rate limiting.
- Fail2ban or reverse proxy protections.

# ShelfCheck — CI/CD

## Backend CI

Run on pull request:

- Ruff format/lint.
- Pyright or mypy.
- Pytest.
- Alembic migration check.
- Docker build.

## Android CI

Run on pull request:

- Gradle build.
- Unit tests.
- Detekt or ktlint.
- Compose compiler checks.
- Debug APK artifact.

## Docker Release

On tag:

- Build backend image.
- Push image to GitHub Container Registry.
- Generate release notes.

## Versioning

Suggested:

- Backend: semantic version.
- Android: version code increments per release.
- API: `/api/v1` until breaking changes.

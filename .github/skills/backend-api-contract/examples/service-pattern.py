"""Reference pattern: service holding business logic over repositories.

Services own logic (matching, ownership-state transitions, provider orchestration). Data
access lives in repositories. Providers are called via interfaces in app/integrations/.
"""

from app.integrations.metadata import MetadataProvider
from app.repositories.copies import CopyRepository
from app.schemas.copy import CopyCreate
from app.services.isbn import normalize_isbn


class CopyService:
    def __init__(self, repo: CopyRepository, metadata: MetadataProvider) -> None:
        self._repo = repo
        self._metadata = metadata

    async def create_copy(self, payload: CopyCreate):
        # Normalize identifiers through the shared utility, never ad hoc.
        isbn = normalize_isbn(payload.isbn) if payload.isbn else None

        # Resolve edition metadata via the provider interface (not a raw HTTP call).
        edition = await self._metadata.resolve_edition(isbn=isbn, title=payload.title)

        # Archive-not-delete and Work/Edition/Copy invariants are enforced in the repository.
        return await self._repo.add_copy(
            edition_id=edition.id,
            location_id=payload.location_id,
            ownership_state=payload.ownership_state,
        )


def get_copy_service() -> CopyService:  # wired via FastAPI Depends in real code
    ...

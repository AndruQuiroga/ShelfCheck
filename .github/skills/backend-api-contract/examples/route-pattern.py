"""Reference pattern: thin FastAPI route delegating to a service.

Route handlers validate input, call a service, and shape the response. They never contain
business logic or call third-party providers directly.
"""

from fastapi import APIRouter, Depends, status

from app.schemas.copy import CopyCreate, CopyRead
from app.services.copies import CopyService, get_copy_service

router = APIRouter(prefix="/copies", tags=["copies"])


@router.post("", response_model=CopyRead, status_code=status.HTTP_201_CREATED)
async def create_copy(
    payload: CopyCreate,
    service: CopyService = Depends(get_copy_service),
) -> CopyRead:
    """Register a physical or digital copy the household owns."""
    copy = await service.create_copy(payload)
    return CopyRead.model_validate(copy)

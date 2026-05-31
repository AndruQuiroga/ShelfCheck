---
name: backend-api-contract
description: "Use when adding or changing a ShelfCheck backend API endpoint. Updates route, Pydantic schemas, service, OpenAPI, and tests together so the contract stays consistent."
argument-hint: "Endpoint or resource (e.g., 'POST /copies')"
---

# Backend API Contract

Keep the ShelfCheck backend API contract internally consistent: route, schemas, service,
OpenAPI, and tests change together. Follow the
[backend instructions](../../instructions/backend.instructions.md) and
[api docs](../../../docs/architecture/api.md).

## When to Use

- Adding a new endpoint.
- Changing an existing endpoint's request/response shape.
- Renaming or restructuring a resource.

## Procedure

1. **Define the contract first.** Add/modify Pydantic v2 request and response models in
   `app/schemas/`. See [route pattern](./examples/route-pattern.py) and
   [service pattern](./examples/service-pattern.py).
2. **Implement the service** in `app/services/` (logic) and `app/repositories/` (data access).
   Route handlers stay thin and never call providers directly.
3. **Wire the route** in `app/api/v1/` and register it on the router.
4. **Migrations.** If the schema changed, add a reversible Alembic migration.
5. **Tests.** Add service-layer and endpoint tests covering happy path, validation errors,
   and edge cases.
6. **Verify OpenAPI.** Run [verify-openapi.sh](./scripts/verify-openapi.sh) to confirm the
   generated spec matches the implemented routes.
7. **Gate.** Run `make backend-format backend-lint backend-test`.

## Output

Summary of the new/changed contract, the migration (if any), and the tests added.

# ShelfCheck — Security & Privacy

## Data Sensitivity

The data is personal household data:

- Reading interests.
- Owned books.
- Wishlist.
- External app links.
- Possibly reading/listening history.

Treat as private.

## Authentication

For v1:

- Household accounts.
- Password login or magic link.
- Long-lived mobile session tokens.
- Token revocation.

Optional later:

- Passkeys.
- OIDC.
- Tailscale identity headers.

## Authorization

Simple household model:

- `admin`: manage users, settings, delete data.
- `member`: manage books, imports, locations.
- `readonly`: view only.

## Secrets

Never store:

- Goodreads password.
- Libby password.
- Library card PIN.
- Unencrypted external credentials.

If future live integrations require tokens:

- Store encrypted at rest.
- Allow disconnect/delete.
- Record scopes.

## External Requests

- Rate-limit metadata fetches.
- Cache provider responses.
- Respect provider terms.
- Avoid private scraping.
- Avoid credential-based scraping.

## Android Permissions

Required:

- Camera.
- Internet.

Optional:

- Notifications.
- Nearby network permissions only if needed.
- Overlay permission should not be requested in v1.
- Accessibility permission should not be requested in v1.

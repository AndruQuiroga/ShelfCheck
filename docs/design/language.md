# ShelfCheck — Design Language

## Tone

- Warm.
- Personal.
- Bookish.
- Calm.
- Smart but not smug.

## Visual Direction

Possible themes:

- Soft parchment/off-white background.
- Deep green, burgundy, navy, or warm brown accents.
- Rounded cards.
- Cover-forward visual hierarchy.
- Elegant serif for titles if readable.
- Clean sans-serif for UI.

## UX Rules

- Never show raw database language to the user.
- "Copy" is okay in admin/developer contexts, but "Your book" may be better in user-facing UI.
- "Removed" is better than "deleted" for normal workflows.
- "Previously owned" is more useful than "archived."
- Explain match confidence in plain language: "Matched by ISBN," "Matched by title and author," etc.

---

## Smart Lists

Smart lists are one of the best ways to make the app feel useful after inventory is imported.

### v1 Smart Lists

- Recently added.
- Recently removed.
- Missing location.
- Duplicate copies.
- Wishlist books we own.
- Goodreads Want-to-Read books we own.
- Libby borrowed books we own physically.

### v2 Smart Lists

- Series with missing volumes.
- Authors we own the most.
- Books owned in multiple formats.
- Books with no cover.
- Books with uncertain metadata.
- Books that may be duplicate editions.
- Books imported from Goodreads but not physically owned.
- Books physically owned but absent from Goodreads read/want shelves.

---

## Open Questions

Decisions to make before implementation:

1. Final app name: ShelfCheck confirmed — update any remaining references if needed.
2. Should this be private VPN-only or available through public HTTPS?
3. Do you want a web dashboard in v1 or only Android + backend?
4. How much manual metadata editing should be exposed?
5. Should both users have separate Goodreads/Libby imports?
6. Should locations be shared household-wide only, or user-specific too?
7. Should digital/audiobook collections count as "owned" equally to physical copies?
8. How much removed-book history should be retained by default?
9. Should covers be cached locally or hotlinked from providers?
10. Should the app support multiple households later?

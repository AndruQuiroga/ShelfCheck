# ShelfCheck — Ownership States

The app should avoid simplistic yes/no matching.

## Lookup Result Statuses

```text
owned_exact
owned_different_edition
owned_work_only
owned_digital
owned_audio
maybe_owned
previously_owned
wishlist
not_owned
unknown
```

## Display Labels

| Status | User-facing label | Meaning |
|---|---|---|
| `owned_exact` | ✅ Owned exact copy | Same ISBN or exact edition match |
| `owned_different_edition` | 🟢 Same book owned | Same work/title-author, different edition |
| `owned_work_only` | 🟢 Work owned | Work-level match without edition certainty |
| `owned_digital` | 🟣 Owned as ebook | Digital copy via Calibre/other |
| `owned_audio` | 🎧 Owned as audiobook | Audiobook via Audiobookshelf/other |
| `maybe_owned` | ⚠️ Maybe owned | Fuzzy or ambiguous match |
| `previously_owned` | ⚫ Previously owned | Removed/archived copy exists |
| `wishlist` | 🟡 On wishlist | Not owned but wanted |
| `not_owned` | ❌ Not owned | No meaningful match |
| `unknown` | ❔ Unknown | Could not resolve metadata |

# ShelfCheck — Agent Implementation Notes

When implementing this repo, follow these rules:

## Core Rules

- Do **not** add loaning/check-out features.
- Do **not** build borrower tables.
- Do **not** ask for Goodreads or Libby passwords.
- Treat Goodreads and Libby as import/share/deep-link integrations.
- Prioritize share-to-check and barcode scan loops.
- Keep Android offline-first.
- Preserve removed book history by default.
- Separate Work, Edition, and Copy.
- Store provider links separately from canonical book metadata.
- Prefer clear result cards over complex forms.
- Every feature should help answer "Do we own this, and where is it?"

## Research References

These references were checked during planning and should be re-checked before implementation because platform and provider behavior can change.

- Android receiving shared content: https://developer.android.com/training/sharing/receive
- Android App Links/deep links: https://developer.android.com/training/app-links
- Google ML Kit barcode scanning for Android: https://developers.google.com/ml-kit/vision/barcode-scanning/android
- Libby sharing title links: https://help.libbyapp.com/en-us/6210.htm
- Libby exporting tags: https://help.libbyapp.com/en-us/6208.htm
- Libby exporting timeline activity: https://help.libbyapp.com/en-us/6207.htm
- Goodreads developer API status: https://www.goodreads.com/group/show/8095-goodreads-developers
- Google Books API: https://developers.google.com/books/docs/v1/using
- Open Library APIs: https://openlibrary.org/developers/api
- Calibre command-line/library tools: https://manual.calibre-ebook.com/generated/en/calibredb.html

## Final Product Summary

ShelfCheck should be a polished Android-first app that makes a home library feel searchable, integrated, and alive.

The heart of the product is not inventory for inventory's sake. The heart is instant context:

```text
You are looking at a book.
ShelfCheck tells you whether you own it.
If you own it, it tells you where.
If you do not, it helps you decide what to do next.
```

The first version should focus ruthlessly on:

1. Barcode scanning.
2. Owned/not-owned lookup.
3. Shelf/location tracking.
4. Remove/archive workflow.
5. Share-to-check from Goodreads, Libby, and browser pages.
6. Goodreads/Libby imports that power smart lists.

If those loops feel fast and delightful, the app has a real chance of becoming something Stephanie actually wants to use.

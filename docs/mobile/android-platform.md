# ShelfCheck — Android Platform Features

## Native Android App

Recommended stack:

- Kotlin.
- Jetpack Compose.
- Material 3.
- CameraX.
- Google ML Kit Barcode Scanning.
- Room for local database.
- DataStore for preferences.
- WorkManager for background sync/import jobs.
- Retrofit or Ktor Client for backend API.
- Hilt or Koin for dependency injection.
- Coil for image loading.
- Navigation Compose.

## Barcode Scanning

Use ML Kit barcode scanning for:

- ISBN-13 / EAN-13.
- ISBN-10 where available via metadata conversion.
- UPC-A/UPC-E if needed.
- Shelf QR codes.

Scanner modes:

- Single scan add.
- Bookstore Mode.
- Shelf inventory mode.
- Location QR scan.
- Batch scan review.

## Android Sharesheet Receiver

The app must register to receive:

- `text/plain`
- `text/html`
- Potentially `text/uri-list`
- CSV/spreadsheet files for imports if supported through document picker/share

Incoming share should route to:

```text
ShareIntakeActivity -> IntakeResolver -> MatchEngine -> ShareResultScreen
```

## App Links

Set up verified links for your own domain, for example:

```text
https://shelf.yourdomain.com/book/{id}
https://shelf.yourdomain.com/work/{id}
https://shelf.yourdomain.com/copy/{id}
https://shelf.yourdomain.com/location/{id}
```

This allows links from notifications, emails, widgets, or the web dashboard to open directly in the app.

## Widgets

Widgets should be simple and genuinely useful.

Small widget:

```text
ShelfCheck
[Scan] [Search]
```

Medium widget:

```text
ShelfCheck
Recently checked:
✅ Fourth Wing
❌ The Familiar
🟢 Pride and Prejudice
```

## Quick Settings Tile

A Quick Settings tile called **Check Book** should open the universal lookup screen:

```text
Check Book
[Scan barcode]
[Paste link]
[Search title]
```

## Offline First

The Android app should work when home network/VPN is unavailable.

Local operations:

- Search cached library.
- Scan known ISBNs.
- Add pending copies.
- Remove/archive pending copies.
- Queue imports.
- Queue shared-link lookups if external metadata unavailable.

Sync later when backend is reachable.

---
description: "Use when writing or modifying Android code in android/ — Kotlin, Jetpack Compose UI, ViewModels, Room, CameraX/ML Kit scanning, share intake, or WorkManager sync."
applyTo: "android/**/*.kt"
---
# Android Instructions

Stack: Kotlin, Jetpack Compose, Material 3, Room, WorkManager, DataStore, CameraX, ML Kit
Barcode Scanning, Retrofit/Ktor, kotlinx.serialization, Coil, Hilt/Koin. See
[android-platform](../../docs/mobile/android-platform.md) and [modules](../../docs/mobile/modules.md).

## Rules

- Keep UI state in **ViewModels**; expose immutable UI-state data classes.
- **No network or database logic inside Composables.** Composables render state and emit events.
- Barcode scanning, share intake, and search must **degrade gracefully offline** — the app is
  local-first. See [sync](../../docs/architecture/sync.md).
- Use previewable Composables (`@Preview`) for major screens. See [screens](../../docs/mobile/screens.md).
- Persist canonical data via Room; queue mutations for sync through WorkManager.
- Share intake (Android Sharesheet) and App Links power the flagship Share-to-check flow —
  parse incoming book URLs into a lookup, never require credentials.
- Use Material 3 theming from the shared design system module; follow
  [design language](../../docs/design/language.md).
- Do **not** use overlay or accessibility-service features as default UX.
- Add **ViewModel and DAO tests** for new behavior. See [testing](../../docs/operations/testing.md).

## Quality Gate

Run `make android-format android-lint android-test` (ktlintFormat, lint + detekt, gradle test)
before finishing Android work.

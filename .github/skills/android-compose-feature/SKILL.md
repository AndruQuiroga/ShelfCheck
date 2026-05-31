---
name: android-compose-feature
description: "Use when building a new ShelfCheck Android screen or feature with Jetpack Compose. Scaffolds a Composable screen, ViewModel, and immutable UI state the project way."
argument-hint: "Screen or feature name (e.g., 'Bookstore Mode')"
---

# Android Compose Feature

Scaffold a ShelfCheck Compose feature with consistent structure: immutable UI state, a
ViewModel that owns it, and a previewable Composable with no business logic. Follow the
[android instructions](../../instructions/android.instructions.md),
[modules](../../../docs/mobile/modules.md), and [screens](../../../docs/mobile/screens.md).

## When to Use

- Adding a new screen or major UI feature in `android/feature/`.
- Refactoring a screen toward the project's state-holder pattern.

## Procedure

1. **Define UI state.** An immutable data class capturing everything the screen renders,
   including loading/error/offline states. See [ui-state.kt](./examples/ui-state.kt).
2. **Build the ViewModel.** Owns state via `StateFlow`, exposes event functions, performs no
   rendering. See [viewmodel.kt](./examples/viewmodel.kt).
3. **Build the Composable.** Renders state, emits events, no network/DB logic, includes a
   `@Preview`. See [screen.kt](./examples/screen.kt).
4. **Offline-first.** Read from Room; queue mutations via WorkManager. Scanning, share intake,
   and search must work offline.
5. **Design system.** Use Material 3 from the shared design module; follow
   [design language](../../../docs/design/language.md).
6. **Tests.** Add ViewModel tests (and DAO/parsing tests if applicable).
7. **Gate.** Run `make android-format android-lint android-test`.

## Output

Summary of files added, the UI-state shape, offline behavior, and tests.

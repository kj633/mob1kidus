# ADR 001: To-Do App Architecture Decisions

## Status
Accepted

## Context
The assignment requires a working Flutter To-Do List, GoRouter navigation, Riverpod state management, and the folder structure taught in Chapter 3B.

## Decisions
1. **Feature-first structure:** To-Do presentation and data files live under `lib/features/todos/`.
2. **Three layers:** Presentation contains screens and the Riverpod notifier; the pure Dart domain package in `packages/todo_domain/` contains the task entity and repository contract; data contains the in-memory repository implementation.
3. **Riverpod:** A `NotifierProvider` exposes the task list. Widgets use `ref.watch` to draw state and `ref.read` to call notifier methods.
4. **Repository boundary:** The notifier depends on the `TodoRepository` contract through a Riverpod provider. A different storage implementation can replace the fake repository later.
5. **GoRouter:** `/` is the home route, `/add` is the create-task route, and `/task/:id` is the details route.
6. **Theme and layout:** Material 3 `ThemeData` is defined centrally with light and dark schemes. The home content uses a maximum width so it remains readable on wider screens.
7. **Motion:** `AnimatedContainer` and `AnimatedSwitcher` communicate task completion and empty/list changes.

## Consequences
The app is easy to understand and test in separate parts. The current fake repository keeps data only in memory, so tasks reset after a full restart. Persistent storage is an optional future improvement.

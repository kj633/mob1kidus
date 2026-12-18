# To-Do List App

A Flutter assignment project demonstrating:
- Creating tasks with a required title and optional description
- Viewing tasks on the home screen
- Newest tasks displayed first
- Completing and un-completing tasks
- A separate task details route
- Riverpod state management
- GoRouter navigation
- The Chapter 3B feature-first structure with presentation, domain, and data layers
- Material 3 light/dark themes, responsive width, and small state animations

## Run
1. Install Flutter and set up an Android emulator or Chrome.
2. Open this folder in VS Code.
3. In the terminal run:
   ```bash
   flutter pub get
   flutter doctor
   flutter run
   ```
4. Choose an available device when prompted.

Tasks are stored in memory for this assignment. They reset when the app process is restarted. Persistent storage is an optional extension.

## Architecture
- `lib/app/`: app setup, theme, and GoRouter configuration.
- `lib/core/`: shared spacing tokens.
- `lib/features/todos/presentation/`: screens, widgets, and Riverpod notifier.
- `lib/features/todos/data/`: in-memory fake repository implementation.
- `packages/todo_domain/`: pure Dart task entity and repository contract.

## Main state rule
Widgets use `ref.watch` to display state and `ref.read` in callbacks to request changes. The notifier owns task operations; the UI does not modify the repository directly.

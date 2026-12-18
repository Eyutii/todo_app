# To-Do List App

A Flutter application built for **Flutter Assignment 1**. Users can create, view, complete, edit, and delete tasks through a minimal interface.

## Features

- View tasks on the home screen, with newly created tasks at the top.
- Create tasks with a required title and an optional description.
- Mark tasks as completed using a checkbox; completed titles are crossed out.
- Tap a task to view its full title and description.
- Edit a task using the pencil icon while preserving its completion status.
- Delete a task using the trash icon, with a five-second Undo option for the most recent deletion.
- Use layouts that adjust spacing for smaller screens and limit content width on larger displays.
- Use a simple light theme with muted green accents.

## Technologies

- **Flutter and Dart** for the interface and application logic.
- **GoRouter** for navigation between the home, creation, editing, and details screens.
- **Riverpod** for managing the task list and notifying the interface when tasks change.

## Getting started

Install Flutter with a Dart SDK compatible with `^3.13.0`, as specified in `pubspec.yaml`. Set up a supported device or emulator and check your environment with `flutter doctor`.

```sh
git clone https://github.com/Eyutii/todo_app.git
cd todo_app
flutter pub get
flutter run
```

If multiple devices are available, use `flutter devices` to list them and `flutter run -d <device-id>` to choose one.

## Project structure

```text
lib/
├── main.dart                         # App entry point and ProviderScope
├── app/
│   ├── router.dart                   # GoRouter routes
│   ├── theme.dart                    # Shared visual theme
│   └── responsive_body.dart          # Shared responsive layout
├── domain/
│   └── todo.dart                     # Task model
└── features/
    └── todos/
        └── presentation/
            ├── home_screen.dart
            ├── create_task_screen.dart  # Shared create/edit form
            ├── todo_details_screen.dart
            └── todo_notifier.dart       # Riverpod task operations
```

## State management

`TodoNotifier` manages a list of `Todo` objects. Each task contains a title, an optional description, and a completion flag. Adding, updating, deleting, restoring, or toggling a task assigns a new list to the provider state so the home screen can rebuild.

## Data persistence

Tasks are currently stored in memory and are lost when the application restarts or the browser page reloads.

A possible improvement is to use `shared_preferences` for a small local task list: convert tasks to JSON, save the encoded list after each change, and load it when the provider initializes. This would require serialization methods on `Todo` and asynchronous loading in the state layer. Persistence is not implemented in this version.

## Verification

Run static analysis with:

```sh
flutter analyze
```

Manual checks should cover creating a task, rejecting a blank title, checking list order, toggling completion, opening details, editing, deleting, and undoing deletion. Check small and wide windows, long text, and the creation form with the keyboard visible.

The existing `test/widget_test.dart` is still the Flutter starter counter test and does not test this app. It needs to be replaced with task-specific tests. Analysis of the recently changed screens reported Material import deprecation notices with the installed Flutter SDK.

## AI assistance disclosure

I used OpenAI Codex as a development assistant to compare the existing project against the assignment requirements and help implement additional features. AI assistance included code changes for completion controls, the details screen, deletion and undo, task editing, theming, responsive layouts, and this README.

The reason for using AI was to break the requirements into manageable steps, identify missing functionality, and get practical support connecting Flutter widgets, GoRouter navigation, and Riverpod state management. Working on one feature at a time provided concrete examples to study while developing the app.

AI contributed implementation code, not only suggestions. This disclosure makes that contribution explicit. I remain responsible for understanding the submitted code, checking its behavior, and ensuring that my use of AI follows the course rules. AI assistance and static analysis do not replace my own review or functional testing.

## Repository hygiene

The root `build/` directory is excluded through `.gitignore` and should not be committed.

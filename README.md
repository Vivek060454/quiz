# TriviaX

A modern Flutter-based quiz app that allows users to attempt quizzes based on different difficulty levels using real-time API questions.

## Features

- **Difficulty Levels**: choose from Easy, Medium, or Hard.
- **Real-Time API**: Questions fetched from Trivia API.
- **Clean Architecture**: Built using Clean Architecture principles (Domain, Data, Presentation layers).
- **Riverpod**: State management for robust and testable logic.
- **GetX**: Simple and powerful navigation and theme management.
- **Admin Panel**: Create custom questions stored locally.
- **Life System**: start with 3 lives, lose one for each wrong answer.
- **Dark/Light Mode**: Toggle themes easily.

## Getting Started

1.  **Clone the repository**
2.  **Install dependencies**:
    ```bash
    flutter pub get
    ```
3.  **Run the app**:
    ```bash
    flutter run
    ```
4.  **Run Tests**:
    ```bash
    flutter test
    ```

## Project Structure

The project is organized by feature, following Clean Architecture:

- `lib/core`: Shared utilities, errors, and base use cases.
- `lib/features/quiz`:
    - `domain`: Entities, Use Cases, Repository Interfaces.
    - `data`: Models, Data Sources (Remote/Local), Repository Implementations.
    - `presentation`: UI Pages, Widgets, and Riverpod Providers.

## Tech Stack

- **Flutter & Dart**
- **Riverpod** (State Management)
- **GetIt** (Dependency Injection)
- **GetX** (Navigation, Theme)
- **Shared Preferences** (Local Storage)
- **HTTP** (API Requests)

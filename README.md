# Expense Tracker - Educational Portfolio Project

A beautiful, completely offline Expense Tracker built with Flutter.

## 🎓 About This Project

This project was explicitly designed as a **Learning Resource** for junior Flutter developers. It demonstrates how to build a production-quality application using **Feature-first Clean Architecture** without relying on complex backends or unnecessary abstractions.

Every file and function is heavily commented to explain *why* certain architectural choices were made. The goal is clarity, maintainability, and learning.

## 🏗 Architecture

This app uses **Feature-first Clean Architecture**:
- **Domain Layer:** Pure Dart entities and interfaces (`expense.dart`, `expense_repository_interface.dart`). Independent of any frameworks.
- **Data Layer:** Hive database implementation (`expense_model.dart`, `expense_repository_impl.dart`).
- **Presentation Layer:** State management (`expense_provider.dart`) and UI (`dashboard_screen.dart`).

### Folder Structure
```
lib/
├── core/             # Shared constants, themes, utilities, and routing
├── features/
│   └── expense/      # The primary feature module
│       ├── data/     # Hive models and local DB repository
│       ├── domain/   # Pure entities and repository interfaces
│       └── presentation/ # UI Screens, Widgets, and Providers
├── shared/           # Reusable widgets (CustomButton, CustomTextField)
└── main.dart         # App entry point & Dependency Injection
```

## 📦 Packages Used

| Package | Purpose | Why it was chosen |
|---------|---------|-------------------|
| `provider` | State Management | The most beginner-friendly and officially recommended approach for simple state. |
| `hive` & `hive_flutter` | Offline Storage | Incredibly fast, lightweight NoSQL database that works perfectly completely offline. |
| `fl_chart` | Data Visualization | A highly customizable and robust charting library for the statistics screen. |
| `intl` | Formatting | Standard library for correctly formatting currency and dates. |
| `uuid` | Unique IDs | Generates unique IDs for transactions entirely offline. |

## 🎨 UI/UX Design

The UI is built with modern **Material 3** principles:
- **Clean White Theme**: No unnecessary gradients or clutter.
- **8-Point Grid System**: Paddings and margins use a strict spacing system defined in `AppSpacing` (8, 16, 24, 32).
- **Small Widgets**: No 500-line "god widgets". Complex screens are broken down into small, single-responsibility files (e.g., `expense_summary_card.dart`).

## 🚀 How to Run

1. Clone the repository.
2. Ensure you have Flutter installed (latest stable version).
3. Run `flutter pub get` to fetch dependencies.
4. Run `dart run build_runner build --delete-conflicting-outputs` to generate Hive adapters.
5. Run the app on an iOS simulator, Android emulator, or real device using `flutter run`.

## 💡 Learning Notes for Beginners
- Notice how `CategoryProvider` and `ExpenseProvider` only interact with the `ExpenseRepositoryInterface`, not the concrete Hive implementation. This is **Dependency Inversion**.
- Observe how we use `Consumer` and `context.watch()` in the UI to precisely rebuild only the widgets that need to change.
- Look at `app_theme.dart` to see how we centralize color and text styling so we rarely have to hardcode `TextStyle` in our UI widgets.

## 🔮 Future Improvements
- [ ] Implement Search & Date Filtering on the History screen.
- [ ] Add the ability to edit and create completely Custom Categories.
- [ ] Implement CSV Export/Import for data backup.
- [ ] Add Dark Mode support (Colors are already structured to support this easily).

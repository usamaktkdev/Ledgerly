# 📒 Ledgerly

A modern **offline-first Expense Tracker** built with **Flutter**, following **Feature-First Clean Architecture** with **Provider** for state management and **Hive** for local storage.

Designed with a strong focus on clean code, maintainability, performance, and readability.

---

## ✨ Features

- 💰 Track Income & Expenses
- 📊 Dashboard Overview
- 📈 Monthly & Weekly Analytics
- 🥧 Pie & Bar Charts
- 🗂 Custom Categories
- ✏️ Edit Transactions
- 🗑 Delete Transactions
- 🔍 Search Transactions
- 📅 Date Filters
- ❤️ Favorite Transactions
- 📝 Notes
- 💵 Currency Selection
- 📂 Export to CSV
- 📥 Import from CSV
- ⚙️ Settings
- 🎨 Material 3 Design
- 📱 Responsive UI
- 💾 Offline Storage with Hive

---

## 🏗 Architecture

This project follows a **Feature-First Clean Architecture**.

```text
lib/
│
├── core/
├── features/
│   └── expense/
│       ├── presentation/
│       ├── providers/
│       ├── repository/
│       ├── services/
│       ├── models/
│       └── widgets/
│
├── shared/
├── theme/
├── utils/
└── main.dart
```

The project separates:

- UI
- Business Logic
- Data Layer
- Models
- State Management

to keep the codebase clean and maintainable.

---

## 🛠 Tech Stack

| Technology | Usage |
|------------|-------|
| Flutter | UI Framework |
| Provider | State Management |
| Hive | Local Database |
| Material 3 | UI Design |
| intl | Date & Currency Formatting |
| fl_chart | Charts |
| uuid | Unique IDs |

---

## 📱 Screens

- Dashboard
- Transactions
- Add Expense
- Statistics
- Categories
- Settings

---

## 📸 Screenshots

> Screenshots will be added soon.

| Home | Statistics |
|------|------------|
| ![](assets/screenshots/home.png) | ![](assets/screenshots/stats.png) |

| Add Expense | Settings |
|------------|----------|
| ![](assets/screenshots/add.png) | ![](assets/screenshots/settings.png) |

---

## 🚀 Getting Started

Clone the repository

```bash
git clone https://github.com/usamaktkdev/Ledgerly.git
```

Install dependencies

```bash
flutter pub get
```

Run the application

```bash
flutter run
```

---

## 🎯 Project Goals

This project was built to:

- Practice Flutter architecture
- Improve clean coding skills
- Learn Provider state management
- Explore offline-first applications
- Build a production-style Flutter application

---

## 📚 Learning Focus

Every major class and function contains comments explaining:

- Why it exists
- What it does
- When it is used
- Why a specific approach was chosen

This repository is intentionally written to be educational.

---

## 🤝 Contributing

Contributions, suggestions, and improvements are always welcome.

Feel free to fork the repository and submit a Pull Request.

---

## 👨‍💻 Author

**Usama Khattak**

Flutter Developer

GitHub: https://github.com/usamaktkdev

LinkedIn: https://linkedin.com/in/usamaktkdev

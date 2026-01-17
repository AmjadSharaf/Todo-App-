

# 📝 Todo App (Flutter)

A modern **Todo Application** built with **Flutter**, following:

* **Clean Architecture**
* **MVVM Pattern**
* **Cubit (BLoC) for State Management**
* **GoRouter for Advanced Navigation**
* **Dependency Injection with get_it**
* **Local Data Source**

---

## 🚀 Features

✔️ Add new tasks
✔️ View all tasks
✔️ Mark tasks as completed
✔️ Clean Architecture layers
✔️ Advanced routing using **GoRouter**
✔️ Dependency Injection with **get_it**

---

## 🧠 Architecture

The project follows **Clean Architecture + MVVM**:

```
lib/
 ├── core/
 │    ├── di/
 │    ├── routing/
 │    ├── theme/
 │    └── color.dart
 │
 ├── features/
 │    ├── data/
 │    │    ├── datasources/
 │    │    ├── models/
 │    │    └── repositories/
 │    │
 │    ├── domain/
 │    │    ├── entities/
 │    │    ├── repositories/
 │    │    └── usecases/
 │    │
 │    └── presentation/
 │         ├── cubit/
 │         ├── screens/
 │         └── widgets/
 │
 └── main.dart
```

---

## 🧩 Tech Stack

| Technology         | Purpose              |
| ------------------ | -------------------- |
| Flutter            | UI Framework         |
| Cubit (BLoC)       | State Management     |
| GoRouter           | Navigation & Routing |
| get_it             | Dependency Injection |
| Clean Architecture | Project Structure    |

---

## 📦 Dependencies

Add these in `pubspec.yaml`:

```yaml
flutter_bloc:
go_router:
get_it:
equatable:
```

Then run:

```
flutter pub get
```

---

## ▶️ Run the App

```
flutter run
```

---

## 🧪 Screens

| Screen        | Description    |
| ------------- | -------------- |
| TodoScreen    | Show all tasks |
| AddTodoScreen | Add new task   |

---

## 📌 Example Routing

```dart
GoRoute(
  path: '/todos',
  builder: (context, state) => const TodoScreen(),
),

GoRoute(
  path: '/add-todo',
  builder: (context, state) => const AddTodoScreen(),
),
```

---

## 🧱 State Management Example

```dart
class TodoCubit extends Cubit<TodoState> {
  TodoCubit(this.getTodos, this.addTodoUseCase) : super(TodoInitial());

  Future<void> loadTodos() async {
    final todos = await getTodos();
    emit(TodoLoaded(todos));
  }
}
```

---

## ✍️ Author

**Amjad Sharaf**

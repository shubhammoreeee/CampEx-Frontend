# Flutter API Integration Guide (for React Native Developers)

Welcome to Flutter! Since you have experience in React Native, this guide will explain how API integration works in Flutter by drawing parallels to concepts you already know.

## 1. The Stack Comparison

| Concept | React Native | Flutter (Current Implementation) |
|---------|--------------|---------------------------------|
| **HTTP Client** | `fetch` or `axios` | `dio` (powerful) or `http` (simple) |
| **State Management** | Redux, Context, Zustand | **Riverpod** (our choice), Provider, Bloc |
| **Data Modeling** | TypeScript Interfaces / Types | **Freezed** + **JSON Serializable** |
| **Storage** | `AsyncStorage` | `shared_preferences` |
| **Async Flow** | `async/await` | `async/await` (Dart is also single-threaded with Event Loop) |

---

## 2. Architecture Overview

In this project, we follow a clean architecture-like structure:

1.  **Models (`lib/data/models`)**: Define the structure of your data. We use `freezed` to generate immutable classes and `json_serializable` for `fromJson/toJson` methods (similar to TypeScript types but with actual logic).
2.  **Services (`lib/data/services`)**: Low-level network logic. This is where `dio` lives. It handles base URLs, headers, and raw HTTP requests.
3.  **Controllers (`lib/features/auth/controllers`)**: This is the "Glue". It uses **Riverpod** to manage the state (Loading, Error, Data). This is similar to a Redux Action + Reducer or a Custom Hook in React.
4.  **UI (`lib/features/auth/screens`)**: The widgets that "watch" the state and trigger actions.

---

## 3. Step-by-Step Integration

### Step 1: Define the Model
In React Native, you'd just use a JS object. In Flutter, we prefer type-safe models.
```dart
@freezed
class AuthResponse with _$AuthResponse {
  const factory AuthResponse({
    required String id,
    required String token,
    // ...
  }) = _AuthResponse;

  factory AuthResponse.fromJson(Map<String, dynamic> json) => _$AuthResponseFromJson(json);
}
```

### Step 2: Create the Service (Axios equivalent)
We use `Dio` because it has better interceptor support and easier configuration than the standard `http` package.
```dart
Future<AuthResponse> login(String email, String password) async {
  final response = await _dio.post('/auth/login', data: {'email': email, 'password': password});
  return AuthResponse.fromJson(response.data);
}
```

### Step 3: Manage State with Riverpod
Instead of `useState` or `useReducer`, we use `StateNotifierProvider`.
- **Loading State**: `state = const AsyncValue.loading()`
- **Success State**: `state = AsyncValue.data(user)`
- **Error State**: `state = AsyncValue.error(e, stack)`

### Step 4: UI Interaction
Similar to `useContext` or `useSelector`:
- **Watch state**: `final authState = ref.watch(authControllerProvider);`
- **Click handler**: `ref.read(authControllerProvider.notifier).login(email, password);`
- **Side effects (Navigation)**: `ref.listen(...)` - This is your `useEffect` for navigation or showing alerts.

---

## 4. Key Differences to Remember

1.  **Code Generation**: In Flutter, we often run `dart run build_runner build` to generate the "boilerplate" for JSON parsing and immutability. This is why you see `.freezed.dart` and `.g.dart` files.
2.  **Widget Trees**: Unlike React's virtual DOM, Flutter's widget tree is very efficient but requires you to use `ref.watch` (in Riverpod) to trigger a rebuild only when specific data changes.
3.  **No more `any`**: Dart is strongly typed. If the API returns a number and you expect a string, it will throw an error during parsing, keeping your app stable.

---

## How to run the API locally?
Make sure your backend is running on `http://localhost:8080`.
> **Note for Android Emulators**: Use `10.0.2.2` instead of `localhost` to refer to your computer's local server.

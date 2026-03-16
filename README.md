# Machine Test Assignment

A Flutter application demonstrating authentication, API integration, pagination, and clean architecture using GetX.

---

## Features

* Firebase Email/Password Authentication
* Session management
* Company listing from API
* Infinite scrolling (pagination)
* Pull-to-refresh
* Company detail screen
* API error handling
* Internet connectivity detection
* Image caching
* Clean architecture using repository pattern

---

## Tech Stack

* Flutter
* GetX (State Management, Dependency Injection, Routing)
* Dio (Networking)
* Firebase Authentication
* GetStorage (Local Storage)
* Cached Network Image (Image caching)
* Connectivity Plus (Network detection)

---

## Setup Instructions

### 1. Clone the repository

```
git clone <repository-url>
cd machine_test_assignment
```

---

### 2. Install dependencies

```
flutter pub get
```

---

### 3. Configure Firebase (Using CLI)

1. **Install Firebase CLI**

```bash
npm install -g firebase-tools
```

2. **Login to Firebase**

```bash
firebase login
```

3. **Install FlutterFire CLI**

```bash
dart pub global activate flutterfire_cli
```

4. **Configure Firebase for the project**

Run the following command in the project root:

```bash
flutterfire configure
```

This will:

* Connect your Flutter project to Firebase
* Generate `firebase_options.dart`
* Automatically add the required Firebase configuration files

5. **Initialize Firebase in the app**

```dart
await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

### 4. Run the project

```
flutter run
```

---

## Authentication Flow

```
Login Screen
      │
      ▼
Firebase Authentication
      │
 ┌────┴────┐
 │         │
Success   Error
 │
 ▼
Home Screen
```

Firebase manages the session automatically and keeps the user logged in.

---

## Pagination Flow

```
Load Page 1
     │
Scroll Down
     │
Load Page 2
     │
Scroll Down
     │
Load Page 3
```

Infinite scrolling loads additional companies when the user reaches the bottom of the list.

---

## Error Handling

API errors are handled in the API layer and passed to the controller.

Handled cases include:

* No internet connection
* API timeout
* Server errors
* Request cancellation

---

## Author

Aryan Bawankar
Flutter Developer

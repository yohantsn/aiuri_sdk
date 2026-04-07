# Aiuri SDK

Aiuri SDK is a powerful and flexible Flutter package that provides a simplified abstraction for Supabase integration, offering **authentication** and **database management** functionalities through a clean and efficient dependency injection pattern.

## Features

Robust Authentication
- Support for sign up and sign in
- Secure session management
- Password change with validation
- Granular exception handling

Database Management
- Read, create, update, and delete data operations
- Support for advanced filters
- Generic typing for type safety
- Seamless Supabase integration

Clean Architecture
- Dependency Injection (IoD) pattern
- Separation between contracts (interfaces) and implementations
- Easy to test and extend

## Getting started

### Prerequisites

- Flutter `>=1.17.0`
- Dart `^3.10.1`
- Account on [Supabase](https://supabase.com)

### Installation

Add `aiuri_sdk` to your `pubspec.yaml`:

```yaml
dependencies:
  aiuri_sdk:
    path: ./aiuri_sdk
```

Or, if published on pub.dev:

```yaml
dependencies:
  aiuri_sdk: ^0.0.1
```

Then run:

```bash
flutter pub get
```

## Usage

### 1. Initialize the SDK

Before using any functionality, you need to initialize the SDK with your Supabase credentials:

```dart
import 'package:aiuri_sdk/aiuri_sdk.dart';

// Create an instance of the SDK
final aiuriSDK = AiuriSDK();

// Create configuration with your Supabase credentials
class MyAiuriConfig implements AiuriSDKConfig {
  @override
  final String supabaseUrl = 'https://your-project.supabase.co';
  
  @override
  final String supabaseAnonKey = 'your-anon-key';
}

// Initialize
await aiuriSDK.init(MyAiuriConfig());
```

### 2. Authentication

#### Sign Up

```dart
import 'package:aiuri_sdk/src/parameters/auth_parameters.dart';
import 'package:aiuri_sdk/src/responses/auth_exceptions.dart';

try {
  final params = AuthParameters(
    email: 'user@example.com',
    password: 'StrongPassword123!',
  );
  
  final user = await aiuriSDK.authentication.signUp(params);
  
  print('User created: ${user.userId}');
  print('Email: ${user.userEmail}');
} on EmailInvalidException {
  print('Invalid email');
} on UserAlreadyExistsException {
  print('User already exists');
} on PasswordWeakException {
  print('Weak password');
} on OtherException catch (e) {
  print('Error: ${e.statusCode}');
}
```

#### Sign In

```dart
try {
  final params = AuthParameters(
    email: 'user@example.com',
    password: 'StrongPassword123!',
  );
  
  final user = await aiuriSDK.authentication.signIn(params);
  
  print('Login successful: ${user.userId}');
} on UserNotFoundException {
  print('Invalid email or password');
} on OtherException catch (e) {
  print('Error: ${e.statusCode}');
}
```

#### Check Login Status

```dart
// Check if user is logged in
if (aiuriSDK.authentication.isLogged) {
  final user = aiuriSDK.authentication.user;
  print('Logged user: ${user?.userEmail}');
} else {
  print('No user logged in');
}
```

#### Change Password

```dart
try {
  await aiuriSDK.authentication.changePassword('NewStrongPassword123!');
  print('Password changed successfully');
} on PasswordWeakException {
  print('Weak password');
} on OtherException catch (e) {
  print('Error: ${e.statusCode}');
}
```

#### Sign Out

```dart
await aiuriSDK.authentication.signOut();
print('Signed out');
```

### 3. Database

#### Read Data

```dart
import 'package:aiuri_sdk/src/parameters/filter_parameters.dart';

try {
  final filter = FilterParameters(
    column: 'user_id',
    value: '123',
  );
  
  final data = await aiuriSDK.database.readData<Map<String, dynamic>>(
    'example_table',
    filter: filter,
  );
  
  print('Data found: $data');
} catch (e) {
  print('Error reading data: $e');
}
```

#### Insert Data

```dart
try {
  await aiuriSDK.database.insertData(
    'example_table',
    data: {
      'name': 'John Silva',
      'email': 'john@example.com',
      'age': 30,
    },
  );
  
  print('Data inserted successfully');
} catch (e) {
  print('Error inserting data: $e');
}
```

#### Update Data

```dart
try {
  final filter = FilterParameters(
    column: 'id',
    value: '1',
  );
  
  await aiuriSDK.database.updateData(
    'example_table',
    data: {
      'name': 'John Silva Updated',
      'age': 31,
    },
    filter: filter,
  );
  
  print('Data updated successfully');
} catch (e) {
  print('Error updating data: $e');
}
```

#### Delete Data

```dart
try {
  final filter = FilterParameters(
    column: 'id',
    value: '1',
  );
  
  await aiuriSDK.database.deleteData(
    'example_table',
    filter: filter,
  );
  
  print('Data deleted successfully');
} catch (e) {
  print('Error deleting data: $e');
}
```

## Exception Handling

The SDK provides specific exceptions for better error control:

### Authentication Exceptions

- **`EmailInvalidException`**: Email in invalid format
- **`UserAlreadyExistsException`**: User already exists (sign up)
- **`PasswordWeakException`**: Password does not meet minimum security requirements
- **`UserNotFoundException`**: User not found (sign in)
- **`OtherException`**: Other errors (check `statusCode` for more details)

## Project Structure

```
lib/
├── aiuri_sdk.dart           # Main export
└── src/
    ├── aiuri_sdk.dart       # Main SDK class
    ├── repository.dart      # Repository management
    ├── contracts/           # Interface definitions
    ├── implementations/      # Contract implementations
    ├── parameters/          # Parameter models
    ├── responses/           # Response models and exceptions
    └── secrets/             # Configuration (credentials)
```

## Architecture Pattern

The SDK uses the **Dependency Injection** pattern to provide a clean and testable architecture. Contracts define the interfaces, while implementations handle the actual logic.

## Contributing

Contributions are welcome! Feel free to open issues and pull requests.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for more details.

## Support

For questions or issues, please open an issue in the repository.

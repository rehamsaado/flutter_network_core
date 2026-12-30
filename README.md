# Flutter Network Core

A lightweight Flutter networking and error-handling core built on `dio` and `equatable`, providing typed exceptions, domain failures, a pluggable auth interceptor, and a connectivity contract.

## Features

- Typed `AppException` and `Failure` hierarchies (`Server`, `Network`, `Unauthorized`, `NotFound`, `Timeout`, `Cache`).
- `mapDioException` and `exceptionToFailure` helpers for consistent error mapping.
- `ApiConsumer` abstraction and `DioConsumer` implementation.
- `AuthInterceptor` with pluggable `tokenProvider`, optional `logger`, and `onUnauthorized` callback.
- `NetworkInfo` abstract contract for plugging in any connectivity checker.

## Getting started

Add `flutter_network_core` to your `pubspec.yaml`:

```yaml
dependencies:
  flutter_network_core: ^0.1.0
```

Then import:

```dart
import 'package:flutter_network_core/flutter_network_core.dart';
```

## Usage

```dart
final consumer = DioConsumer(
  baseUrl: 'https://api.example.com',
  interceptors: [
    AuthInterceptor(
      tokenProvider: () async => 'your_token',
      logger: (message) => print(message),
      onUnauthorized: () async => null,
    ),
  ],
);

try {
  final data = await consumer.get('/items');
  print(data);
} on AppException catch (e) {
  final Failure failure = exceptionToFailure(e);
  print(failure.message);
}
```

## Exported API

| Symbol | Source |
|---|---|
| `AppException` | `package:flutter_network_core/flutter_network_core.dart` |
| `ServerException` | `package:flutter_network_core/flutter_network_core.dart` |
| `NetworkException` | `package:flutter_network_core/flutter_network_core.dart` |
| `UnauthorizedException` | `package:flutter_network_core/flutter_network_core.dart` |
| `NotFoundException` | `package:flutter_network_core/flutter_network_core.dart` |
| `TimeoutException` | `package:flutter_network_core/flutter_network_core.dart` |
| `CacheException` | `package:flutter_network_core/flutter_network_core.dart` |
| `Failure` | `package:flutter_network_core/flutter_network_core.dart` |
| `ServerFailure` | `package:flutter_network_core/flutter_network_core.dart` |
| `NetworkFailure` | `package:flutter_network_core/flutter_network_core.dart` |
| `UnauthorizedFailure` | `package:flutter_network_core/flutter_network_core.dart` |
| `NotFoundFailure` | `package:flutter_network_core/flutter_network_core.dart` |
| `TimeoutFailure` | `package:flutter_network_core/flutter_network_core.dart` |
| `CacheFailure` | `package:flutter_network_core/flutter_network_core.dart` |
| `mapDioException` | `package:flutter_network_core/flutter_network_core.dart` |
| `exceptionToFailure` | `package:flutter_network_core/flutter_network_core.dart` |
| `ApiConsumer` | `package:flutter_network_core/flutter_network_core.dart` |
| `DioConsumer` | `package:flutter_network_core/flutter_network_core.dart` |
| `AuthInterceptor` | `package:flutter_network_core/flutter_network_core.dart` |
| `NetworkInfo` | `package:flutter_network_core/flutter_network_core.dart` |

## License

MIT License. See `LICENSE` file for details.

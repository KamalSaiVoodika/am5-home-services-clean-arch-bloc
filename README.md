# AM5 Home Services

## Description

AM5 Home Services is a Flutter mobile application built with Clean Architecture and BLoC (Business Logic Component) pattern. This application provides a comprehensive platform for managing and booking home services. The project demonstrates best practices in Flutter development including dependency injection, state management, and clean code principles.

**Key Features:**
- Service browsing and filtering
- Service booking system
- User authentication and profile management
- Real-time service tracking
- Offline-first data persistence
- Responsive UI with Material Design

---

## Flutter Version

- **Flutter SDK:** `^3.11.5`
- **Dart SDK:** `^3.11.5`
- **Minimum Android SDK:** API 21

---

## Project Architecture

This project follows **Clean Architecture** principles combined with **BLoC Pattern** for state management:

```
lib/
├── core/
│   ├── constants/          # Application constants
│   ├── utils/              # Utility functions
│   ├── themes/             # App themes and styling
│   └── errors/             # Error handling
│
├── features/
│   └── [feature_name]/
│       ├── data/
│       │   ├── datasources/     # Remote and Local data sources
│       │   ├── models/          # Data models
│       │   └── repositories/    # Repository implementations
│       │
│       ├── domain/
│       │   ├── entities/        # Business entities
│       │   ├── repositories/    # Repository abstractions
│       │   └── usecases/        # Business logic
│       │
│       └── presentation/
│           ├── bloc/            # BLoC for state management
│           ├── pages/           # Screen pages
│           ├── widgets/         # Reusable widgets
│           └── routes/          # Navigation routes
│
├── main.dart               # Application entry point
└── config/
    └── service_locator.dart   # Dependency injection setup
```

### Architecture Layers:

1. **Presentation Layer**: Contains UI components (Pages, Widgets) and BLoC for state management
2. **Domain Layer**: Contains business logic, entities, and repository interfaces (independent of frameworks)
3. **Data Layer**: Contains data sources (remote/local), models, and repository implementations

### Key Patterns Used:

- **BLoC Pattern**: For state management
- **Repository Pattern**: For data abstraction
- **Dependency Injection**: Using Get_it service locator
- **Hive**: For local data persistence
- **Dio**: For HTTP requests

---

## Packages Used

### Core Dependencies:

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_bloc` | ^9.1.1 | State management using BLoC pattern |
| `get_it` | ^9.2.1 | Service locator for dependency injection |
| `dio` | ^5.10.0 | HTTP client for API calls |
| `equatable` | ^2.0.8 | Equality comparison for Dart objects |

### Data Persistence:

| Package | Version | Purpose |
|---------|---------|---------|
| `hive_flutter` | ^1.1.0 | Local database for Flutter |
| `hive` | ^2.2.3 | Core Hive database package |
| `hive_generator` | ^2.0.1 | Code generator for Hive models |
| `shared_preferences` | ^2.5.5 | Simple key-value data storage |

### UI & UX:

| Package | Version | Purpose |
|---------|---------|---------|
| `cupertino_icons` | ^1.0.8 | iOS-style icons |
| `cached_network_image` | ^3.4.1 | Caching network images |
| `shimmer` | ^3.0.0 | Shimmer loading effect |
| `flutter_launcher_icons` | ^0.14.4 | App launcher icons generation |

### Reactive Programming:

| Package | Version | Purpose |
|---------|---------|---------|
| `rxdart` | ^0.28.0 | Reactive programming utilities |

### Dev Dependencies:

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter_test` | (SDK) | Flutter testing framework |
| `flutter_lints` | ^6.0.0 | Lint rules for code quality |
| `build_runner` | ^2.4.13 | Code generation tool runner |

---

## Steps to Run the Project

### Prerequisites:
- Flutter SDK 3.11.5 or higher installed
- Dart SDK 3.11.5 or higher
- Git installed
- Android Studio / Xcode (for mobile development)
- A code editor (VS Code, Android Studio, or IntelliJ IDEA)

### Installation Steps:

1. **Clone the Repository:**
   ```bash
   git clone https://github.com/KamalSaiVoodika/am5-home-services-clean-arch-bloc.git
   cd am5-home-services-clean-arch-bloc
   ```

2. **Install Dependencies:**
   ```bash
   flutter pub get
   ```

3. **Generate Code (for Hive models):**
   ```bash
   flutter pub run build_runner build
   ```
   Or to watch for changes:
   ```bash
   flutter pub run build_runner watch
   ```

4. **Run the Application:**

   **For iOS:**
   ```bash
   flutter run -d <device_id>
   ```

   **For Android:**
   ```bash
   flutter run -d <device_id>
   ```

   **To see available devices:**
   ```bash
   flutter devices
   ```

   **Run on all connected devices:**
   ```bash
   flutter run
   ```

5. **Build Release APK (Android):**
   ```bash
   flutter build apk --release
   ```

6. **Build Release App Bundle (Android):**
   ```bash
   flutter build appbundle --release
   ```

7. **Build iOS App (macOS only):**
   ```bash
   flutter build ios --release
   ```

### Useful Flutter Commands:

```bash
# Clean build artifacts
flutter clean

# Upgrade dependencies
flutter pub upgrade

# Analyze code for issues
flutter analyze

# Format code
dart format lib/

# Run tests (if available)
flutter test

# Get pub packages again
flutter pub get
```

---

## Assumptions Made

1. **API Endpoint Configuration**: The project assumes an API server is configured. Update the API base URL in the data source configuration file.

2. **Authentication**: The app assumes JWT or Bearer token-based authentication for API calls. Configure your authentication mechanism in the Dio interceptors.

3. **Local Database**: Hive is used for local caching. No additional setup is required; data will persist automatically.

4. **Internet Connectivity**: The app assumes users have internet access for API calls. Handle offline scenarios in the BLoC layers.

5. **Target Platforms**: 
   - Android: Minimum SDK 21
   - iOS: Compatible with recent iOS versions
   - The project includes platform-specific folders (android, ios, web, windows, linux, macos)

6. **Service Locator Setup**: All dependencies must be registered in the `service_locator.dart` file before the app starts.

7. **Hive Boxes**: Local database boxes need to be opened and initialized before use. Ensure box initialization in `main.dart` or app initialization.

8. **Environment Configuration**: The project may require environment-specific configurations (dev, staging, production). Create appropriate configuration files for each environment.

9. **Image Assets**: The app uses launcher icons located at `assets/icons/am5tvlogo.png`. Ensure this asset exists.

10. **State Preservation**: BLoC states are not persisted across app restarts by default. Implement persistence if required.

---

## Project Setup Notes

### Directory Structure:
- **android/**: Android native code and configurations
- **ios/**: iOS native code and configurations
- **lib/**: Dart/Flutter application code
- **assets/icons/**: Application icons and images
- **web/**: Web platform support (if applicable)
- **windows/**, **linux/**, **macos/**: Desktop platform support (if applicable)
- **test/**: Unit and widget tests

### Configuration Files:
- **pubspec.yaml**: Project dependencies and metadata
- **analysis_options.yaml**: Code analysis rules
- **devtools_options.yaml**: DevTools configuration

---

## Support & Troubleshooting

### Common Issues:

1. **Hive Box Error**: If you get "box not found" errors, ensure boxes are opened in `main.dart` before running the app.

2. **Dio Connection Error**: Verify your API base URL and internet connectivity.

3. **Build Failures**: Run `flutter clean` and retry `flutter pub get`.

4. **Code Generation Issues**: Ensure `build_runner` is properly configured and run `flutter pub run build_runner build`.

### Getting Help:

- Check Flutter documentation: https://docs.flutter.dev/
- BLoC documentation: https://bloclibrary.dev/
- Hive documentation: https://docs.hivedb.dev/
- Dio documentation: https://github.com/flutterchina/dio

---

## License

This project is provided as-is for educational and development purposes.

---

## Project Metadata

- **Project Name**: am5_home_services_clean_arch_bloc
- **Version**: 1.0.0+1
- **Repository**: https://github.com/KamalSaiVoodika/am5-home-services-clean-arch-bloc

---

**Last Updated**: July 2026

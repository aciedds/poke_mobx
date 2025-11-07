# 🎮 PokeMobX - Pokemon Dex App

A modern Flutter application for exploring Pokemon data with offline support, built using Clean Architecture, MobX state management, and Drift database.

## ✨ Features

- 📱 **Browse Pokemon by Generation** - Explore Pokemon organized by game generations (Kanto, Johto, Hoenn, etc.)
- 🔍 **Pokemon Details** - View detailed information including stats, types, abilities, and more
- ⭐ **Favorite Pokemon** - Save your favorite Pokemon for quick access
- 📥 **Offline Support** - Cache Pokemon data locally for offline viewing
- 🖼️ **Background Image Caching** - Automatically cache Pokemon images in the background
- 🎨 **Modern UI** - Beautiful Material Design 3 interface with smooth animations
- 🔄 **State Management** - Reactive state management with MobX and RxDart

## 🏗️ Architecture

This project follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── data/              # Data layer (repositories, data sources, models)
│   ├── mappers/       # Data mappers (DTO ↔ Entity)
│   ├── models/        # Data models (DTOs, tables)
│   ├── repositories/  # Repository implementations
│   └── sources/       # Remote & local data sources
├── domain/            # Business logic layer
│   ├── entities/      # Domain entities
│   ├── repositories/  # Repository interfaces
│   └── usecases/     # Use cases (business logic)
├── presentation/      # UI layer
│   ├── navigations/   # Routing configuration
│   ├── screen/        # Screen widgets
│   └── widgets/       # Reusable widgets
├── di/                # Dependency injection
├── services/          # Background services
├── state/             # State management (ViewState, DataState)
└── utils/             # Utility functions
```

## 🛠️ Tech Stack

### Core
- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language

### State Management
- **MobX** - Reactive state management
- **RxDart** - Reactive extensions for Dart
- **Provider** - Dependency injection for widgets

### Architecture & DI
- **Injectable** - Dependency injection code generation
- **GetIt** - Service locator

### Networking
- **Dio** - HTTP client for API calls
- **flutter_dotenv** - Environment variables management

### Database
- **Drift** - Type-safe SQLite database
- **Drift Native** - Native database implementation

### Navigation
- **GoRouter** - Declarative routing

### UI/UX
- **Google Fonts** - Custom typography
- **Shimmer** - Loading placeholders
- **Cached Network Image** - Image caching
- **Easy Stepper** - Step indicators
- **Dotted Border** - Decorative borders

### Background Services
- **flutter_background_service** - Background task execution

### Code Generation
- **Freezed** - Immutable data classes
- **json_serializable** - JSON serialization
- **build_runner** - Code generation runner

## 📋 Prerequisites

- Flutter SDK (>=3.8.1)
- Dart SDK
- Android Studio / VS Code with Flutter extensions
- Android SDK (for Android development)
- Xcode (for iOS development, macOS only)

## 🚀 Getting Started

### 1. Clone the repository

```bash
git clone <repository-url>
cd poke_mobx
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Setup environment variables

Create a `.env` file in the `assets/` directory:

```env
BASE_URL=https://pokeapi.co/api/v2
IMAGE_URL=https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork
```

### 4. Generate code

Run code generation for MobX, Drift, Injectable, and Freezed:

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

### 5. Run the app

```bash
flutter run
```

## 📱 Screenshots

### Main Features
- **Splash Screen** - Animated splash screen with Pokemon branding
- **Generations View** - List of Pokemon generations with region names
- **Pokemon Grid** - Grid view of Pokemon in each generation
- **Pokemon Detail** - Detailed Pokemon information with stats, types, and abilities
- **Favorites** - Saved favorite Pokemon collection

## 🔧 Configuration

### Android Setup

The app requires foreground service permissions for background image caching. These are already configured in `AndroidManifest.xml`.

### iOS Setup

For iOS, ensure background modes are configured in `Info.plist` if needed.

## 🧪 Testing

Run tests with:

```bash
flutter test
```

## 📦 Build

### Android APK

```bash
flutter build apk --release
```

### iOS

```bash
flutter build ios --release
```

## 🏛️ Project Structure

### State Management Pattern

The app uses a hybrid approach:
- **MobX** for reactive state management
- **RxDart** for stream-based operations
- **ViewState** pattern for UI state (loading, success, error)
- **DataState** pattern for data operations

### Database Schema

The app uses Drift with the following tables:
- `generations` - Pokemon generations data
- `pokemons` - Pokemon list with cached images
- `pokemon_details` - Detailed Pokemon information
- `favorite_pokemons` - User's favorite Pokemon

### API Integration

The app integrates with [PokeAPI](https://pokeapi.co/) for Pokemon data:
- Generations endpoint
- Pokemon species endpoint
- Pokemon details endpoint

## 🐛 Known Issues & Solutions

### Database Locked Error
The app includes retry logic with exponential backoff to handle concurrent database access between the main app and background service.

### Background Service
Foreground service type is configured for Android 14+ compatibility.

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## 📄 License

This project is licensed under the MIT License.

## 🙏 Acknowledgments

- [PokeAPI](https://pokeapi.co/) - Pokemon data API
- Flutter community for excellent packages
- All contributors and maintainers

## 📞 Contact

For questions or support, please open an issue on GitHub.

---

Made with ❤️ using Flutter

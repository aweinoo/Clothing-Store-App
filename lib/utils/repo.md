# ClothStore Information

## Summary
ClothStore is a Flutter-based e-commerce application for clothing retail with a Node.js backend. The project follows a client-server architecture with a mobile app frontend and RESTful API backend.

## Structure
- **lib/**: Flutter application source code with MVVM architecture
- **backend/**: Node.js Express server with MongoDB integration
- **assets/**: Application resources (images, icons, fonts)
- **test/**: Flutter test files
- **android/**, **ios/**, **web/**, **linux/**, **macos/**, **windows/**: Platform-specific code

## Projects

### Flutter Application
**Configuration File**: pubspec.yaml

#### Language & Runtime
**Language**: Dart
**Version**: SDK ^3.7.2
**Build System**: Flutter
**Package Manager**: pub

#### Dependencies
**Main Dependencies**:
- flutter: SDK
- provider: ^6.1.5 (State management)
- flutter_bloc: ^9.1.1 (State management)
- http: ^1.4.0 (HTTP client)
- dio: ^5.8.0+1 (HTTP client)
- cached_network_image: ^3.4.1
- firebase_auth: ^5.6.0
- firebase_messaging: ^15.2.7
- sqflite: ^2.4.2 (Local database)

**Development Dependencies**:
- flutter_test: SDK
- flutter_lints: ^5.0.0
- flutter_launcher_icons: ^0.14.4

#### Build & Installation
```bash
# Install dependencies
flutter pub get

# Run the application
flutter run

# Build for specific platforms
flutter build apk  # Android
flutter build ios  # iOS
flutter build web  # Web
```

#### Testing
**Framework**: flutter_test
**Test Location**: test/
**Run Command**:
```bash
flutter test
```

### Backend API
**Configuration File**: package.json

#### Language & Runtime
**Language**: JavaScript (Node.js)
**Version**: ES Modules (type: "module")
**Build System**: npm
**Package Manager**: npm

#### Dependencies
**Main Dependencies**:
- express: ^5.1.0 (Web framework)
- mongoose: ^8.13.2 (MongoDB ODM)
- cloudinary: ^2.6.0 (Cloud storage)
- jsonwebtoken: ^9.0.2 (Authentication)
- cors: ^2.8.5
- dotenv: ^16.5.0 (Environment variables)
- multer: ^1.4.5-lts.2 (File uploads)

#### Build & Installation
```bash
# Install dependencies
cd backend
npm install

# Run development server with hot reload
npm run dev

# Run production server
npm start
```

## Architecture
The application follows a client-server architecture:

1. **Frontend (Flutter)**:
   - MVVM architecture (Model-View-ViewModel)
   - Provider and Bloc for state management
   - Repository pattern for data access

2. **Backend (Node.js)**:
   - Express.js RESTful API
   - MongoDB database with Mongoose ODM
   - MVC architecture (Models, Controllers, Routes)
   - Middleware for error handling and authentication
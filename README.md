# Lazy Track

A production-ready Flutter mobile app for smart reminders and money tracking with Firebase integration.

## Features

- **Smart Scheduler & Reminder System**: Create, manage, and receive notifications for reminders with flexible scheduling (daily, weekly, monthly, yearly)
- **Money Tracking & Analytics**: Track income and expenses with customizable categories and interactive charts
- **Firebase Authentication**: Secure email/password authentication with social login support (Google/Apple)
- **Biometric Authentication**: Fingerprint/Face ID support for quick app access
- **Offline Support**: Local caching with automatic sync when online
- **Dark Mode**: System-aware theme switching
- **Real-time Updates**: Live data synchronization using Firestore streams

## Architecture

This app follows **Clean Architecture** principles with clear separation of concerns:

```
lib/
├── core/              # Core utilities, constants, themes, widgets
├── domain/            # Business logic (entities, use cases, repository interfaces)
├── data/              # Data layer (models, datasources, repositories)
├── presentation/      # UI layer (screens, widgets, providers)
└── services/          # Services (notifications, biometrics, analytics)
```

**State Management**: Riverpod  
**Backend**: Firebase (Auth, Firestore, FCM)  
**Local Storage**: Flutter Secure Storage (Keychain/EncryptedSharedPreferences)

## Prerequisites

- Flutter SDK (>=3.0.0)
- Dart SDK (comes with Flutter)
- Firebase account
- Android Studio / VS Code with Flutter extensions

## Setup Instructions

### 1. Clone and Install Dependencies

```bash
git clone <repository-url>
cd lazy_track
flutter pub get
```

### 2. Firebase Setup

#### Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project (or use existing)
3. Enable the following services:
   - **Authentication** (Email/Password, Google Sign-In, Apple Sign-In)
   - **Cloud Firestore** (create database in production mode initially)
   - **Cloud Messaging** (for push notifications)

#### Configure Android

1. In Firebase Console, go to Project Settings > Your apps
2. Add Android app with package name: `com.example.lazy_track`
3. Download `google-services.json`
4. Place it in `android/app/google-services.json`
5. Update `android/build.gradle`:
   ```gradle
   dependencies {
       classpath 'com.google.gms:google-services:4.4.0'
   }
   ```
6. Update `android/app/build.gradle`:
   ```gradle
   apply plugin: 'com.google.gms.google-services'
   ```

#### Configure iOS

1. In Firebase Console, add iOS app with bundle ID: `com.example.lazyTrack`
2. Download `GoogleService-Info.plist`
3. Place it in `ios/Runner/GoogleService-Info.plist`
4. Open `ios/Runner.xcworkspace` in Xcode
5. Add `GoogleService-Info.plist` to the Runner target

### 3. Environment Variables

1. Copy `.env.example` to `.env`:
   ```bash
   cp .env.example .env
   ```

2. Fill in your Firebase credentials in `.env`:
   ```
   FIREBASE_API_KEY=your_api_key_here
   FIREBASE_PROJECT_ID=your_project_id_here
   FIREBASE_APP_ID=your_app_id_here
   FIREBASE_MESSAGING_SENDER_ID=your_messaging_sender_id_here
   FIREBASE_AUTH_DOMAIN=your_project_id.firebaseapp.com
   FIREBASE_STORAGE_BUCKET=your_project_id.appspot.com
   ```

   **Note**: Get these values from Firebase Console > Project Settings > General > Your apps

### 4. Firestore Security Rules

1. In Firebase Console, go to Firestore Database > Rules
2. Copy the contents of `firestore.rules` and paste into the rules editor
3. Publish the rules

The security rules ensure:
- Users can only access their own data
- All operations require authentication
- Data validation for transactions and reminders

### 5. Platform-Specific Configuration

#### Android - Notifications & Biometrics

1. Update `android/app/src/main/AndroidManifest.xml`:
   ```xml
   <uses-permission android:name="android.permission.INTERNET"/>
   <uses-permission android:name="android.permission.USE_BIOMETRIC"/>
   <uses-permission android:name="android.permission.USE_FINGERPRINT"/>
   <uses-permission android:name="android.permission.SCHEDULE_EXACT_ALARM"/>
   <uses-permission android:name="android.permission.POST_NOTIFICATIONS"/>
   ```

2. For Android 13+, notification permissions are requested at runtime.

#### iOS - Notifications & Biometrics

1. Update `ios/Runner/Info.plist`:
   ```xml
   <key>NSFaceIDUsageDescription</key>
   <string>Use Face ID to unlock the app</string>
   <key>NSUserNotificationsUsageDescription</key>
   <string>We need to send you reminders</string>
   ```

2. Enable Push Notifications capability in Xcode:
   - Open `ios/Runner.xcworkspace`
   - Select Runner target > Signing & Capabilities
   - Add "Push Notifications" capability

### 6. Run the App

```bash
# Run on connected device/emulator
flutter run

# Run on specific platform
flutter run -d android
flutter run -d ios
```

## Project Structure

```
lib/
├── core/
│   ├── config/          # Firebase and app configuration
│   ├── constants/       # App constants and Firestore paths
│   ├── error/           # Exception and failure classes
│   ├── theme/           # App themes (light/dark)
│   ├── utils/           # Validators, formatters, utilities
│   └── widgets/         # Reusable widgets (loading, error, empty states)
├── domain/
│   ├── entities/        # Domain entities (User, Reminder, Transaction, Category)
│   ├── repositories/    # Repository interfaces
│   └── usecases/        # Business logic use cases
├── data/
│   ├── models/          # Data models with Firestore serialization
│   ├── datasources/     # Remote (Firestore) and local (cache, secure storage)
│   └── repositories/   # Repository implementations
├── presentation/
│   ├── providers/       # Riverpod providers for state management
│   └── screens/         # UI screens (auth, dashboard, reminders, transactions, settings)
└── services/
    ├── notification_service.dart    # Local notification scheduling
    ├── biometric_service.dart      # Biometric authentication
    └── analytics_service.dart      # Transaction analytics calculations
```

## Key Features Implementation

### Authentication

- Email/password authentication with validation
- Social login stubs (Google/Apple) - ready for implementation
- Secure token storage using Flutter Secure Storage
- Biometric authentication after initial login

### Reminders

- Create reminders with flexible scheduling
- Repeat options: none, daily, weekly, monthly, yearly
- Notification scheduling with "remind before" options
- Real-time updates via Firestore streams

### Money Tracking

- Income and expense tracking
- Customizable categories with icons
- Transaction filtering by date range, type, category
- Analytics with charts (income vs expense, category breakdown)

### Dashboard

- Unified home screen with reminders and money summaries
- Quick stats and upcoming reminders
- Navigation to full feature screens

## Building for Production

### Android

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Play Store)
flutter build appbundle --release
```

### iOS

```bash
# Build iOS app
flutter build ios --release

# Then open Xcode and archive for App Store
```

## Security Best Practices

1. **Never commit `.env` file** - It's in `.gitignore`
2. **Firestore Security Rules** - Always validate user ownership
3. **Secure Storage** - Sensitive data stored in Keychain/EncryptedSharedPreferences
4. **HTTPS Only** - All Firebase calls use HTTPS
5. **Input Validation** - Client-side and server-side validation

## Troubleshooting

### Firebase Initialization Error

- Verify `.env` file exists and contains all required variables
- Check that `google-services.json` (Android) and `GoogleService-Info.plist` (iOS) are in correct locations
- Ensure Firebase project has required services enabled

### Notification Permissions

- Android 13+: Request notification permission at runtime
- iOS: Ensure notification capability is enabled in Xcode

### Biometric Authentication Not Working

- Verify device supports biometrics
- Check platform-specific permissions are set
- Ensure secure storage is properly initialized

## Contributing

1. Follow Clean Architecture principles
2. Use Riverpod for state management
3. Write tests for use cases and repositories
4. Follow Flutter/Dart style guidelines

## License

[Your License Here]

## Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Firebase Documentation](https://firebase.google.com/docs)
- [Riverpod Documentation](https://riverpod.dev)
- [Clean Architecture Guide](https://blog.cleancoder.com/uncle-bob/2012/08/13/the-clean-architecture.html)

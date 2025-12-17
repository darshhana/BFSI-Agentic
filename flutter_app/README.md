# Tata Capital Loans - Flutter Mobile App

AI-Powered Personal Loan Sales Assistant Mobile Application

## 🚀 Getting Started

### Prerequisites

- **FVM (Flutter Version Management)** - Recommended for version management
  ```bash
  # Install FVM
  brew tap leoafarias/fvm && brew install fvm  # macOS/Linux
  # OR
  choco install fvm  # Windows
  # OR
  dart pub global activate fvm
  ```
- Flutter SDK (3.24.0 via FVM)
- Dart SDK (included with Flutter)
- Android Studio / VS Code
- Firebase account (optional, for Firestore and Storage)

### Installation

1. **Clone the repository**
   ```bash
   cd flutter_app
   ```

2. **Install Flutter version via FVM**
   ```bash
   fvm install
   fvm use
   ```

3. **Install dependencies**
   ```bash
   fvm flutter pub get
   ```

3. **Firebase Setup**
   
   a. Create a Firebase project at [Firebase Console](https://console.firebase.google.com/)
   
   b. Add Android app:
      - Package name: `com.tatacapital.loans` (or your package name)
      - Download `google-services.json`
      - Place it in `android/app/`
   
   c. Add iOS app (if needed):
      - Download `GoogleService-Info.plist`
      - Place it in `ios/Runner/`
   
   d. Enable Firestore Database:
      - Go to Firestore Database
      - Create database in test mode
   
   e. Enable Firebase Storage:
      - Go to Storage
      - Get started with default rules

4. **Configure API Base URL**
   
   Edit `lib/core/constants/app_constants.dart`:
   ```dart
   static const String baseUrl = 'YOUR_GCP_API_URL/api/v1';
   ```

5. **Run the app**
   ```bash
   fvm flutter run
   ```
   
   **Note**: Always use `fvm flutter` instead of `flutter` to ensure the correct version is used.

## 📱 Features

- ✅ Conversational AI chat interface
- ✅ Real-time loan application tracking
- ✅ File upload for salary slips
- ✅ Loan details and status display
- ✅ PDF sanction letter viewer
- ✅ GetX state management
- ✅ Firebase integration (Firestore & Storage)

## 🏗️ Project Structure

```
lib/
├── core/
│   ├── bindings/          # GetX bindings
│   ├── constants/         # App constants
│   ├── routes/            # App routes
│   ├── theme/             # App theme
│   └── utils/             # Helper functions
├── data/
│   ├── models/            # Data models
│   └── services/         # API & Firebase services
└── presentation/
    ├── controllers/       # GetX controllers
    ├── screens/           # UI screens
    └── widgets/           # Reusable widgets
```

## 🔧 Configuration

### Firebase Configuration

1. **Firestore Collections:**
   - `customers` - Customer data
   - `applications` - Loan applications
   - `chat_messages` - Chat history
   - `sessions` - Chat sessions

2. **Storage Buckets:**
   - `salary_slips/` - Uploaded salary slips
   - `sanction_letters/` - Generated sanction letters

### API Configuration

Update the base URL in `app_constants.dart` to point to your GCP backend.

## 📦 Dependencies

Key dependencies:
- **get**: State management
- **firebase_core, firebase_auth, cloud_firestore, firebase_storage**: Firebase services
- **dio**: HTTP client
- **file_picker**: File selection
- **pdfx**: PDF viewing

## 🚀 Building for Production

### Android APK

```bash
fvm flutter build apk --release
```

### Android App Bundle (for Play Store)

```bash
fvm flutter build appbundle --release
```

### iOS (requires Mac)

```bash
fvm flutter build ios --release
```

## 🔐 Firebase Security Rules

### Firestore Rules

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

### Storage Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /salary_slips/{fileName} {
      allow read, write: if request.auth != null;
    }
    match /sanction_letters/{fileName} {
      allow read: if true; // Public read for sanction letters
      allow write: if request.auth != null;
    }
  }
}
```

## 💰 Firebase Free Tier Limits

The app is designed to work within Firebase free tier limits:

- **Firestore**: 1 GB storage, 50K reads/day, 20K writes/day
- **Storage**: 5 GB storage, 1 GB/day downloads
- **Authentication**: Unlimited

For production, consider upgrading to Blaze plan (pay-as-you-go).

## 🐛 Troubleshooting

### Firebase not initialized
- Ensure `google-services.json` is in `android/app/`
- Run `fvm flutter clean` and `fvm flutter pub get`

### API connection errors
- Check base URL in `app_constants.dart`
- Verify GCP backend is running
- Check network connectivity

### File upload issues
- Check Firebase Storage rules
- Verify file size limits (10MB max)
- Ensure proper permissions

## 📝 Notes

- Default customer ID is set to `CUST001` for demo purposes
- Update `app_constants.dart` with your actual customer ID logic
- API base URL should point to your GCP Cloud Run service

## 🤝 Contributing

Follow Flutter and Dart style guidelines:
- Use `fvm flutter format .` to format code
- Use `fvm flutter analyze` to check for issues

## 📄 License

Created for BFSI Tata Capital Challenge


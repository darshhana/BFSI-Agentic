# Setup Guide - Tata Capital Loans App

## Step-by-Step Setup Instructions

### 1. Firebase Setup (Free Tier)

#### Create Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Add project"
3. Enter project name: `tata-capital-loans`
4. Disable Google Analytics (to stay in free tier)
5. Click "Create project"

#### Add Android App

1. In Firebase Console, click "Add app" → Android
2. Package name: `com.tatacapital.loans`
3. Download `google-services.json`
4. Place file in: `flutter_app/android/app/google-services.json`

#### Add iOS App (Optional)

1. Click "Add app" → iOS
2. Bundle ID: `com.tatacapital.loans`
3. Download `GoogleService-Info.plist`
4. Place file in: `flutter_app/ios/Runner/GoogleService-Info.plist`

#### Enable Firestore

1. Go to "Firestore Database" in Firebase Console
2. Click "Create database"
3. Start in **test mode** (for development)
4. Choose location (closest to your users)
5. Click "Enable"

#### Enable Storage

1. Go to "Storage" in Firebase Console
2. Click "Get started"
3. Start in **test mode**
4. Use same location as Firestore
5. Click "Done"

#### Set Security Rules (Important!)

**Firestore Rules:**
```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if true; // For development only
    }
  }
}
```

**Storage Rules:**
```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /{allPaths=**} {
      allow read, write: if true; // For development only
    }
  }
}
```

⚠️ **Note**: These rules allow all access. For production, implement proper authentication.

### 2. Flutter Setup with FVM

#### Install FVM (Flutter Version Management)

```bash
# macOS/Linux
brew tap leoafarias/fvm
brew install fvm

# Windows (Chocolatey)
choco install fvm

# Or using pub
dart pub global activate fvm
```

#### Install Flutter Version

```bash
cd flutter_app
fvm install
fvm use
```

#### Install Dependencies

```bash
fvm flutter pub get
```

#### Configure API URL

Edit `lib/core/constants/app_constants.dart`:

```dart
static const String baseUrl = 'https://your-gcp-api.run.app/api/v1';
```

Replace with your actual GCP backend URL.

### 3. Android Setup

#### Update build.gradle

The `android/app/build.gradle` is already configured. Just ensure:

1. `google-services.json` is in `android/app/`
2. `minSdkVersion` is 21 or higher
3. Run `flutter clean` and `flutter pub get`

### 4. Run the App

```bash
# For Android
fvm flutter run

# For specific device
fvm flutter devices
fvm flutter run -d <device-id>
```

### 5. Build APK

```bash
# Debug APK
fvm flutter build apk

# Release APK
fvm flutter build apk --release

# App Bundle (for Play Store)
fvm flutter build appbundle --release
```

## Firebase Free Tier Limits

✅ **What's Free:**
- Firestore: 1 GB storage, 50K reads/day, 20K writes/day
- Storage: 5 GB storage, 1 GB/day downloads
- Authentication: Unlimited
- Hosting: 10 GB storage, 360 MB/day transfer

⚠️ **Costs:**
- No charges for development/testing
- Production may need Blaze plan (pay-as-you-go)
- First $300 credit free on Blaze plan

## Troubleshooting

### Firebase Not Working

1. Check `google-services.json` is in correct location
2. Run `fvm flutter clean`
3. Run `fvm flutter pub get`
4. Rebuild: `fvm flutter run`

### API Connection Errors

1. Verify base URL in `app_constants.dart`
2. Check GCP backend is running
3. Test API with Postman/curl
4. Check network permissions in AndroidManifest.xml

### Build Errors

1. Run `fvm flutter doctor` to check setup
2. Run `fvm flutter clean`
3. Delete `pubspec.lock` and run `fvm flutter pub get`
4. Check Android SDK version (min 21)
5. Ensure FVM is installed: `fvm --version`

## Next Steps

1. ✅ Firebase setup complete
2. ✅ App runs successfully
3. ⏭️ Connect to GCP backend
4. ⏭️ Test all features
5. ⏭️ Build release APK

## Support

For issues:
1. Check Flutter documentation
2. Check Firebase documentation
3. Review error logs in console


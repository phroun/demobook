# DemoBook

A multi-platform address book app built with Flutter. Track your contacts with basic info plus fun ratings for friend level, enemy level, hotness, and DTF status.

## Features

- **Contact Management**: Add, edit, delete, and view contacts
- **Basic Info**: Name, email, phone, address, notes
- **Friend Rating**: 1-5 stars for how good of a friend they are
- **Enemy Rating**: 1-5 flames for how much they annoy you
- **Hotness Rating**: 1-10 scale with visual indicators
- **DTF Status**: Toggle and badge display
- **Search & Filter**: Search by name/email/phone, sort by any rating
- **Quick Actions**: Call, text, email directly from the app
- **Share**: Share contact info with others
- **Dark Mode**: Automatic system theme support

## Supported Platforms

- Android
- iOS
- Windows
- macOS
- Linux
- Web

## Getting Started

### Prerequisites

1. Install Flutter SDK (3.0.0 or higher):
   ```bash
   # macOS/Linux
   git clone https://github.com/flutter/flutter.git -b stable
   export PATH="$PATH:`pwd`/flutter/bin"

   # Or use your package manager
   brew install flutter  # macOS
   sudo snap install flutter --classic  # Linux
   ```

2. Verify installation:
   ```bash
   flutter doctor
   ```

### Installation

1. Clone this repository:
   ```bash
   git clone <repository-url>
   cd demobook
   ```

2. Install dependencies:
   ```bash
   flutter pub get
   ```

## Running the App

### Mobile (Android/iOS)

```bash
# List available devices
flutter devices

# Run on connected device or emulator
flutter run

# Run on specific device
flutter run -d <device-id>
```

### Desktop

```bash
# Windows
flutter run -d windows

# macOS
flutter run -d macos

# Linux
flutter run -d linux
```

### Web

```bash
flutter run -d chrome
```

## Building for Release

### Android APK
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (Play Store)
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

### iOS (requires macOS)
```bash
flutter build ios --release
# Then open in Xcode: open ios/Runner.xcworkspace
```

### Windows
```bash
flutter build windows --release
# Output: build/windows/runner/Release/
```

### macOS
```bash
flutter build macos --release
# Output: build/macos/Build/Products/Release/
```

### Linux
```bash
flutter build linux --release
# Output: build/linux/x64/release/bundle/
```

### Web
```bash
flutter build web --release
# Output: build/web/
# Deploy to any static hosting (Netlify, Vercel, GitHub Pages, etc.)
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── models/
│   └── contact.dart          # Contact data model
├── services/
│   └── database_service.dart # SQLite database operations
├── screens/
│   ├── contact_list_screen.dart   # Main list view
│   ├── contact_form_screen.dart   # Add/edit contact
│   └── contact_detail_screen.dart # View contact details
└── widgets/
    ├── star_rating.dart      # Friend/enemy star ratings
    ├── hotness_slider.dart   # Hotness rating slider
    ├── dtf_toggle.dart       # DTF toggle switch
    └── contact_card.dart     # Contact list item card
```

## Platform-Specific Setup

### Android
- Minimum SDK: 21 (Android 5.0)
- Generate keystore for release builds

### iOS
- Requires Xcode 14+
- Set up signing certificates in Xcode

### Windows
- Requires Visual Studio 2022 with "Desktop development with C++"

### macOS
- Requires Xcode 14+
- Enable required entitlements in `macos/Runner/*.entitlements`

### Linux
- Requires: clang, cmake, ninja-build, pkg-config, libgtk-3-dev

## Database

The app uses SQLite for local storage:
- **Mobile**: SQLite via `sqflite` package
- **Desktop**: SQLite via `sqflite_common_ffi` package

Data is stored locally on each device in the app's documents directory.

## License

MIT License - feel free to use this for learning!

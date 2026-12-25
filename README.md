# 🚖 Mansi Cab – User Application

Mansi Cab is a Flutter-based cab booking application designed to provide customers with a seamless, reliable, and convenient transportation experience. The application enables users to access cab services, manage their profiles, and manage their booking and trip-related activities through an intuitive interface.

The project is developed and maintained to ensure application stability, performance, scalability, and continuous feature improvements.

---

## 📱 Application Features

- 🔐 User Authentication & Login Management
- 👤 Customer Profile Management
- 🚖 Cab Booking & Ride Management
- 🔍 Vehicle Selection & Booking Details
- 📍 Trip & Booking Status Management
- 🔑 OTP-Based Trip Verification
- 💳 Payment & Booking-Related Management
- 📢 Notifications & Booking Updates
- 📱 Android & iOS Support

---

## 🏗️ Project Architecture

The application follows a structured and scalable Flutter architecture to maintain clean code, reusability, and easy maintenance.

```text
lib/
├── core/
│   ├── constants/
│   ├── network/
│   ├── services/
│   └── utils/
│
├── models/
│
├── repositories/
│
├── screens/
│
├── controllers/       // GetX Controllers
│
├── widgets/
│
├── routes/
│
├── bindings/
│
└── main.dart
```

### State Management & API Integration

- Flutter & Dart
- GetX – State Management and Navigation
- REST APIs – Backend Communication
- Shared Preferences – Local Data Storage
- Firebase – Push Notifications
- HTTP/API Services – Network Communication

---

## ⚙️ Getting Started

### Prerequisites

Before running the project, ensure the following tools are installed:

- Flutter SDK
- Dart SDK
- Android Studio / VS Code
- Xcode (for iOS development)
- CocoaPods (for iOS dependencies)

Verify Flutter installation:

```bash
flutter doctor
```

---

## 📥 Installation

Clone the repository:

```bash
git clone <GITHUB_REPOSITORY_URL>
cd mansi_cab
```

Install dependencies:

```bash
flutter pub get
```

---

## ▶️ Running the Application

### Development Environment

```bash
flutter run --flavor dev -t lib/main_dev.dart
```

### Production Environment

```bash
flutter run --flavor prod -t lib/main_prod.dart
```

---

## 📦 Build Commands

### Android APK

```bash
flutter build apk --flavor prod -t lib/main_prod.dart
```

### Android App Bundle (AAB)

```bash
flutter build appbundle --flavor prod -t lib/main_prod.dart
```

### iOS Development Build

```bash
flutter build ios --flavor dev -t lib/main_dev.dart
```

### iOS Production Build

```bash
flutter build ios --flavor prod -t lib/main_prod.dart
```

---

## 🔑 Android Keystore Management

### Generate Release Keystore

```bash
keytool -genkey -v \
-keystore mansi-cab-release-key.jks \
-keyalg RSA \
-keysize 2048 \
-validity 10000 \
-alias key0
```

### Generate Release SHA Fingerprints

```bash
keytool -list -v \
-keystore /path/to/mansi-cab-release-key.jks \
-alias key0
```

**Important:** Keep the release keystore, passwords, and signing credentials secure. Never commit these credentials to the Git repository.

---

## 🍎 iOS Configuration

### Open iOS Workspace

```bash
open ios/Runner.xcworkspace
```

### Install CocoaPods Dependencies

```bash
cd ios
pod install
cd ..
```

### Reinstall CocoaPods (if required)

```bash
cd ios

pod deintegrate
pod cache clean --all
rm -rf Pods Podfile.lock
pod install --repo-update

cd ..
```

---

## 🔥 Firebase Configuration

Verify the Firebase configuration bundled with the iOS production build:

```bash
plutil -p build/ios/iphoneos/Runner.app/GoogleService-Info.plist
```

Ensure the correct Firebase configuration is used for the respective development and production environments.

---

## 🧹 Code Formatting & Quality Checks

Run the following commands before committing changes:

### Format Dart Code

```bash
dart format .
```

### Analyze Flutter Code

```bash
flutter analyze
```

---

## 🤝 Git Workflow & Contribution Guidelines

Follow the standard Git workflow when implementing new features, fixing bugs, or maintaining the application.

### 1. Create a Feature Branch

```bash
git checkout -b feature/your-feature-name
```

### 2. Commit Changes

```bash
git add .
git commit -m "Implement your feature"
```

### 3. Push Changes

```bash
git push origin feature/your-feature-name
```

### 4. Create a Pull Request

Create a Pull Request after completing development and testing.

---

## 🛠️ Technology Stack

| Technology | Purpose |
|---|---|
| Flutter | Cross-platform application development |
| Dart | Programming language |
| GetX | State management and navigation |
| REST APIs | Backend integration |
| Firebase | Push notifications |
| Shared Preferences | Local storage |
| Android SDK | Android builds |
| Xcode | iOS builds |
| CocoaPods | iOS dependency management |

---

## 🔧 Development & Maintenance

The application is continuously maintained and enhanced to ensure:

- Implementation of new features and functionalities.
- Bug identification, fixing, and performance optimization.
- API integration and backend compatibility.
- Android and iOS compatibility updates.
- Application stability and security improvements.
- Production build generation and release management.
- Ongoing support and maintenance.

---

## 📄 Project Ownership & Client Details

**Project:** Mansi Cab – User Application

**Client:** Pravin

**Organization:** Mansi Cab Services

**Client Designation:** Manager

**Development & Maintenance:** Rajendra Fodase

**Email:** rajendrafodase61@gmail.com

**Project Type:** Mobile Application Development, Enhancement & Maintenance

---

## 📜 License

This project is proprietary and intended exclusively for Mansi Cab Services. Unauthorized distribution, modification, or commercial use is prohibited without prior permission from the project owner.

---

**Developed & Maintained by Rajendra Fodase**

*Mansi Cab Services – Reliable Rides, Better Experiences.*
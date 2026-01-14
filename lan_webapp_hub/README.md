# 📱 LAN WebApp Hub

A professional Flutter mobile app to access multiple local web applications over LAN.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Android](https://img.shields.io/badge/Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)

## ✨ Features

- 🌐 Access multiple local web apps via LAN IP
- 🎨 Modern Material 3 design with Ocean Blue theme
- 📊 Embedded Looker Studio dashboard
- 🔗 External link support (opens in browser)
- ⚡ WebView with caching for performance
- 🔄 Pull-to-refresh functionality
- ⚙️ Configurable IP address settings

## 📋 Configured Apps

| App | Port | Description |
|-----|------|-------------|
| Auto News AI | 8000 | AI-Powered News Generator |
| Chatbot AI | 8080 | AI Assistant Chatbot |
| Looker Studio | External | Analytics Dashboard (iframe) |
| IDX Financials | External | Admin Dashboard (new tab) |

## 🚀 Getting Started

### Prerequisites

- Flutter SDK 3.0+
- Android Studio with JBR (for APK build)
- Android device or emulator

### Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/YOUR_USERNAME/lan_webapp_hub.git
   cd lan_webapp_hub
   ```

2. Copy environment file:
   ```bash
   cp .env.example .env
   # Edit .env with your values
   ```

3. Install dependencies:
   ```bash
   flutter pub get
   ```

4. Run on Chrome (development):
   ```bash
   flutter run -d chrome
   ```

### Build APK

```bash
# Set JAVA_HOME (Windows)
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"

# Build release APK
flutter build apk --release
```

APK output: `build/app/outputs/flutter-apk/app-release.apk`

## ⚙️ Configuration

Edit `lib/config/app_config.dart` to:
- Change default IP address
- Add/remove web apps
- Configure external links

## 📁 Project Structure

```
lib/
├── config/           # App configuration
├── models/           # Data models
├── providers/        # State management
├── screens/          # UI screens
├── theme/            # App theming
└── widgets/          # Reusable widgets
```

## 📄 License

MIT License - feel free to use for personal or commercial projects.

## 👤 Author

Fiqri - [GitHub](https://github.com/YOUR_USERNAME)

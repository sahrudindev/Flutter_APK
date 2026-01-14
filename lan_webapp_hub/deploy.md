# 🚀 Panduan Deploy & Build - LAN WebApp Hub

## 📋 Prerequisites

1. **Flutter SDK** terinstall di `C:\Users\fiqri\ContrakAPI\flutter`
2. **Android Studio** terinstall dengan JBR (Java)
3. **JAVA_HOME** harus di-set sebelum build

## 🔧 Setup Environment

### Set JAVA_HOME (Wajib sebelum build APK)
```powershell
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
```

---

## 📱 Build APK Release

### 1. Clean build (opsional, jika ada error)
```powershell
cd c:\Users\fiqri\ContrakAPI\lan_webapp_hub
C:\Users\fiqri\ContrakAPI\flutter\bin\flutter.bat clean
```

### 2. Install dependencies
```powershell
C:\Users\fiqri\ContrakAPI\flutter\bin\flutter.bat pub get
```

### 3. Build APK Release
```powershell
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
C:\Users\fiqri\ContrakAPI\flutter\bin\flutter.bat build apk --release
```

### 4. Lokasi APK
```
c:\Users\fiqri\ContrakAPI\lan_webapp_hub\build\app\outputs\flutter-apk\app-release.apk
```

---

## 🌐 Run di Web (Development)

```powershell
cd c:\Users\fiqri\ContrakAPI\lan_webapp_hub
C:\Users\fiqri\ContrakAPI\flutter\bin\flutter.bat run -d chrome
```

**Hot Restart:** Tekan `R` di terminal
**Quit:** Tekan `q` di terminal

---

## 📲 Install APK di Android

1. Transfer `app-release.apk` ke HP Android
2. Buka File Manager → cari file APK
3. Tap untuk install
4. Jika diminta, enable "Install from Unknown Sources"

---

## ⚙️ Konfigurasi WebApps

Edit file: `lib/config/app_config.dart`

```dart
static const String defaultIpAddress = '192.168.10.84';

static const List<WebApp> webApps = [
  WebApp(
    id: 'auto_news_ai',
    name: 'Auto News AI',
    port: 8000,
    ...
  ),
  // Tambahkan app lain di sini
];
```

---

## 🔗 WebApps Saat Ini

| App | Port/URL | Jenis |
|-----|----------|-------|
| Auto News AI | :8000 | Local (iframe) |
| Chatbot AI | :8080 | Local (iframe) |
| Looker Studio | embed URL | External (iframe) |
| IDX Financials | admin.idxfinancials.com | External (new tab) |
| AbsenApp | Native Flutter | Attendance Dashboard |

---

## 📋 AbsenApp - Attendance Dashboard

### Konfigurasi Google Sheets API
Edit file: `lib/absen_app/services/attendance_api.dart`

```dart
static const String apiUrl = 'YOUR_GOOGLE_APPS_SCRIPT_URL';
```

### Struktur Google Sheets
- Setiap sheet = 1 karyawan (nama sheet = nama karyawan)
- Kolom yang didukung:
  - `Tanggal` / `Date` - Format: YYYY-MM-DD atau DD/MM/YYYY
  - `Jam Masuk` / `Check In`
  - `Jam Keluar` / `Check Out`
  - `Keterangan` / `Remarks` - Cuti, Sakit, Alpha

### Fallback Mock Data
Jika API gagal, AbsenApp akan menampilkan data sample otomatis.

---

## 🐛 Troubleshooting

### JAVA_HOME not set
```powershell
$env:JAVA_HOME = "C:\Program Files\Android\Android Studio\jbr"
```

### Gradle build failed
```powershell
C:\Users\fiqri\ContrakAPI\flutter\bin\flutter.bat clean
C:\Users\fiqri\ContrakAPI\flutter\bin\flutter.bat pub get
```

### ic_launcher not found
Pastikan folder `android/app/src/main/res/mipmap-*` ada dan berisi `ic_launcher.xml`

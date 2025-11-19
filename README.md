# Personal Notes App

[![Flutter](https://img.shields.io/badge/Flutter-3.0+-02569B?style=for-the-badge&logo=flutter)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?style=for-the-badge&logo=dart)](https://dart.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge)](https://opensource.org/licenses/MIT)
[![Platform](https://img.shields.io/badge/Platform-Android%20%7C%20iOS%20%7C%20Web-green.svg?style=for-the-badge)](https://flutter.dev/)

Aplikasi catatan pribadi yang dibangun dengan Flutter menggunakan arsitektur Clean Architecture dan penyimpanan lokal SQLite. Aplikasi ini memungkinkan pengguna untuk membuat, mengelola, dan menyimpan catatan secara offline dengan fitur autentikasi pengguna dan tema yang dapat disesuaikan.

## 📱 Demo & Screenshot

*(Tambahkan screenshot aplikasi di sini)*

### Fitur Utama

- **🔐 Autentikasi Pengguna**: Sistem login dan registrasi untuk mengamankan catatan pribadi dengan validasi input yang ketat.
- **📝 Manajemen Catatan**: Operasi CRUD (Create, Read, Update, Delete) untuk catatan dengan pencarian dan penyaringan.
- **💾 Penyimpanan Lokal**: Menggunakan SQLite untuk penyimpanan data offline yang persistent, aman, dan cepat dengan dukungan transaksi.
- **🎨 Tema Dinamis**: Dukungan mode terang dan gelap dengan pengaturan yang dapat disesuaikan dan animasi transisi yang smooth.
- **🏗️ Arsitektur Bersih**: Kode yang terorganisir dengan pemisahan ketat lapisan domain, data, dan presentasi untuk maintainability tinggi.
- **📱 UI Responsif**: Antarmuka pengguna yang modern dan intuitif menggunakan Material Design 3 dengan dukungan multi-platform.
- **🔍 Pencarian & Filter**: Fitur pencarian real-time dan filter berdasarkan tanggal, kategori, atau status.
- **☁️ Backup & Sync**: Opsi backup data ke cloud (fitur premium) dan sinkronisasi antar perangkat.
- **🌐 Multi-language**: Dukungan internationalization untuk bahasa Indonesia dan Inggris.
- **🛡️ Keamanan**: Enkripsi data sensitif dan proteksi terhadap unauthorized access.

## Teknologi yang Digunakan

Aplikasi ini dibangun menggunakan teknologi-teknologi modern untuk memastikan performa, skalabilitas, dan pengalaman pengguna yang optimal. Berikut adalah detail tech stack yang digunakan:

### Framework dan Bahasa Pemrograman
- **Flutter**: Framework UI open-source dari Google untuk membangun aplikasi native yang indah dan performa tinggi di iOS, Android, dan web dari satu codebase. Dipilih karena kemampuan lintas platform, hot reload untuk development yang cepat, dan ekosistem widget yang kaya.
- **Dart**: Bahasa pemrograman yang dikembangkan oleh Google, digunakan sebagai bahasa utama Flutter. Mendukung asynchronous programming dengan async/await, strong typing, dan garbage collection otomatis.

### Database dan Penyimpanan
- **SQLite**: Database relasional embedded yang ringan dan tidak memerlukan server terpisah. Digunakan untuk penyimpanan data lokal yang persistent, aman, dan cepat. Mendukung transaksi ACID dan query SQL standar.
- **Shared Preferences**: Plugin Flutter untuk penyimpanan key-value sederhana, digunakan untuk menyimpan preferensi pengguna seperti pengaturan tema dan data sesi.

### State Management
- **Riverpod**: Library state management yang lebih advanced dari Provider. Dipilih karena kemampuan dependency injection yang powerful, testability yang tinggi, dan dukungan untuk state yang kompleks tanpa boilerplate code. Menggunakan pattern provider untuk mengelola state aplikasi secara reaktif.

### Navigasi dan Routing
- **Go Router**: Package routing yang deklaratif dan type-safe untuk Flutter. Memungkinkan navigasi yang mudah dengan deep linking, nested routes, dan parameter passing yang aman. Lebih fleksibel dibandingkan Navigator bawaan Flutter.

### Code Generation dan Serialization
- **Freezed**: Code generator untuk membuat model data immutable dengan pattern matching dan copyWith methods. Mengurangi boilerplate code dan memastikan data safety dengan immutability.
- **JSON Serializable**: Plugin untuk generate code serialization/deserialization JSON secara otomatis. Digunakan untuk mengkonversi objek Dart ke JSON dan sebaliknya dengan mudah.

### Dependency Injection
- **Get It**: Service locator sederhana untuk dependency injection. Memungkinkan registrasi dan resolusi dependencies secara runtime, memfasilitasi testing dan modularitas kode.

### Functional Programming dan Error Handling
- **Dartz**: Library untuk functional programming di Dart, menyediakan Either untuk error handling yang type-safe. Menggunakan pattern Either<Failure, Success> untuk menangani operasi yang bisa gagal tanpa exception throwing.

### UI dan Utilities
- **Intl**: Package untuk internationalization dan localization, mendukung format tanggal, angka, dan pesan dalam berbagai bahasa.
- **Path Provider**: Plugin untuk mendapatkan path direktori sistem (documents, cache, dll.) untuk penyimpanan file.
- **Path**: Package untuk manipulasi path file yang cross-platform.

### Development Tools
- **Build Runner**: Tool untuk menjalankan code generators seperti Freezed dan JSON Serializable.
- **Flutter Lints**: Kumpulan aturan linting untuk menjaga kode berkualitas tinggi.
- **Integration Test**: Framework untuk menulis dan menjalankan integration tests end-to-end.

## Arsitektur Aplikasi

Aplikasi ini mengikuti prinsip **Clean Architecture** dengan struktur sebagai berikut:

```
lib/
├── core/           # Lapisan inti (error handling, utilities)
├── domain/         # Business logic (entities, repositories, use cases)
├── data/           # Lapisan data (repositories implementation, datasources)
├── presentation/  # Lapisan presentasi (providers, widgets)
├── views/          # Lapisan UI (screens)
├── injection/      # Dependency injection setup
└── utils/          # Utilities dan konstanta
```

### Lapisan Domain
- **Entities**: Model data seperti `User` dan `Note`.
- **Repositories**: Interface untuk operasi data.
- **Use Cases**: Business logic yang spesifik.

### Lapisan Data
- **Repositories Implementation**: Implementasi konkret dari repository interfaces.
- **Data Sources**: Sumber data lokal (SQLite) dan remote (jika diperlukan).

### Lapisan Presentasi
- **Providers**: State management menggunakan Riverpod.
- **Widgets**: Komponen UI yang reusable.

## 💻 Persyaratan Sistem

### Minimum Requirements
- **Operating System**: Windows 10+, macOS 10.14+, Linux (Ubuntu 18.04+)
- **Flutter SDK**: >= 3.0.0
- **Dart SDK**: >= 3.0.0
- **RAM**: Minimum 4GB (recommended 8GB+)
- **Storage**: 2GB free space untuk Flutter SDK dan project
- **IDE**: Android Studio / IntelliJ IDEA / VS Code dengan Flutter extension

### Development Environment
- **Android Development**: Android Studio dengan Android SDK API 21+
- **iOS Development**: macOS dengan Xcode 12+ dan iOS Simulator
- **Web Development**: Chrome browser untuk debugging

## 🚀 Instalasi dan Setup

### 1. Persiapan Environment

**Install Flutter SDK:**
```bash
# Download Flutter SDK dari https://flutter.dev/docs/get-started/install
# Extract ke direktori pilihan, misalnya: C:\flutter (Windows) atau ~/flutter (macOS/Linux)

# Tambahkan Flutter ke PATH
export PATH="$PATH:`pwd`/flutter/bin"

# Verifikasi instalasi
flutter doctor
```

**Setup IDE:**
- Install VS Code atau Android Studio
- Install Flutter dan Dart extensions/plugins
- Configure Android SDK (untuk Android development)

### 2. Clone dan Setup Project

```bash
# Clone repository
git clone https://github.com/username/personal-notes-app.git
cd personal-notes-app

# Install dependencies
flutter pub get

# Generate code (Freezed, JSON Serializable)
flutter pub run build_runner build --delete-conflicting-outputs

# Verifikasi setup
flutter doctor
```

### 3. Konfigurasi Platform-Specific

**Android Setup:**
```bash
# Accept Android licenses
flutter doctor --android-licenses

# Jika ada masalah dengan Gradle, clean dan rebuild
flutter clean
flutter pub get
```

**iOS Setup (macOS only):**
```bash
# Install CocoaPods (jika belum ada)
sudo gem install cocoapods

# Setup iOS dependencies
cd ios
pod install
cd ..
```

### 4. Menjalankan Aplikasi

**Development Mode:**
```bash
# Jalankan di connected device/emulator
flutter run

# Jalankan di browser (web)
flutter run -d chrome

# Jalankan di iOS simulator (macOS)
flutter run -d simulator
```

**Debug Mode dengan Hot Reload:**
- Tekan `r` di terminal untuk hot reload
- Tekan `R` untuk hot restart
- Tekan `q` untuk quit

### 5. Build untuk Production

**Android APK:**
```bash
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

**Android App Bundle (recommended):**
```bash
flutter build appbundle --release
# Output: build/app/outputs/bundle/release/app-release.aab
```

**iOS (macOS only):**
```bash
flutter build ios --release
# Build menggunakan Xcode untuk distribution
```

**Web:**
```bash
flutter build web --release
# Output: build/web/
```

## Penggunaan

1. **Registrasi**: Buat akun baru atau login jika sudah memiliki akun.
2. **Buat Catatan**: Tekan tombol "+" untuk menambahkan catatan baru.
3. **Kelola Catatan**: Edit atau hapus catatan dengan menggeser atau menekan ikon yang sesuai.
4. **Pengaturan**: Akses menu pengaturan untuk mengubah tema dan preferensi lainnya.

## Testing

Jalankan unit tests dan widget tests:

```bash
flutter test
```

Untuk integration tests:

```bash
flutter test integration_test
```

## Build untuk Production

### Android APK
```bash
flutter build apk --release
```

### iOS (dari macOS)
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## Kontribusi

1. Fork repository ini
2. Buat branch fitur baru (`git checkout -b feature/AmazingFeature`)
3. Commit perubahan (`git commit -m 'Add some AmazingFeature'`)
4. Push ke branch (`git push origin feature/AmazingFeature`)
5. Buat Pull Request

## Lisensi

Proyek ini menggunakan lisensi MIT. Lihat file `LICENSE` untuk detail lebih lanjut.


**Catatan**: Aplikasi ini masih dalam pengembangan aktif. Fitur-fitur baru akan ditambahkan secara bertahap.

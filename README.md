# 🎯 Attendance & Todo App (Firebase)

Ini adalah aplikasi Flutter lintas platform (mendukung Android, iOS, Web, macOS, Windows, dan Linux) yang menggabungkan fungsionalitas absensi (validasi wajah) dengan daftar tugas (Todo list) yang *real-time* dan didukung penuh oleh Firebase.

## ✨ Fitur Utama

* **Validasi Wajah (Absensi):** Menggunakan Google ML Kit, aplikasi akan memastikan wajah terdeteksi oleh kamera sebelum mengizinkan pengguna melanjutkan ke layar login.
* **Autentikasi Pengguna:** Sistem registrasi dan login yang aman menggunakan **Firebase Authentication** (Email/Password).
* **Manajemen Tugas (CRUD Lengkap):**
    * **Create:** Tambah tugas baru dengan mudah ke **Cloud Firestore**.
    * **Read:** Tampilkan daftar tugas secara *real-time*. Perubahan di database akan langsung terlihat di aplikasi.
    * **Update:** Edit teks tugas yang ada dan tandai tugas sebagai selesai (lengkap dengan UI coretan).
    * **Delete:** Hapus tugas dari daftar Anda.
* **Pencarian Real-time:** Filter daftar tugas Anda secara dinamis untuk menemukan apa yang Anda cari dengan cepat.
* **Lintas Platform:** Satu basis kode (*codebase*) yang dirancang untuk berjalan mulus di 6 platform: Android, iOS, Web, macOS, Windows, dan Linux.

## 🛠️ Tumpukan Teknologi (Tech Stack)

* **Framework:** Flutter
* **Backend & Database:** Firebase (Authentication, Cloud Firestore)
* **Machine Learning:** Google ML Kit (Face Detection)
* **Perangkat Keras:** `camera` (Plugin Flutter untuk akses kamera)
* **Manajemen Status:** `StreamBuilder` & `StatefulWidget`

## 🚀 Memulai (Getting Started)

Untuk menjalankan proyek ini di lingkungan lokal Anda, ikuti langkah-langkah berikut:

### Prasyarat

* Pastikan Anda telah menginstal [Flutter SDK](https://flutter.dev/docs/get-started/install).
* Anda memerlukan akun [Firebase](https://firebase.google.com/) untuk membuat proyek backend.

### 1. Klon Repositori

```bash
git clone [URL_REPOSITORI_ANDA_DI_SINI]
cd attendance_app
```

### 2. Instal Dependensi

Jalankan perintah berikut untuk mengunduh semua paket yang diperlukan.

```bash
flutter pub get
```

### 3. Konfigurasi Firebase

Ini adalah langkah paling penting. Proyek ini tidak akan berjalan tanpa konfigurasi Firebase yang benar.

1.  Buat proyek baru di [Firebase Console](https://console.firebase.google.com/).
2.  Tambahkan aplikasi untuk setiap platform yang ingin Anda dukung (iOS, Android, Web, dll.).
3.  **Ganti file konfigurasi yang ada** dengan file konfigurasi *Anda sendiri* yang diunduh dari Firebase Console:
    * **iOS**: Ganti `ios/Runner/GoogleService-Info.plist`
    * **macOS**: Ganti `macos/Runner/GoogleService-Info.plist`
    * **Web/Windows**: Cara terbaik adalah menggunakan FlutterFire CLI untuk mengonfigurasi ulang `lib/firebase_options.dart`.
        ```bash
        # Instal CLI jika belum
        dart pub global activate flutterfire_cli
        
        # Konfigurasi proyek Anda
        flutterfire configure
        ```
    * **Android**: Ikuti petunjuk FlutterFire CLI untuk menempatkan `google-services.json` Anda.
4.  Di Firebase Console, aktifkan layanan berikut:
    * **Authentication**: Aktifkan *provider* **Email/Password**.
    * **Cloud Firestore**: Buat database (mulai dalam mode Uji untuk pengembangan).

### 4. Jalankan Aplikasi

Setelah konfigurasi selesai, Anda dapat menjalankan aplikasi.

```bash
# Pilih device Anda (ganti 'chrome' dengan 'macos', 'windows', atau ID emulator Anda)
flutter run -d chrome
```

## 📂 Struktur Proyek

Berikut adalah gambaran singkat tentang file-file penting dalam proyek ini:

```
lib/
├── auth/
│   ├── loginscreen.dart    # UI dan logika untuk login pengguna
│   └── registerscreen.dart # UI dan logika untuk registrasi pengguna baru
├── screens/
│   ├── camera_screen.dart  # Layar deteksi wajah (absensi) sebelum login
│   └── home_screen.dart    # Layar utama yang menampilkan daftar todo (CRUD)
├── firebase_options.dart   # File konfigurasi Firebase (dihasilkan oleh FlutterFire)
└── main.dart               # Titik masuk aplikasi. Mengelola alur (Kamera -> Auth -> Home)
```

## 🤝 Berkontribusi

Kontribusi sangat kami hargai! Jika Anda menemukan bug atau memiliki ide untuk fitur baru, silakan:
1.  *Fork* repositori ini.
2.  Buat *branch* fitur baru (`git checkout -b fitur/fitur-keren`).
3.  *Commit* perubahan Anda (`git commit -m 'Menambahkan fitur keren'`).
4.  *Push* ke *branch* Anda (`git push origin fitur/fitur-keren`).
5.  Buka *Pull Request*.

## 📄 Lisensi

Proyek ini dilisensikan di bawah [NAMA_LISENSI_ANDA, misal: MIT License].

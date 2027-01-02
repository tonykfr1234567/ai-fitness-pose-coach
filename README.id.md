<p align="center">
  <strong>Mulai cepat Android APK &amp; Windows:</strong> Unduh APK bertanda tangan <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4,00 MB) untuk Android, atau ekstrak <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">Windows ZIP</a> lalu klik ganda <code>INSTALL.bat</code> (<a href="#quick-start">panduan</a>).<br>
  <strong>Instalasi lama:</strong> Pembaruan GitHub <em>tidak</em> otomatis memperbarui folder lokal atau APK Anda — jalankan <code>installer\UPDATE_FROM_REPO.bat</code> atau unduh <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Release</a> terbaru.
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.zh-TW.md">繁體中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a>
  <br>
  <a href="README.de.md">Deutsch</a> ·
  <a href="README.es.md">Español</a> ·
  <a href="README.fr.md">Français</a> ·
  <a href="README.pt-BR.md">Português (Brasil)</a> ·
  <a href="README.vi.md">Tiếng Việt</a> ·
  <strong>Bahasa Indonesia</strong> ·
  <a href="README.it.md">Italiano</a>
</p>

<p align="center">
  <img src="assets/app-icon.png" alt="AI Fitness Pose Coach v2 Icon" width="112" style="border-radius: 24px;" />
</p>

<h1 align="center">AI Fitness Pose Coach v2</h1>

<p align="center">
  <strong>Resep set latihan, pratinjau fisik offline, koreksi postur MediaPipe 33 titik dengan One-Euro Filter & verifikasi 3 sisi pasca-latihan — HTTPS PWA + Android APK bertanda tangan.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Unduh%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/HTTPS%20PWA-Buka%20Sekarang-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">Mulai Cepat</a> ·
  <a href="#operation-guide">Panduan Bernomor</a> ·
  <a href="#workflow">Alur Kerja</a> ·
  <a href="#benchmarks">Benchmark</a> ·
  <a href="#verified-results">Hasil Uji</a> ·
  <a href="#faq">FAQ</a> ·
  <a href="#star-history">Star History</a>
</p>

<p align="center">
  <img src="assets/hero-banner.png" alt="AI Fitness Pose Coach v2 Hero Banner" width="880" />
</p>

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1
```

> **iOS Installation (v2.1.0)**: Download the unsigned native [`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa) (3.95 MB, SHA-256 `80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`) to sideload onto iPhone without a Mac using free Windows **Sideloadly / AltStore** with your personal Apple ID, or open the HTTPS PWA in **iPhone Safari** and tap *Share → Add to Home Screen* in 3 seconds.

---

## Keunggulan Utama & Metrik Terukur

- **Resep 4 Tingkat & Kunci Set Standar (6 Kategori Alat, 9 Latihan, 4/8/12 Minggu)**: Menghitung BMI, RPE (5–9,5), dan 1RM (55%–92%) lengkap dengan peta otot SVG interaktif dan cincin aktivitas.
- **Simulasi Fisik Offline Tanpa Unggah Foto (Mesh Bilinear Lokal `36×48`, Biaya 0)**: Bandingkan Sebelum/Sesudah dengan slider langsung di perangkat; mode Gemini API opsional otomatis kembali offline bila jaringan putus.
- **Rangka MediaPipe 33 Titik + One-Euro Filter (Hanya hitung rep dengan postur `>= 70%`)**: Pemilihan sisi terbaik otomatis, penghitung histeresis 5 tahap (`10°` / `650ms`), Sparkline sudut 60 frame & Tempo Bar (`57.1% + 14.3% + 28.6% = 100.0%`).
- **Check-in Ghost Overlay + Kartu PNG 3 Sisi + Ekspor CSV/PDF (Persentase komplementer = `100.0%`)**: Menyelaraskan siluet hari pertama, menampilkan grafik berat target vs aktual, dan menyimpan 100% lokal di `IndexedDB`.

> **Penafian Non-Medis**: Aplikasi open-source ini hanya untuk panduan latihan mandiri dan bukan saran medis atau fisioterapi.

---

<a id="quick-start"></a>
## Mulai Cepat

### Android APK (v2.1.0)
1. Unduh APK bertanda tangan: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4,00 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Pasang di Android (izinkan «Instal aplikasi tak dikenal») lalu izinkan kamera. File PNG & CSV otomatis tersimpan di folder `Downloads`.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
Buka langsung tanpa instalasi: [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (Safari iOS / Chrome Android → «Tambahkan ke Layar Utama»).

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
Ekstrak ZIP dan klik ganda **`INSTALL.bat`** — otomatis mengecek/memasang Python 3.12 dan membuka `http://localhost:8765/`.

---

<a id="operation-guide"></a>
## Panduan Visual Bernomor Cara Menggunakan Aplikasi

### Langkah 1: Data Tubuh, Peta Otot Target & Kunci Set

![Langkah 1: Data Tubuh, Peta Otot Target & Kunci Set](assets/screenshots/guide-op-step1.png)

Masukkan tinggi, berat, durasi, dan intensitas; lihat otot target menyala lalu kunci set standar.

### Langkah 2: Foto Dasar & Slider Simulasi Fisik Offline

![Langkah 2: Foto Dasar & Slider Simulasi Fisik Offline](assets/screenshots/guide-op-step2.png)

Ambil/unggah foto (atau potret demo) lalu geser slider Sebelum/Sesudah secara lokal.

### Langkah 3: Deteksi Alat, Rangka 33 Titik & Grafik Sparkline

![Langkah 3: Deteksi Alat, Rangka 33 Titik & Grafik Sparkline](assets/screenshots/guide-op-step3.png)

Pindai atau pilih alat, jalankan kamera atau demo, dan capai akurasi postur >= 70% agar rep terhitung.

### Langkah 4: Foto Ghost Overlay, Berat Badan & Ekspor PNG/CSV/PDF

![Langkah 4: Foto Ghost Overlay, Berat Badan & Ekspor PNG/CSV/PDF](assets/screenshots/guide-op-step4.png)

Sejajarkan siluet dasar, catat berat hari ini, dan unduh kartu PNG 1200px, CSV, atau laporan PDF.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Antarmuka Seluler Satu Tangan (440 × 956 @3x, 0 px overflow horizontal, bilah tab bawah tetap)" width="320" /><br>
  <em>Antarmuka Seluler Satu Tangan (440 × 956 @3x, 0 px overflow horizontal, bilah tab bawah tetap)</em>
</p>

---

<a id="workflow"></a>
## Alur Kerja & Arsitektur

```mermaid
flowchart LR
    A["1. Prescription & Locked Sets"] --> B["2. Baseline & 36x48 Physique Preview"]
    B --> C["3. Equipment + 33-Pt One-Euro Skeleton"]
    C --> G{"Form >= 70%?"}
    G -- "No" --> F["Live Angle & Voice Cue"] --> C
    G -- "Yes" --> R["Valid Rep +1 & Rest Timer"] --> D["4. Ghost Overlay + PNG/CSV/PDF"]
    D --> S[("Local IndexedDB & Android Downloads")]
```

![Workflow Diagram](assets/workflow-diagram.svg)

---

<a id="benchmarks"></a>
## Referensi GitHub & Optimasi v2

v2 mengadaptasi pola terbaik dari 12 proyek open-source terkemuka (`mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction`).

---

<a id="verified-results"></a>
## Hasil Pengujian Terverifikasi (2027-01-01)

Diuji di Chromium headless (`1440×900` & `440×956`): **0 error**, **`overflowPx = 0`**, seluruh 10 pasang persentase komplementer tepat **`100.0%`**; APK lolos `apksigner verify` (v1+v2+v3 PASS) dengan 12/12 aset web cocok SHA-256.

---

<a id="faq"></a>
## Pertanyaan Umum (FAQ)

**Q: Bagaimana cara memperbarui versi yang sudah terpasang?**  
Di Windows jalankan `installer\UPDATE_FROM_REPO.bat`; di Android unduh APK terbaru dari GitHub Releases.

**Q: Mengapa repetisi tidak bertambah?**  
Berdiri `1,5–2 m` agar seluruh tubuh masuk kamera, pilih alat yang sesuai, dan penuhi skor postur `>= 70%`.

**Q: Apakah foto tubuh diunggah ke server?**  
Tidak. Semua foto dan data berat disimpan 100% lokal di `IndexedDB`.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

Dirilis di bawah [MIT License](LICENSE). Lihat juga [README.md](README.md) dan [CHANGELOG.md](CHANGELOG.md).

<p align="center">
  <strong>Dual-Platform Mobile &amp; Windows Quick Start (v2.1.0):</strong> Download signed Android <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4.26 MB), iOS unsigned <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><code>AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa</code></a> (3.95 MB, Mac-free install via Sideloadly/AltStore), or open the <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/">Live HTTPS PWA</a> on iPhone Safari in 3 seconds (<a href="#quick-start">setup guide</a>).<br>
  <strong>Existing installation:</strong> Pushing updates to GitHub does <em>not</em> auto-update an already installed local folder or mobile app — run <code>installer\UPDATE_FROM_REPO.bat</code> or install the latest <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Release</a> (<a href="#faq">update FAQ</a>).
</p>

<p align="center">
  <strong>English</strong> ·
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
  <a href="README.id.md">Bahasa Indonesia</a> ·
  <a href="README.it.md">Italiano</a>
</p>

<p align="center">
  <img src="assets/app-icon.png" alt="AI Fitness Pose Coach v2 Icon" width="112" style="border-radius: 24px;" />
</p>

<h1 align="center">AI Fitness Pose Coach v2.1</h1>

<p align="center">
  <strong>3-second quick-start AI posture coach with real-time automatic exercise detection, 3D oblique-angle MediaPipe 33-point coaching, photorealistic physique preview, tactile Bento light/dark UI &amp; Google profile backup — available as signed Android APK, native iOS IPA &amp; HTTPS PWA.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Download%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Download Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20Download%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/iPhone%20Safari%20%2F%20Web-3s%20HTTPS%20PWA-f97316?style=for-the-badge&logo=safari&logoColor=white" alt="Launch Live HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20IPA%20%26%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose%20Engine-MediaPipe%2033--Point%203D%20%2B%20Auto--Detect-0891b2?style=flat-square" alt="Pose Engine" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20On--Device%20IndexedDB%20%2B%20Google%20Backup-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT License" />
</p>

<p align="center">
  <a href="#quick-start">Quick Start</a> ·
  <a href="#step-by-step-app-operation-guide">Annotated Operation Guide</a> ·
  <a href="#workflow--architecture">Workflow</a> ·
  <a href="#github-benchmarks--v2-optimizations">Benchmarks &amp; v2 Upgrades</a> ·
  <a href="#features">Features</a> ·
  <a href="#verified-test-results">Verified Results</a> ·
  <a href="#faq">FAQ</a> ·
  <a href="#project-files">Files</a> ·
  <a href="#star-history">Star History</a>
</p>

<p align="center">
  <img src="assets/hero-banner.png" alt="AI Fitness Pose Coach v2 OLED Hero Banner" width="880" />
</p>

<p align="center">
  <img src="assets/screenshots/real-demo-03c-wrong-vs-correct.png" alt="Real-time Camera Posture Error Alert vs. Corrected Standard Rep (+1) — AI-Generated Virtual Demo Subject with MediaPipe 33-Point Skeleton" width="900" />
</p>

<p align="center">
  <em><strong>Live Camera Posture Detection Demo</strong> (AI-generated virtual demo subject, 100% on-device MediaPipe 33-point skeleton + 3D oblique-angle calibration): detects shallow hunched squat (<code>121°</code>, <code>60.5%</code> form → red alert + voice cue + invalid rep) vs. corrected parallel squat (<code>86°–88°</code>, <code>98.5%</code> form → emerald green + valid rep <code>+1</code>). Full step-by-step walkthrough: <a href="實操圖文說明書_真人示範版.md"><code>實操圖文說明書_真人示範版.md</code></a>.</em>
</p>

```powershell
# Windows one-command verification & local launch (Python 3 standard library only, zero pip/npm packages)
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1
```

---

## Why This App Exists (Key Metrics & Cause → Action → Result)

**AI Fitness Pose Coach v2** is a privacy-first **Progressive Web App (PWA)** and signed **Android APK** built for solo lifters who want real form accountability without uploading body photos to unknown servers.

- **4-Tier Quantified Training Prescription & Locked Sets (`6` Equipment Categories, `9` Exercises, `4 / 8 / 12`-Week Cycles)**:
  - **Cause**: Guessing sets, reps, and weights in the gym leads either to stalled progress or overuse injuries.
  - **Action**: Automatically calculates **Body Mass Index (BMI)**, maps **Rating of Perceived Exertion (RPE 5–9.5)** and **One-Repetition Maximum (`55%–92%` 1RM)** targets, and lets you lock exact `Sets × Reps` with target muscle highlighting before lifting.
  - **Result**: Every session starts with clear numbers — target load (kg), rest timer, estimated calorie burn, and weekly weight trajectory.
- **Zero-Upload Pre-Workout Physique Preview (`36×48` Bilinear Mesh Offline Engine, `0` Quota Cost)**:
  - **Cause**: Visible physique changes take weeks, making early consistency hard, yet uploading full-body photos to third-party cloud tools raises serious privacy concerns.
  - **Action**: Runs a local `36×48` bilinear deformation mesh right inside browser memory to preview shoulder/back expansion (`+2.0%` to `+7.5%`) and waist tightening (`-2.5%` to `-9.5%`), with optional user-supplied Gemini API cloud rendering that automatically falls back offline.
  - **Result**: Compare `Before ↔ Simulated Goal` with an interactive slider on day one while photos stay `100%` on your device.
- **Anti-Jitter MediaPipe 33-Point Skeleton Coaching (One-Euro Filter + Auto Best-Side Selection + `10°` Hysteresis Rep Counter, `>= 70%` Form Threshold)**:
  - **Cause**: Raw webcam pose landmarks jitter at rest, flicker on side views, and miscount partial reps.
  - **Action**: Combines adaptive **One-Euro Filter** (`minCutoff=1.2, beta=0.007` landmarks; `minCutoff=1.0, beta=0.015` angles), visibility-weighted **Auto Best-Side Selection** (`0.08` deadband), and a **5-state hysteresis rep state machine** (`650ms` minimum rep debounce), paired with a live 60-frame **Angle Sparkline** and **Tempo Bar** (`57.1%` eccentric + `14.3%` bottom pause + `28.6%` concentric = `100.0%`).
  - **Result**: Only clean reps scoring `>= 70%` posture accuracy count toward your locked sets; shallow depth or asymmetry triggers immediate high-contrast alerts and voice cues.
- **Mandatory Post-Workout Ghost Overlay Check-In + 3-Way PNG Card + CSV/PDF Export (Strict `100.0%` Complementary Verification)**:
  - **Cause**: Inconsistent camera distance makes progress photos misleading, and single-day weight swings hide true trends.
  - **Action**: Overlays a translucent **Ghost Overlay** of your day-1 baseline silhouette in the camera frame, logs post-workout weight (kg), renders a `1200px` 3-column comparison PNG (`Baseline vs. Simulated Goal vs. Today`), plots expected vs. actual dual weight lines, and exports full CSV history plus print-safe PDF reports. All complementary metrics sum strictly to `100.0%`.
  - **Result**: Every workout closes with objective visual and weight proof saved locally in `IndexedDB` (and directly to Android `Downloads` in the APK).

> **Non-Medical Disclaimer**: This app is an independent open-source fitness coaching tool for general exercise reference only. It is not medical advice, diagnosis, or physical therapy. Stop immediately and consult a qualified physician if you experience pain or dizziness.

---

## Key Advantages at a Glance

| Icon | Advantage | Plain-English Benefit |
| :---: | :--- | :--- |
| 📱 | **Signed Android APK + Native iOS IPA + HTTPS PWA** | Install `AI-Fitness-Coach-v2.1.0.apk` (4.26 MB) on Android, sideload `AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa` (3.95 MB) on iPhone via free Sideloadly/AltStore (no Mac needed), or add the HTTPS PWA on iPhone Safari in 3 seconds. |
| 🤖 | **3-Second Quick Start + AI Auto Exercise Detection** | Just enter height, weight, and intensity — tap one button to open the camera; AI automatically detects which exercise you are performing and starts live voice/angle coaching. |
| 🎯 | **3D Oblique-Angle + One-Euro Anti-Jitter Engine** | `worldLandmarks` 3D angle compensation prevents side-angle camera distortion; rock-steady at rest with zero lag during explosive reps. |
| 🎨 | **Cream-White Tactile Bento + Pitch-Black Dark Mode** | Clean light Bento default with one-tap pure-black toggle, 48-bar vertical hardware equalizer waveform, photorealistic demo subjects (zero cartoons), and floating pill bottom nav. |
| ☁️ | **1-Tap Google Cloud Profile Backup & Restore** | Save/restore height, weight, intensity, sets, and check-in history as `AI_Fitness_Coach_Profile.json` directly via Google Drive app share or optional personal OAuth Client ID. |
| 🔒 | **100% On-Device Privacy (`IndexedDB`)** | No login, no backend server, no photo uploads. Optional Gemini API key / Google OAuth Client ID stay strictly in local browser storage. |
| 📤 | **PNG Card + CSV + Print-Safe PDF Export** | Download 3-way progress cards, raw CSV logs, and page-break-safe PDF summaries via native Android `MediaStore`, iOS `iosBridge` Share Sheet, or desktop browser. |

---

## Quick Start

### Option 1: Android Native Offline APK (`v2.1.0`, Recommended for Android)

1. Download the signed Release APK directly:
   - **Direct APK Link**: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4.26 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk)
   - **SHA-256 Checksum**: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`
   - **Signature Verified**: `apksigner verify` PASS (`v1 + v2 + v3`, RSA 2048-bit, `com.fitnesscoach.ai`, `versionCode=3`, `minSdk=26`, `targetSdk=34`, all 17 latest Web assets bundled).
2. Tap the downloaded `.apk` file on your Android phone. If prompted, enable **"Install unknown apps"** for your browser/Files app and confirm installation.
3. Open **AI健身姿勢教練**, grant **Camera** permission when prompted, and start training. Exported PNG cards and CSV files save directly into your phone's **`Downloads`** folder via native `MediaStore.Downloads`, and PDF export opens Android's native **Print / Save as PDF** dialog.

### Option 2: iPhone / iOS Native App (`.ipa` Mac-Free Install or 3-Second Safari PWA)

> **Honest iOS Note**: This Release includes a real Xcode 16 ARM64 compiled **unsigned `.ipa`**. Because Apple requires every `.ipa` installed outside the App Store to carry a personal or developer signature, you have two easy choices — neither requires a Mac:

#### Method 2A — 3-Second Native-Like Install via iPhone Safari (Fastest, Never Expires!)
1. Scan the QR code below or open [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) in **iPhone Safari**.
2. Tap the bottom **Share** button (`↑`) → **Add to Home Screen** → **Add**.
3. Launch directly from your Home Screen with full-screen safe-area support, `180×180` opaque icon, inline camera coaching, voice unlock, and offline Service Worker caching — **zero 7-day re-signing needed**.

#### Method 2B — Install Native SwiftUI `.ipa` on iPhone Without a Mac (Free Sideloadly / AltStore on Windows)
1. Download the Xcode-compiled unsigned iOS package:
   - **Direct IPA Link**: [**`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa` (v2.1.0 · 3.95 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa)
   - **SHA-256 Checksum**: `80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`
   - **Build Provenance**: Compiled on GitHub Actions `macos-15` (Xcode 16, ARM64 Mach-O `AIFitnessCoach`, `com.fitnesscoach.ai` v2.1.0 build 3, embedded `LocalAssetServer` + `iosBridge`).
2. Install free **[Sideloadly](https://sideloadly.io/)** or **[AltStore](https://altstore.io/)** on Windows (with Apple iTunes / iCloud installed) and connect your iPhone via USB.
3. Drag `AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa` into Sideloadly, enter your personal **Apple ID** to locally sign the app, and click **Start** (free Apple IDs automatically refresh every 7 days; paid Apple Developer accounts last 1 year).
4. On iPhone, open **Settings → General → VPN & Device Management** → tap your Apple ID → **Trust**, then launch **AI健身姿勢教練**!

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code to launch AI Fitness Pose Coach v2.1 HTTPS PWA" width="320" />
</p>

- **Android (Chrome)**: Tap **`⋮` Menu** → **Add to Home screen / Install app**.

### Option 3: Windows Local One-Click Launcher

1. Download and unzip the repository, or clone it:
   ```bash
   git clone https://github.com/tonykfr1234567/ai-fitness-pose-coach.git
   cd ai-fitness-pose-coach
   ```
2. Double-click **`INSTALL.bat`** (or run `powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1`).
3. The launcher verifies Python 3 (auto-installing Python 3.12 via `winget` if absent), starts the zero-dependency server on `http://localhost:8765/` (auto-incrementing ports if busy), and opens your browser.

```powershell
# Verify local Python environment & core PWA files without opening a browser
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1 --check

# Headless/silent launch on a custom port
python ./installer/launch_server.py --no-browser --port 8765

# Expose to your home Wi-Fi LAN
python ./installer/launch_server.py --lan --port 8765
```

---

## Step-by-Step App Operation Guide

Every stage below showcases a **live end-to-end walkthrough using an AI-generated virtual demo subject** (with real on-device MediaPipe 33-point skeleton detection and `36×48` offline physique sculpting), plus the clean v2 OLED interface. For the full Traditional Chinese illustrated guide, see [**`實操圖文說明書_真人示範版.md`**](實操圖文說明書_真人示範版.md).

### Live Camera Error Detection vs. Corrected Standard Rep (3-Second Visual Comparison)

![Wrong Squat Red Alert vs. Corrected Standard Squat Green Rep +1](assets/screenshots/real-demo-03c-wrong-vs-correct.png)

### Step 1 — Body Metrics, 4-Tier Intensity, Target Muscles & Locked Sets

![Step 1 Real Demo Operation Guide](assets/screenshots/real-demo-01-setup.png)

1. **Enter Body Metrics & Cycle**: Fill in height (`cm`), current weight (`kg`), goal (`Recomposition / Cut / Bulk`), cycle (`4 / 8 / 12` weeks), and weekly training days (`2–6`).
2. **Pick Intensity & Equipment**: Select one of the 4 RPE/1RM intensity cards and choose today's equipment/exercise; the **Interactive Target Muscle Map SVG** immediately illuminates primary (emerald) and secondary (cyan) muscles.
3. **Lock Standard Sets × Reps**: Fine-tune your target `Sets × Reps` and review the right-hand **Activity Rings & Prescription Card** (BMI, recommended load, calorie burn, projected end weight) before advancing.

<details>
<summary>View clean Step 1 full-screen interface screenshot</summary>

![Step 1 Clean Interface](assets/screenshots/step1-prescription.png)

</details>

---

### Step 2 — Baseline Photo & Before/After Physique Simulation Slider

![Step 2 Real Demo Baseline & Offline Physique Simulation](assets/screenshots/real-demo-02-baseline-sim.png)

1. **Capture or Load Baseline Photo**: Tap **Camera Self-Timer**, **Upload Photo**, or **Load Demo Portrait** (works even on desktops without a webcam).
2. **Generate Offline Physique Preview**: Tap **Generate Simulated Result** to run the local `36×48` bilinear mesh engine (`0` upload, `0` quota cost) — or switch to optional Gemini API mode in top-right Settings.
3. **Drag the Comparison Slider & Save**: Slide left/right between `Before (Baseline)` and `After (Projected Goal)`, verify projected weight and muscle/fat delta, and save the baseline profile to local `IndexedDB`.

<details>
<summary>View clean Step 2 full-screen interface screenshot</summary>

![Step 2 Clean Interface](assets/screenshots/step2-simulation.png)

</details>

---

### Step 3 — Live Camera 33-Point Skeleton: Wrong Form Alert vs. Corrected Standard Rep

![Step 3A Wrong Squat Red Alert & Invalid Rep Gate](assets/screenshots/real-demo-03a-wrong-posture.png)

![Step 3B Corrected Standard Squat Green Light & Valid Rep +1](assets/screenshots/real-demo-03b-correct-posture.png)

1. **Identify Equipment**: Point your camera at the machine/weights and tap **Scan Equipment**, or select any of the 6 equipment chips manually; toggle **Voice Coach** on/off anytime.
2. **Start Live Camera or Demo Skeleton**: Tap **Start Real Camera Coaching** (stand `1.5–2 m` away with full body visible) or **Start Interactive Skeleton Demo** to preview live biomechanical tracking.
3. **Follow Live Angles, Sparkline & Tempo**: Monitor the **One-Euro + Best-Side** badge, real-time **60-frame Angle Sparkline** (green target band), and **Tempo Bar**. Only full-range reps scoring **`>= 70%`** accuracy increment valid reps; low-form reps display immediate correction banners. Completing all locked sets auto-advances to Step 4.

<details>
<summary>View clean Step 3 full-screen interface screenshot</summary>

![Step 3 Clean Interface](assets/screenshots/step3-pose-coach.png)

</details>

---

### Step 4 — Ghost Overlay Post-Workout Photo, Weight Log & PNG/CSV/PDF Export

![Step 4 Real Demo Ghost Overlay & 3-Way Verification](assets/screenshots/real-demo-04-post-checkin.png)

1. **Align with Ghost Overlay**: Enable the translucent **Ghost Overlay** from your day-1 baseline photo so your shoulders and camera distance match every single session, then capture or upload today's post-workout photo.
2. **Log Weight & Generate 3-Way Verification**: Enter today's post-workout weight (`kg`) and tap **Generate 3-Way & Weight Report**. All complementary metrics (`Goal Progress + Remaining`, `Silhouette Match + Gap`, `Sets Done + Remaining`, `Valid Form + Needs Fix`) are locked to sum strictly to `100.0%`.
3. **Export Everything**: Download the **`1200px` 3-Way Comparison PNG Card**, export raw **`CSV` training & weight logs**, or print/save a page-break-safe **`PDF` report**.

<details>
<summary>View clean Step 4 full-screen interface screenshot</summary>

![Step 4 Clean Interface](assets/screenshots/step4-checkin-compare.png)

</details>

---

### Mobile One-Handed Layout (440 × 956 @3x Verified, Zero Horizontal Overflow)

<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Mobile OLED Dark UI with Fixed Bottom Tab Bar" width="340" />
</p>

- On screens `<= 768px`, the top step tabs collapse automatically into a thumb-friendly fixed **Bottom Tab Bar** (`safe-area-inset-bottom` aware) with `tabular-nums` large gym-mode readouts and `0 px` horizontal overflow across all 4 tabs.

---

## Workflow & Architecture

```mermaid
flowchart LR
    A["Step 1: Prescription & Locked Sets<br/>BMI · RPE/1RM · Target Muscle Map"] --> B["Step 2: Baseline & Physique Preview<br/>36x48 Local Mesh (or Optional Gemini)"]
    B --> C["Step 3: Equipment + 33-Pt Skeleton<br/>One-Euro Filter · Best-Side · 5-State Rep"]
    C --> G{"Form Score >= 70%?"}
    G -- "No (< 70%)" --> F["Live Angle & Voice Cue<br/>Invalid Rep Logged"]
    F --> C
    G -- "Yes (>= 70%)" --> R["Valid Rep +1 · Rest Timer<br/>Sparkline & Tempo Updated"]
    R --> D["Step 4: Ghost Overlay Check-In<br/>3-Way PNG · Dual Weight Chart · CSV/PDF"]
    D --> S[("Local IndexedDB +<br/>Android MediaStore Downloads")]
```

![AI Fitness Pose Coach v2 4-Stage Visual Workflow Diagram](assets/workflow-diagram.svg)

---

## GitHub Benchmarks & v2 Optimizations

v2 was engineered by studying 12 leading open-source pose estimation, signal processing, fitness UX, and muscle visualization repositories and adapting their proven patterns into a zero-dependency PWA + native Android WebView APK:

| Reference Repository | Stars (Verified) | Key Pattern Studied | Implemented Optimization in v2 |
| :--- | :---: | :--- | :--- |
| [`google-ai-edge/mediapipe`](https://github.com/google-ai-edge/mediapipe) | 38,479 ★ | BlazePose 33-point real-time skeleton | On-device 33-point joint angle & symmetry tracking in `js/equipment-pose.js` |
| [`DuarteSantos8/openGym`](https://github.com/DuarteSantos8/openGym) | 28,389 ★ | One-handed gym lifting & weight tracking | Fixed mobile Bottom Tab Bar (`<= 768px`) + persistent weight trend history |
| [`tensorflow/tfjs-models`](https://github.com/tensorflow/tfjs-models) | 14,819 ★ | Browser pose confidence filtering | Dual-side visibility scoring with `< 0.50` occlusion hold-frame protection |
| [`Snouzy/workout-cool`](https://github.com/Snouzy/workout-cool) | 8,787 ★ | Modern dark UI & fast equipment/muscle selection | OLED `#050a14` glass cards, quick equipment chips & 3-click workout setup |
| [`wger-project/wger`](https://github.com/wger-project/wger) | 7,494 ★ | Gym Mode focus & physique gallery | High-contrast large `tabular-nums` gym HUD + Ghost Overlay progress gallery |
| [`ignisda/ryot`](https://github.com/ignisda/ryot) | 3,725 ★ | High-density dark metric dashboards | Dual expected-vs-actual weight trend chart, Activity Rings & CSV/PDF export |
| [`yuhonas/free-exercise-db`](https://github.com/yuhonas/free-exercise-db) | 2,325 ★ | Structured primary/secondary muscle schema | `primaryMuscles` & `secondaryMuscles` metadata across all 6 equipment / 9 exercises |
| [`OpenStrap/edge`](https://github.com/OpenStrap/edge) | 1,293 ★ | Whoop-style dark load rings & zone bars | Concentric SVG Activity Rings + color-coded Tempo Bar & Sparkline target zone |
| [`yo-WASSUP/Good-GYM`](https://github.com/yo-WASSUP/Good-GYM) | 447 ★ | Real-time posture feedback & auto rep counting | Strict `>= 70%` valid rep gating + immediate joint correction cues |
| [`melihcolpan/MuscleMap`](https://github.com/melihcolpan/MuscleMap) | 324 ★ | Interactive illuminated body muscle heatmap | Front/back dual-side SVG Target Muscle Map synced dynamically to exercises |
| [`jaantollander/OneEuroFilter`](https://github.com/jaantollander/OneEuroFilter) | 308 ★ | Adaptive speed-based low-latency filtering | True-`dt` One-Euro Filter for both 33-point coordinates and joint angles |
| [`NgoQuocBao1010/Exercise-Correction`](https://github.com/NgoQuocBao1010/Exercise-Correction) | 129 ★ | Multi-exercise joint angle error rules | 5-state hysteresis rep state machine (`10°` deadband + `650ms` min rep duration) |

---

## Features

| Feature | Behavior |
| :--- | :--- |
| **4-Tier Prescription Calculator** | Computes BMI, RPE (`5–9.5`), 1RM (`55%–92%`), suggested load (kg), rest timer, and weekly expected weight curve for `4 / 8 / 12` weeks. |
| **6 Equipment Categories / 9 Exercises** | Supports Dumbbells (Bicep Curl, Shoulder Press), Barbell/Rack (Back Squat, RDL), Bench Press, Lat Pulldown, Seated Row, and Bodyweight (Squat, Push-up). |
| **Dual-Mode Physique Simulation** | Default local `36×48` bilinear mesh runs completely offline (`0` quota); optional Gemini API mode auto-falls back offline if unreachable. |
| **One-Euro 33-Point Posture Engine** | Adaptive coordinate/angle smoothing, visibility-weighted Auto Best-Side selection, `10°` hysteresis 5-state rep counter, and Chinese voice cues. |
| **Angle Sparkline & Tempo Bar** | Renders the last 60 smoothed joint angle frames with a green target band plus real-time eccentric / bottom-hold / concentric percentages summing to `100.0%`. |
| **Ghost Overlay & 3-Way Verification** | Semi-transparent day-1 silhouette alignment guide, `1200px` 3-way PNG card generator, dual weight trend lines, CSV download, and print-safe PDF report. |
| **Android WebView Native Bridge** | `WebViewAssetLoader` HTTPS Secure Context, 3-layer `CAMERA` grant, `onShowFileChooser` camera/gallery picker, `MediaStore.Downloads` PNG/CSV saver, and native `PrintManager`. |

---

## Verified Test Results

End-to-end verification completed on **2027-01-02 (v2.1.0)** using headless Playwright (`440×956 @3x` iPhone 16 Pro Max + `1440×900 @2x` desktop), GitHub Actions `macos-15` (Xcode 16), and Android SDK Build-Tools `34.0.0`:

- **iPhone 16 Pro Max Mobile & UI Stability**: `0` Console errors, `0` Page errors, `0` HTTP 4xx/5xx errors; `overflowPx = 0` across all 4 mobile views (light Bento & pitch-black dark mode); `viewport-fit=cover`, `apple-touch-icon.png` (`180×180` opaque RGB, HTTP 200), and all 3 `<video>` elements (`playsinline webkit-playsinline muted`) verified.
- **Photorealistic Demo & Metrics Audit**: All 3 photorealistic demo assets (`demo-baseline.jpg`, `demo-postworkout.jpg`, `demo-squat-action.jpg`) loaded HTTP 200 (zero cartoon placeholders); Google sync round-trip & `PoseCoachEngine` auto-detect unit tests PASS; all `10` pairs of visible complementary percentages sum strictly to **`100.0%`**.
- **Native iOS IPA Verification**: `AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa` (`4,137,161` bytes / `3.95 MB`, SHA-256 `80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`) compiled green on GitHub Actions `macos-15` (Xcode 16, ARM64 Mach-O verified) with all `17/17` Web assets embedded inside `Payload/AIFitnessCoach.app/WebAssets/`.
- **Android APK Signature & Integrity**: `AI-Fitness-Coach-v2.1.0.apk` (`4,468,538` bytes / `4.26 MB`, SHA-256 `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`, `versionCode=3`) verified with `apksigner verify` (**v1 + v2 + v3 PASS**) and all `17/17` embedded Web assets verified.

---

## FAQ

**Q1: How do I update an existing Windows installation or Android APK?**  
Pushing code to GitHub does **not** automatically overwrite your installed folder or Android phone app. On Windows (cloned via Git), run `installer\UPDATE_FROM_REPO.bat`; for ZIP downloads or Android, download the latest Release ZIP / APK from [GitHub Releases](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases).

**Q2: Android says "App not installed" or blocks installation from my browser — what should I do?**  
Open Android Settings → **Install unknown apps** → allow your browser or Files app, then tap `AI-Fitness-Coach-v2.apk` again. If upgrading over an older debug build with a different key, uninstall the previous version first.

**Q3: Why did my camera stay blank or why didn't my reps count?**  
Ensure **Camera** permission is granted (in Android app permissions or browser site settings), stand `1.5–2 m` away so head-to-ankle joints stay in frame, select the matching equipment chip, and complete full range of motion so posture accuracy reaches **`>= 70%`**. No webcam on PC? Tap **Interactive Skeleton Demo** to test every feature immediately.

**Q4: Why must I launch via `INSTALL.bat` instead of double-clicking `index.html`?**  
Modern browsers block ES Modules, `getUserMedia` camera streams, and Service Workers on raw `file://` URLs. `INSTALL.bat` starts a zero-dependency local `http://localhost:8765/` server (auto-switching to `8766+` if busy) with proper MIME types.

**Q5: Are my body photos or weight records ever uploaded to any server?**  
No. All photos and logs stay inside local `IndexedDB` (`ai_fitness_coach_db`). Cloud rendering is disabled by default and only triggers if you manually paste your own Gemini API key into Settings.

---

## Project Files

```text
./
├── INSTALL.bat                          # Windows one-click Python check/auto-install & local server launcher
├── README.md                            # English homepage (+ 11 translated README.*.md files)
├── LICENSE                              # MIT License
├── CONTRIBUTING.md                      # Contribution guidelines
├── SECURITY.md                          # Privacy & vulnerability disclosure policy
├── CHANGELOG.md                         # Release notes (v2.0.0, v1.0.0)
├── index.html                           # 4-stage OLED dark PWA main application
├── manifest.webmanifest                 # PWA install manifest
├── sw.js                                # Offline Service Worker cache (fitness-pose-coach-v2)
├── css/
│   └── styles.css                       # OLED dark glass theme & mobile bottom-nav responsive styles
├── js/
│   ├── app.js                           # 4-stage controller, SVG rings/muscles, CSV/PDF & AndroidBridge
│   ├── prescription-store.js            # 4-tier prescription math & local IndexedDB store
│   ├── physique-simulator.js            # Local 36×48 bilinear mesh + optional Gemini API fallback
│   ├── equipment-pose.js                # 6-equipment recognition, One-Euro 33-pt pose, Sparkline & Tempo
│   └── checkin-compare.js               # Ghost Overlay, 3-way PNG card & dual weight trend chart
├── installer/
│   ├── launch_server.py                 # Zero-dependency Python HTTP server with MIME & auto-port
│   ├── INSTALL_FROM_REPO.ps1            # PowerShell environment check, install & launcher
│   ├── INSTALL_FROM_REPO.bat            # Windows batch wrapper for INSTALL_FROM_REPO.ps1
│   └── UPDATE_FROM_REPO.bat             # Windows batch updater for existing local installs
├── scripts/
│   └── generate_star_history.py         # Real GitHub API hand-drawn Star History SVG generator
├── .github/workflows/
│   └── update-star-history.yml          # Daily 00:00 UTC automated Star History refresh workflow
└── assets/
    ├── app-icon.png                     # 512×512 custom app launcher icon
    ├── hero-banner.png                  # 1280×720 OLED hero visual banner
    ├── icon.svg                         # Vector PWA icon
    ├── mobile-https-qrcode.svg          # Scannable QR code for live HTTPS PWA
    ├── workflow-diagram.svg             # 4-stage visual workflow architecture diagram
    ├── star-history.svg                 # Live auto-updated Star History chart
    └── screenshots/                     # 5 clean v2 screenshots + 4 numbered annotated operation guides
```

- Detailed Traditional Chinese Manual: [README.zh-TW.md](README.zh-TW.md)
- Release History: [CHANGELOG.md](CHANGELOG.md)
- Security & Privacy Policy: [SECURITY.md](SECURITY.md)

---

## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History Chart" width="700" />
  </a>
</p>

---

## License & Glossary

Released under the [MIT License](LICENSE).

- **PWA (Progressive Web App)**: A web application installable to mobile or desktop home screens with offline caching and camera access.
- **One-Euro Filter**: An adaptive low-pass filter that heavily smooths slow jitter while relaxing lag during fast movements.
- **RPE (Rating of Perceived Exertion)** / **1RM (One-Repetition Maximum)**: Standard strength training scales measuring perceived effort (1–10) and percentage of single-rep max load.
- **Ghost Overlay**: A translucent silhouette from your day-1 baseline photo layered over the camera preview to keep posture and distance identical across check-ins.
- **IndexedDB**: Built-in browser/WebView local database storing your photos and workout logs strictly on-device.

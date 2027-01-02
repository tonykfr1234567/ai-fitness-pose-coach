# Changelog

All notable changes to **AI Fitness Pose Coach** are documented in this file.

## [v2.1.0] - 2027-01-02

### Added
- **Native iOS App Unsigned IPA (`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`, `3.95 MB`)**:
  - Built natively via GitHub Actions `macos-15` (Xcode 16) as a real ARM64 SwiftUI + `WKWebView` app (`com.fitnesscoach.ai`, `v2.1.0`, build `3`) with zero third-party dependencies.
  - Embedded `LocalAssetServer.swift` (`Network.framework` `NWListener` on `127.0.0.1:18765` with auto-port fallback and foreground auto-restart) providing a local Secure Context for `getUserMedia`, ES Modules, `IndexedDB`, and MediaPipe WASM.
  - Native `FitnessWebView.swift` bridge (`iosBridge`): iOS 15+ camera permission auto-grant (`WKUIDelegate`), native Share Sheet file saving (`saveBase64File`), native print/PDF export (`printHtml`), and live status-bar/safe-area theme syncing (`setTheme`).
  - Installs on any iPhone without a Mac using free Windows **Sideloadly** or **AltStore** with a personal Apple ID (or zero-install 3-second Safari Add to Home Screen via HTTPS PWA).
- **Cream-White Tactile Bento Aesthetic + Pitch-Black Dark Mode (`index.html`, `css/styles.css`, `js/app.js`)**:
  - Default clean light Bento canvas (`#F3F4F6` + `#FFFFFF` rounded cards + `#111827` obsidian pill CTA buttons + hardware orange `#F97316` / emerald `#059669` / alert rose `#E11D48` accents), removing legacy neon glow clutter.
  - One-tap top-right `🌙 / ☀️` toggle for pitch-black OLED dark mode (`#09090B` / `#141417`), synchronized with `meta[name=theme-color]`, `manifest.webmanifest`, Canvas charts, and iOS native status bar.
  - Hardware-precision 48-bar vertical equalizer waveform (`renderAngleSparkline`), 5-bar animated voice coach indicator, spring-physics micro-interactions, and floating frosted-glass pill Bottom Tab Bar on mobile (`0 px` overflow at `440×956`).
- **3-Second Quick Start + Real-Time AI Auto Exercise Detection (`js/equipment-pose.js`, `js/app.js`)**:
  - Clean Step 1 hero card lets you enter only height, weight, and 4-tier intensity pill, then tap **one button** to launch the camera immediately with `autoDetectMode = true` (detailed equipment grid and prescription controls tuck neatly inside `#advancedPrescriptionDrawer`).
  - Continuous 20–45 frame 3D `worldLandmarks` trajectory classifier automatically identifies Push-up, Bench Press, Barbell Back Squat, Air Squat, Romanian Deadlift, Dumbbell Shoulder Press, Lat Pulldown, Dumbbell Curl, and Seated Cable Row — switching angle safety bands, target muscle highlights, and voice announcements automatically.
  - 3D oblique-angle anti-perspective calibration (`worldLandmarks`) eliminates false angle distortion when filming from a 30°–60° side-front angle.
- **Photorealistic Demo Subjects & Google Profile Cloud Sync (`assets/demo-*.jpg`, `js/google-sync.js`)**:
  - Replaced legacy cartoon vector demo placeholders with 3 lightweight photorealistic portraits (`demo-baseline.jpg`, `demo-postworkout.jpg`, `demo-squat-action.jpg`) across Step 2 simulation, Step 3 idle canvas, and Step 4 check-in comparison.
  - Added dual-mode Google profile backup/restore (`AI_Fitness_Coach_Profile.json`): Mode A (optional user-supplied Google OAuth Client ID stored only in local `localStorage` for direct Drive upload) and Mode B (zero-config 1-tap share/save to Google Drive app via iOS/Android native bridge or `navigator.share`).
- **Android Native Signed Offline APK `v2.1.0` (`AI-Fitness-Coach-v2.1.0.apk`, `4.26 MB`)**:
  - Upgraded to `versionCode=3` / `versionName=2.1.0`, bundled all 17 latest Web assets (including `apple-touch-icon.png`, 3 photorealistic demo images, and `js/google-sync.js`), and verified with `apksigner verify` (`v1 + v2 + v3` PASS).

## [v2.0.0] - 2027-01-01

### Added
- **Android Native Signed Offline APK (`AI-Fitness-Coach-v2.apk`)**:
  - Built with `WebViewAssetLoader` (`https://appassets.androidplatform.net/assets/`) for full Secure Context camera (`getUserMedia`), ES Modules, `IndexedDB`, and MediaPipe WASM support.
  - Three-layer runtime camera permission handling (Manifest + runtime grant + `WebChromeClient.onPermissionRequest`).
  - Native `AndroidBridge` for saving exported PNG comparison cards and CSV training histories directly to Android `Downloads` (`MediaStore.Downloads`), plus native `PrintManager` PDF export.
  - Multi-density launcher icons (`mdpi`–`xxxhdpi`) generated from custom visual assets.
- **Algorithm & Pose Engine Upgrades (`js/equipment-pose.js`)**:
  - **One-Euro Filter** adaptive velocity smoothing for 33-point skeleton landmarks (`minCutoff=1.2, beta=0.007`) and primary joint angles (`minCutoff=1.0, beta=0.015`).
  - **Auto Best-Side Visibility Selection** with `0.08` hysteresis deadband and `< 0.50` occlusion hold-frame fallback.
  - **5-State Hysteresis Rep Counter** (`READY → ECCENTRIC → BOTTOM_HOLD → CONCENTRIC → REP_DONE`) with `10°` hysteresis deadband and `650ms` minimum rep duration debounce.
  - Real-time **Angle Sparkline** (60-frame smoothed curve + target safety zone) and **Tempo Bar** (eccentric / pause / concentric phases with strict `100.0%` complementary sum).
  - Primary & secondary muscle mapping across all 6 equipment categories and 9 exercises.
- **OLED Dark Glass UI/UX Redesign (`index.html`, `css/styles.css`, `js/app.js`)**:
  - OLED `#050a14` deep dark surface with frosted glass cards, hero banner, and quick status pills.
  - **SVG Activity Rings** (Sets Completion / Pose Accuracy / Goal Progress) and **Interactive Dual-Side Target Muscle Map SVG**.
  - Mobile fixed **Bottom Tab Bar** (`<= 768px`, `safe-area-inset-bottom`, zero horizontal overflow at `440×956`).
  - Built-in **CSV** training history export and print-safe **PDF** report export (`table-header-group` & `break-inside: avoid`).
- **Standardized Public Repository & Documentation**:
  - 12-language README suite with dual-row language switcher, numbered step-by-step annotated operation screenshots, Windows one-click installer scripts, and automated daily Star History SVG workflow.

### Fixed
- Fixed OLED dark background scroll clipping and toast/banner contrast on long pages by setting explicit `background-color: #050a14` on `html, body` and high-opacity glass gradients on status banners.
- Bound previously missing CSV and PDF export button triggers in `js/app.js` and added flexible `getUserMedia` fallback constraints to prevent `OverconstrainedError` on Android WebView.

## [v1.0.0] - 2026-12-30

### Added
- Initial 4-stage PWA release: 4-tier prescription & set locking, `36×48` bilinear mesh offline physique simulation + optional Gemini API mode, 6-equipment recognition & MediaPipe 33-point posture correction (`>= 70%` valid rep threshold), and post-workout Ghost Overlay check-in with 3-way PNG comparison card & dual-line weight trend chart.

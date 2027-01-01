# Changelog

All notable changes to **AI Fitness Pose Coach** are documented in this file.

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

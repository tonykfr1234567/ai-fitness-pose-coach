# Security Policy

## Privacy-First Architecture

**AI Fitness Pose Coach** is designed to keep sensitive body photos and weight records strictly on the user's own device:

- **100% On-Device Storage**: Baseline photos, simulated physique previews, post-workout check-in photos, and workout logs live exclusively in your browser/WebView local `IndexedDB` (`ai_fitness_coach_db`).
- **Zero Backend Telemetry**: This repository ships no backend database and collects no analytics, account credentials, or personal photos.
- **Optional Cloud Mode**: If you optionally enter your own Gemini API Key in the in-app settings modal, it is stored solely in local `localStorage` and used only when you explicitly trigger cloud simulation or equipment recognition. You can clear all local keys and data with one click at any time.
- **Android APK Integrity**: Official signed releases are published exclusively on [GitHub Releases](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases) with SHA-256 checksums for independent verification.

## Supported Versions

| Version | Supported |
| :---: | :---: |
| `v2.x` | Supported |
| `v1.x` | Upgrade to `v2.x` recommended |

## Reporting a Vulnerability

If you discover a security issue (such as XSS, unsafe WebView bridge exposure, or privacy leakage), please do **not** post exploit details publicly. Use GitHub's **Security Advisories** ("Report a vulnerability") tab in this repository so we can investigate and patch it promptly.

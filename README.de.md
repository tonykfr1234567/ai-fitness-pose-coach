<p align="center">
  <strong>Android APK &amp; Windows Schnellstart:</strong> Signierte <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4,00 MB) für Android herunterladen oder das <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">Windows-ZIP</a> entpacken und <code>INSTALL.bat</code> doppelklicken (<a href="#quick-start">Anleitung</a>).<br>
  <strong>Bestehende Installation:</strong> GitHub-Updates aktualisieren lokale Ordner oder APKs <em>nicht</em> automatisch — führen Sie <code>installer\UPDATE_FROM_REPO.bat</code> aus oder installieren Sie das neueste <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Release</a>.
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.zh-TW.md">繁體中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a>
  <br>
  <strong>Deutsch</strong> ·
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

<h1 align="center">AI Fitness Pose Coach v2</h1>

<p align="center">
  <strong>Lokale Trainingsplanung, Offline-Figurvorschau, MediaPipe 33-Punkte One-Euro-Haltungskorrektur & 3-Wege-Fortschrittsprüfung — als HTTPS-PWA und signierte Android-APK.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Download%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/Live%20HTTPS%20PWA-Jetzt%20starten-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">Schnellstart</a> ·
  <a href="#operation-guide">Schritt-für-Schritt-Guide</a> ·
  <a href="#workflow">Workflow</a> ·
  <a href="#benchmarks">Benchmarks</a> ·
  <a href="#verified-results">Testergebnisse</a> ·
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

## Warum diese App? (Kennzahlen & Architektur)

- **4-Stufen-Trainingsplan & Satzsperre (6 Geräteklassen, 9 Übungen, 4/8/12 Wochen)**: Berechnet BMI, RPE (5–9,5) und 1RM (55%–92%) inklusive interaktiver Muskel-SVG-Karte und Aktivitätsringen.
- **Offline-Figurvorschau ohne Upload (lokales `36×48`-Mesh, 0 Kontingentkosten)**: Zeigt Schulter-/Taillenveränderungen per Schieberegler direkt im Browser-Speicher; optionaler Gemini-API-Modus mit automatischem Offline-Fallback.
- **MediaPipe 33-Punkte One-Euro-Haltungskorrektur (gültige Wdh. erst ab `>= 70%` Form)**: Adaptiver One-Euro-Filter, automatische Seitenwahl, 5-Phasen-Hysterese-Zähler (`10°` / `650ms`), 60-Frame-Winkel-Sparkline & Tempo-Balken (`57,1% + 14,3% + 28,6% = 100,0%`).
- **Ghost-Overlay-Check-in + 3-Wege-PNG + CSV/PDF-Export (komplementäre Werte exakt `100,0%`)**: Halbtransparente Ausgangssilhouette für identische Fotos, Soll/Ist-Gewichtskurve und 100% lokale `IndexedDB`-Speicherung.

> **Kein Medizinprodukt**: Dieses Open-Source-Tool dient nur zur allgemeinen Trainingsunterstützung und ersetzt keine ärztliche Beratung.

---

<a id="quick-start"></a>
## Schnellstart

### Android APK (v2.1.0)
1. Signierte APK laden: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4,00 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Auf Android installieren („Unbekannte Apps zulassen“) und Kamerazugriff erlauben. Exporte (PNG/CSV) landen direkt im Ordner `Downloads`.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
Sofort im Browser starten: [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (Safari/Chrome → „Zum Home-Bildschirm hinzufügen“).

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
ZIP entpacken und **`INSTALL.bat`** doppelklicken — prüft/installiert Python 3 automatisch und startet `http://localhost:8765/`.

---

<a id="operation-guide"></a>
## Nummerierte Schritt-für-Schritt-Bedienungsanleitung

### Schritt 1: Körperdaten, Zielmuskeln & feste Satzvorgaben

![Schritt 1: Körperdaten, Zielmuskeln & feste Satzvorgaben](assets/screenshots/guide-op-step1.png)

Größe, Gewicht, Zyklus und Intensitätsstufe wählen; Zielmuskeln leuchten live auf.

### Schritt 2: Ausgangsfoto & Vorher/Nachher-Schieberegler

![Schritt 2: Ausgangsfoto & Vorher/Nachher-Schieberegler](assets/screenshots/guide-op-step2.png)

Foto aufnehmen, hochladen oder Demo-Porträt laden und die lokale Offline-Simulation per Slider vergleichen.

### Schritt 3: Geräteerkennung, 33-Punkte-Skelett & Live-Sparkline

![Schritt 3: Geräteerkennung, 33-Punkte-Skelett & Live-Sparkline](assets/screenshots/guide-op-step3.png)

Gerät scannen oder wählen, Kamera/Demo starten und mit One-Euro-Sparkline nur saubere Wiederholungen (>= 70%) zählen.

### Schritt 4: Ghost-Overlay-Foto, Gewicht & PNG/CSV/PDF-Export

![Schritt 4: Ghost-Overlay-Foto, Gewicht & PNG/CSV/PDF-Export](assets/screenshots/guide-op-step4.png)

An der Ausgangssilhouette ausrichten, Tagesgewicht eintragen und 3-Wege-PNG, CSV sowie PDF exportieren.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Mobile Einhand-Ansicht (440 × 956 @3x, 0 px horizontaler Überlauf, untere Navigationsleiste)" width="320" /><br>
  <em>Mobile Einhand-Ansicht (440 × 956 @3x, 0 px horizontaler Überlauf, untere Navigationsleiste)</em>
</p>

---

<a id="workflow"></a>
## Workflow & Architektur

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
## GitHub-Benchmarks & v2-Optimierungen

v2 kombiniert bewährte Muster aus 12 führenden Open-Source-Projekten (`mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction`).

---

<a id="verified-results"></a>
## Verifizierte Testergebnisse (2027-01-01)

Headless-Chromium-Tests (`1440×900` & `440×956`): **0 Fehler**, **`overflowPx = 0`**, alle 10 komplementären Kennzahlenpaare exakt **`100,0%`**; APK via `apksigner verify` (v1+v2+v3 PASS) und 12/12 Web-Assets SHA-256 verifiziert.

---

<a id="faq"></a>
## Häufige Fragen (FAQ)

**Q: Wie aktualisiere ich eine bestehende Installation?**  
Führen Sie unter Windows `installer\UPDATE_FROM_REPO.bat` aus oder laden Sie die neueste APK unter GitHub Releases herunter.

**Q: Warum werden Wiederholungen nicht gezählt?**  
Stehen Sie `1,5–2 m` entfernt (Ganzkörper sichtbar), wählen Sie das passende Gerät und erreichen Sie mindestens `70%` Formgenauigkeit.

**Q: Werden Fotos auf einen Server hochgeladen?**  
Nein — alle Fotos und Gewichtsdaten bleiben vollständig lokal in `IndexedDB`.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

Veröffentlicht unter der [MIT-Lizenz](LICENSE). Siehe auch [README.md](README.md) und [CHANGELOG.md](CHANGELOG.md).

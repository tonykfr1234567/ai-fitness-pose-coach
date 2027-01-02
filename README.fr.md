<p align="center">
  <strong>Démarrage rapide Android APK &amp; Windows :</strong> Téléchargez l’APK signé <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4,00 Mo) sur Android, ou dézippez le <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">ZIP Windows</a> et double-cliquez sur <code>INSTALL.bat</code> (<a href="#quick-start">guide</a>).<br>
  <strong>Installation existante :</strong> Les mises à jour GitHub ne mettent <em>pas</em> à jour automatiquement votre dossier local ni votre APK — lancez <code>installer\UPDATE_FROM_REPO.bat</code> ou téléchargez la dernière <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">Release GitHub</a>.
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
  <strong>Français</strong> ·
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
  <strong>Prescription de séries, aperçu physique hors ligne, correction posturale MediaPipe 33 points avec filtre One-Euro et bilan 3 vues — PWA HTTPS + APK Android signé.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Télécharger%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/PWA%20HTTPS-Lancer%20maintenant-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">Démarrage rapide</a> ·
  <a href="#operation-guide">Guide illustré</a> ·
  <a href="#workflow">Architecture</a> ·
  <a href="#benchmarks">Benchmarks</a> ·
  <a href="#verified-results">Tests</a> ·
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

## Points clés et indicateurs vérifiés

- **Prescription à 4 niveaux et verrouillage des séries (6 équipements, 9 exercices, 4/8/12 semaines)** : Calcule IMC, RPE (5–9,5) et 1RM (55%–92%) avec carte musculaire SVG interactive et anneaux d’activité.
- **Simulation physique locale sans envoi cloud (maillage bilinéaire `36×48`, coût 0)** : Comparez Avant/Après avec curseur en mémoire locale ; mode API Gemini optionnel avec repli hors ligne automatique.
- **Squelette MediaPipe 33 points + filtre One-Euro (comptage valide dès `>= 70%`)** : Sélection automatique du meilleur côté, machine à 5 états avec hystérésis (`10°` / `650ms`), courbe Sparkline 60 images et barre Tempo (`57,1% + 14,3% + 28,6% = 100,0%`).
- **Suivi Ghost Overlay + carte PNG 3 vues + export CSV/PDF (somme complémentaire = `100,0%`)** : Superpose la silhouette du jour 1, trace le poids prévu vs réel et garde tout localement dans `IndexedDB`.

> **Avertissement non médical** : Cet outil open-source accompagne l’entraînement quotidien et ne remplace ni un médecin ni un kinésithérapeute.

---

<a id="quick-start"></a>
## Démarrage rapide

### Android APK (v2.1.0)
1. Téléchargez l’APK signé : [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4,00 Mo)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256 : `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Installez sur Android (autorisez « Sources inconnues ») et accordez l’accès caméra. Les PNG et CSV sont enregistrés dans `Downloads`.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
Lancez sans installation : [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (Safari iOS ou Chrome Android → « Ajouter à l’écran d’accueil »).

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
Décompressez le ZIP puis double-cliquez sur **`INSTALL.bat`** — vérifie/installe Python 3 automatiquement et ouvre `http://localhost:8765/`.

---

<a id="operation-guide"></a>
## Guide visuel numéroté d’utilisation de l’application

### Étape 1 : Données corporelles, muscles ciblés et séries verrouillées

![Étape 1 : Données corporelles, muscles ciblés et séries verrouillées](assets/screenshots/guide-op-step1.png)

Renseignez taille, poids, durée et intensité ; vérifiez les muscles illuminés et verrouillez vos séries.

### Étape 2 : Photo de référence et curseur de simulation physique

![Étape 2 : Photo de référence et curseur de simulation physique](assets/screenshots/guide-op-step2.png)

Prenez ou importez une photo (ou le portrait démo) et comparez Avant/Après 100% hors ligne.

### Étape 3 : Reconnaissance d’équipement, squelette 33 points et Sparkline

![Étape 3 : Reconnaissance d’équipement, squelette 33 points et Sparkline](assets/screenshots/guide-op-step3.png)

Scannez ou choisissez l’équipement, lancez caméra ou démo et validez chaque répétition >= 70%.

### Étape 4 : Photo Ghost Overlay, poids du jour et exports PNG/CSV/PDF

![Étape 4 : Photo Ghost Overlay, poids du jour et exports PNG/CSV/PDF](assets/screenshots/guide-op-step4.png)

Alignez votre silhouette, saisissez le poids et exportez carte PNG 1200px, CSV et rapport PDF.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Interface mobile à une main (440 × 956 @3x, 0 px de débordement, barre inférieure fixe)" width="320" /><br>
  <em>Interface mobile à une main (440 × 956 @3x, 0 px de débordement, barre inférieure fixe)</em>
</p>

---

<a id="workflow"></a>
## Workflow et architecture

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
## Références GitHub et optimisations v2

La v2 s’appuie sur les meilleures pratiques de 12 dépôts open-source (`mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction`).

---

<a id="verified-results"></a>
## Résultats de vérification (2027-01-01)

Tests Chromium headless (`1440×900` & `440×956`) : **0 erreur**, **`overflowPx = 0`**, 10 paires complémentaires exactement égales à **`100,0%`** ; APK vérifié par `apksigner verify` (v1+v2+v3 PASS) avec 12/12 assets SHA-256 identiques.

---

<a id="faq"></a>
## Questions fréquentes (FAQ)

**Q: Comment mettre à jour une installation existante ?**  
Sous Windows, exécutez `installer\UPDATE_FROM_REPO.bat` ; sur Android, téléchargez le dernier APK depuis GitHub Releases.

**Q: Pourquoi mes répétitions ne s’incrémentent-elles pas ?**  
Reculez à `1,5–2 m` pour cadrer tout le corps, sélectionnez le bon équipement et atteignez `>= 70%` de précision posturale.

**Q: Mes photos sont-elles envoyées vers un serveur ?**  
Non. Toutes les données restent localement sur votre appareil dans `IndexedDB`.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

Publié sous licence [MIT](LICENSE). Voir aussi [README.md](README.md) et [CHANGELOG.md](CHANGELOG.md).

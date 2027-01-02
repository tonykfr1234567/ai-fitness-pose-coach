<p align="center">
  <strong>Avvio rapido Android APK e Windows:</strong> Scarica l’APK firmato <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4,00 MB) su Android, oppure estrai lo <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">ZIP Windows</a> e fai doppio clic su <code>INSTALL.bat</code> (<a href="#quick-start">guida</a>).<br>
  <strong>Installazione esistente:</strong> Aggiornare GitHub <em>non</em> aggiorna automaticamente la cartella locale o l’APK — esegui <code>installer\UPDATE_FROM_REPO.bat</code> o scarica l’ultima <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Release</a>.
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
  <a href="README.id.md">Bahasa Indonesia</a> ·
  <strong>Italiano</strong>
</p>

<p align="center">
  <img src="assets/app-icon.png" alt="AI Fitness Pose Coach v2 Icon" width="112" style="border-radius: 24px;" />
</p>

<h1 align="center">AI Fitness Pose Coach v2</h1>

<p align="center">
  <strong>Scheda serie bloccate, anteprima fisica offline, correzione posturale MediaPipe a 33 punti con filtro One-Euro e verifica post-allenamento — PWA HTTPS + APK Android firmato.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Scarica%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/PWA%20HTTPS-Avvia%20ora-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">Avvio rapido</a> ·
  <a href="#operation-guide">Guida illustrata</a> ·
  <a href="#workflow">Flusso</a> ·
  <a href="#benchmarks">Benchmark</a> ·
  <a href="#verified-results">Test</a> ·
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

## Punti di forza e metriche verificate

- **Prescrizione a 4 livelli e serie bloccate (6 attrezzature, 9 esercizi, 4/8/12 settimane)**: Calcola BMI, RPE (5–9,5) e 1RM (55%–92%) con mappa muscolare SVG interattiva e anelli attività.
- **Anteprima fisica offline senza upload (mesh bilineare locale `36×48`, costo 0)**: Confronta Prima/Dopo con slider in memoria locale; modalità API Gemini opzionale con fallback offline automatico.
- **Scheletro MediaPipe 33 punti + filtro One-Euro (ripetizioni valide solo `>= 70%`)**: Selezione automatica del lato migliore, contatore a 5 stati con isteresi (`10°` / `650ms`), Sparkline 60 fotogrammi e barra Tempo (`57,1% + 14,3% + 28,6% = 100,0%`).
- **Check-in Ghost Overlay + PNG a 3 colonne + CSV/PDF (percentuali complementari = `100,0%`)**: Sovrappone la silhouette del giorno 1, confronta peso atteso vs reale e salva tutto localmente in `IndexedDB`.

> **Avviso non medico**: Strumento open-source di supporto all’allenamento quotidiano; non sostituisce parere medico o fisioterapia.

---

<a id="quick-start"></a>
## Avvio rapido

### Android APK (v2.1.0)
1. Scarica l’APK firmato: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4,00 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Installa su Android (consenti «Installa app sconosciute») e autorizza la fotocamera. I PNG e CSV vengono salvati direttamente in `Downloads`.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
Apri subito senza installare: [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (Safari iOS / Chrome Android → «Aggiungi alla schermata Home»).

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
Estrai lo ZIP e fai doppio clic su **`INSTALL.bat`** — rileva o installa Python 3.12 automaticamente e apre `http://localhost:8765/`.

---

<a id="operation-guide"></a>
## Guida visiva numerata all’uso dell’app

### Fase 1: Dati corporei, muscoli target e blocco serie

![Fase 1: Dati corporei, muscoli target e blocco serie](assets/screenshots/guide-op-step1.png)

Inserisci altezza, peso, settimane e intensità; controlla i muscoli illuminati e blocca le serie.

### Fase 2: Foto iniziale e slider di simulazione fisica offline

![Fase 2: Foto iniziale e slider di simulazione fisica offline](assets/screenshots/guide-op-step2.png)

Scatta/carica la foto base (o il ritratto demo) e confronta Prima/Dopo totalmente offline.

### Fase 3: Riconoscimento attrezzo, scheletro 33 punti e Sparkline

![Fase 3: Riconoscimento attrezzo, scheletro 33 punti e Sparkline](assets/screenshots/guide-op-step3.png)

Scansiona o scegli l’attrezzo, avvia fotocamera o demo e conta solo ripetizioni >= 70%.

### Fase 4: Foto Ghost Overlay, peso ed export PNG/CSV/PDF

![Fase 4: Foto Ghost Overlay, peso ed export PNG/CSV/PDF](assets/screenshots/guide-op-step4.png)

Allinea la silhouette iniziale, inserisci il peso odierno ed esporta PNG 1200px, CSV o report PDF.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Layout mobile a una mano (440 × 956 @3x, 0 px overflow orizzontale, barra inferiore fissa)" width="320" /><br>
  <em>Layout mobile a una mano (440 × 956 @3x, 0 px overflow orizzontale, barra inferiore fissa)</em>
</p>

---

<a id="workflow"></a>
## Flusso e architettura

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
## Riferimenti GitHub e ottimizzazioni v2

La v2 integra soluzioni collaudate da 12 progetti open-source di riferimento (`mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction`).

---

<a id="verified-results"></a>
## Risultati di test verificati (2027-01-01)

Verificato su Chromium headless (`1440×900` e `440×956`): **0 errori**, **`overflowPx = 0`**, tutte le 10 coppie complementari sommano esattamente **`100,0%`**; APK verificato con `apksigner verify` (v1+v2+v3 PASS) e 12/12 file web SHA-256 identici.

---

<a id="faq"></a>
## Domande frequenti (FAQ)

**Q: Come aggiorno un’installazione esistente?**  
Su Windows esegui `installer\UPDATE_FROM_REPO.bat`; su Android scarica l’ultimo APK da GitHub Releases.

**Q: Perché le ripetizioni non vengono conteggiate?**  
Posizionati a `1,5–2 m` con tutto il corpo visibile, seleziona l’attrezzo corretto e raggiungi almeno il `70%` di precisione posturale.

**Q: Le mie foto vengono caricate su un server?**  
No. Tutto rimane esclusivamente in locale nel tuo `IndexedDB`.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

Rilasciato sotto [MIT License](LICENSE). Vedi anche [README.md](README.md) e [CHANGELOG.md](CHANGELOG.md).

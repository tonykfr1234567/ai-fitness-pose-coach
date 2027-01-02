<p align="center">
  <strong>Inicio rápido Android APK y Windows:</strong> Descarga el APK firmado <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4,00 MB) para Android, o descomprime el <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">ZIP de Windows</a> y haz doble clic en <code>INSTALL.bat</code> (<a href="#quick-start">guía</a>).<br>
  <strong>Instalaciones existentes:</strong> Actualizar GitHub <em>no</em> actualiza automáticamente tu carpeta local ni tu APK — ejecuta <code>installer\UPDATE_FROM_REPO.bat</code> o instala el último <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Release</a>.
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.zh-TW.md">繁體中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <a href="README.ko.md">한국어</a>
  <br>
  <a href="README.de.md">Deutsch</a> ·
  <strong>Español</strong> ·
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
  <strong>Prescripción de series, simulación física offline, corrección postural MediaPipe de 33 puntos con filtro One-Euro y verificación post-entreno — PWA HTTPS + APK Android firmado.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Descargar%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/PWA%20HTTPS-Abrir%20ahora-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">Inicio rápido</a> ·
  <a href="#operation-guide">Guía paso a paso</a> ·
  <a href="#workflow">Flujo</a> ·
  <a href="#benchmarks">Benchmarks</a> ·
  <a href="#verified-results">Pruebas</a> ·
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

## Puntos clave y métricas verificadas

- **Prescripción en 4 niveles y bloqueo de series (6 equipos, 9 ejercicios, ciclos de 4/8/12 semanas)**: Calcula IMC, RPE (5–9,5) y 1RM (55%–92%) con mapa muscular SVG interactivo y anillos de actividad.
- **Vista previa física sin subir fotos (malla bilineal local `36×48`, costo 0)**: Compara Antes/Después con deslizador en memoria local; modo opcional Gemini API con respaldo offline automático.
- **Esqueleto MediaPipe 33 puntos + filtro One-Euro (solo cuenta repeticiones con `>= 70%`)**: Selección automática del mejor lado, máquina de 5 estados con histéresis (`10°` / `650ms`), curva Sparkline de 60 cuadros y barra Tempo (`57,1% + 14,3% + 28,6% = 100,0%`).
- **Check-in con Ghost Overlay + PNG triple + CSV/PDF (porcentajes complementarios = `100,0%`)**: Alinea cada foto con tu silueta del día 1, grafica peso esperado vs. real y guarda todo localmente en `IndexedDB`.

> **Aviso no médico**: Esta herramienta open-source es solo para apoyo general de entrenamiento y no sustituye consejo médico ni fisioterapia.

---

<a id="quick-start"></a>
## Inicio rápido

### Android APK (v2.1.0)
1. Descarga el APK firmado: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4,00 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Instálalo en Android (habilita «Instalar apps desconocidas») y concede permiso de cámara. Los PNG y CSV se guardan directo en `Downloads`.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
Ábrelo al instante sin instalar: [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (añade a pantalla de inicio en iOS Safari o Android Chrome).

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
Descomprime el ZIP y haz doble clic en **`INSTALL.bat`** — detecta o instala Python 3.12 automáticamente y abre `http://localhost:8765/`.

---

<a id="operation-guide"></a>
## Guía visual numerada de operación de la app

### Paso 1: Datos corporales, músculos objetivo y bloqueo de series

![Paso 1: Datos corporales, músculos objetivo y bloqueo de series](assets/screenshots/guide-op-step1.png)

Introduce altura, peso, ciclo e intensidad; observa el mapa muscular iluminado y fija tus series objetivo.

### Paso 2: Foto base y deslizador de simulación física offline

![Paso 2: Foto base y deslizador de simulación física offline](assets/screenshots/guide-op-step2.png)

Toma o sube tu foto base (o usa el retrato demo) y desliza para comparar Antes y Después sin subir nada a la nube.

### Paso 3: Reconocimiento de equipo, esqueleto 33 puntos y Sparkline

![Paso 3: Reconocimiento de equipo, esqueleto 33 puntos y Sparkline](assets/screenshots/guide-op-step3.png)

Escanea o elige el equipo, inicia cámara o demo y completa repeticiones válidas (>= 70% de técnica).

### Paso 4: Foto alineada Ghost Overlay, peso y exportación PNG/CSV/PDF

![Paso 4: Foto alineada Ghost Overlay, peso y exportación PNG/CSV/PDF](assets/screenshots/guide-op-step4.png)

Alinea tu silueta, registra tu peso del día y descarga la tarjeta triple PNG, CSV o reporte PDF.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Interfaz móvil a una mano (440 × 956 @3x, 0 px de desborde horizontal, barra inferior fija)" width="320" /><br>
  <em>Interfaz móvil a una mano (440 × 956 @3x, 0 px de desborde horizontal, barra inferior fija)</em>
</p>

---

<a id="workflow"></a>
## Flujo y arquitectura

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
## Referencias GitHub y mejoras v2

v2 integra patrones probados de 12 repositorios open-source (`mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction`).

---

<a id="verified-results"></a>
## Resultados de prueba verificados (2027-01-01)

Probado en Chromium headless (`1440×900` y `440×956`): **0 errores**, **`overflowPx = 0`**, 10 pares complementarios sumando **`100,0%`**; APK verificado con `apksigner verify` (v1+v2+v3 PASS) y 12/12 assets SHA-256 idénticos.

---

<a id="faq"></a>
## Preguntas frecuentes (FAQ)

**Q: ¿Cómo actualizo una instalación existente?**  
En Windows ejecuta `installer\UPDATE_FROM_REPO.bat`; en Android descarga el último APK desde GitHub Releases.

**Q: ¿Por qué no suben las repeticiones válidas?**  
Colócate a `1,5–2 m` de la cámara con cuerpo completo visible, elige el equipo correcto y alcanza `>= 70%` de precisión postural.

**Q: ¿Se suben mis fotos a algún servidor?**  
No. Todo permanece 100% en tu dispositivo mediante `IndexedDB`.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

Distribuido bajo [MIT License](LICENSE). Consulta también [README.md](README.md) y [CHANGELOG.md](CHANGELOG.md).

<p align="center">
  <strong>Início rápido Android APK e Windows:</strong> Baixe o APK assinado <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4,00 MB) para Android, ou extraia o <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">ZIP Windows</a> e clique duas vezes em <code>INSTALL.bat</code> (<a href="#quick-start">guia</a>).<br>
  <strong>Instalação existente:</strong> Atualizar o GitHub <em>não</em> atualiza automaticamente sua pasta local nem o APK — execute <code>installer\UPDATE_FROM_REPO.bat</code> ou baixe a última <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">Release do GitHub</a>.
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
  <strong>Português (Brasil)</strong> ·
  <a href="README.vi.md">Tiếng Việt</a> ·
  <a href="README.id.md">Bahasa Indonesia</a> ·
  <a href="README.it.md">Italiano</a>
</p>

<p align="center">
  <img src="assets/app-icon.png" alt="AI Fitness Pose Coach v2 Icon" width="112" style="border-radius: 24px;" />
</p>

<h1 align="center">AI Fitness Pose Coach v2</h1>

<p align="center">
  <strong>Prescrição de séries, simulação corporal offline, correção postural MediaPipe de 33 pontos com filtro One-Euro e verificação pós-treino — PWA HTTPS + APK Android assinado.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Baixar%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/PWA%20HTTPS-Abrir%20agora-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">Início rápido</a> ·
  <a href="#operation-guide">Guia ilustrado</a> ·
  <a href="#workflow">Fluxo</a> ·
  <a href="#benchmarks">Benchmarks</a> ·
  <a href="#verified-results">Testes</a> ·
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

## Destaques e métricas verificadas

- **Prescrição em 4 níveis e séries travadas (6 equipamentos, 9 exercícios, 4/8/12 semanas)**: Calcula IMC, RPE (5–9,5) e 1RM (55%–92%) com mapa muscular SVG interativo e anéis de atividade.
- **Simulação física offline sem upload (malha bilinear local `36×48`, custo 0)**: Compare Antes/Depois com controle deslizante direto no navegador; modo Gemini API opcional com fallback offline automático.
- **Esqueleto MediaPipe 33 pontos + filtro One-Euro (conta repetições apenas com `>= 70%`)**: Seleção automática do melhor lado, contador de 5 estados com histerese (`10°` / `650ms`), Sparkline de 60 quadros e barra Tempo (`57,1% + 14,3% + 28,6% = 100,0%`).
- **Check-in com Ghost Overlay + PNG triplo + CSV/PDF (soma complementar = `100,0%`)**: Sobrepõe a silhueta do dia 1, compara peso esperado vs. real e salva tudo localmente no `IndexedDB`.

> **Aviso não médico**: Ferramenta open-source de apoio ao treino diário; não substitui avaliação médica nem fisioterapia.

---

<a id="quick-start"></a>
## Início rápido

### Android APK (v2.1.0)
1. Baixe o APK assinado: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4,00 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Instale no Android (ative «Instalar apps desconhecidos») e permita o uso da câmera. PNGs e CSVs são salvos diretamente em `Downloads`.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
Use agora sem instalar: [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (Safari iOS / Chrome Android → «Adicionar à tela inicial»).

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
Extraia o ZIP e dê duplo clique em **`INSTALL.bat`** — verifica/instala Python 3.12 automaticamente e abre `http://localhost:8765/`.

---

<a id="operation-guide"></a>
## Guia visual numerado de operação do app

### Passo 1: Dados corporais, músculos alvo e trava de séries

![Passo 1: Dados corporais, músculos alvo e trava de séries](assets/screenshots/guide-op-step1.png)

Informe altura, peso, semanas e intensidade; veja os músculos iluminados e trave suas séries.

### Passo 2: Foto base e controle deslizante de simulação

![Passo 2: Foto base e controle deslizante de simulação](assets/screenshots/guide-op-step2.png)

Tire ou envie uma foto (ou retrato demo) e compare Antes/Depois totalmente offline.

### Passo 3: Reconhecimento de equipamento, esqueleto 33 pontos e Sparkline

![Passo 3: Reconhecimento de equipamento, esqueleto 33 pontos e Sparkline](assets/screenshots/guide-op-step3.png)

Escaneie ou selecione o equipamento, ative a câmera ou demo e conte apenas repetições >= 70%.

### Passo 4: Foto Ghost Overlay, peso e exportação PNG/CSV/PDF

![Passo 4: Foto Ghost Overlay, peso e exportação PNG/CSV/PDF](assets/screenshots/guide-op-step4.png)

Alinhe-se à silhueta inicial, registre o peso e exporte o cartão PNG 1200px, CSV ou PDF.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Layout móvel para uma mão (440 × 956 @3x, 0 px de overflow horizontal, barra inferior fixa)" width="320" /><br>
  <em>Layout móvel para uma mão (440 × 956 @3x, 0 px de overflow horizontal, barra inferior fixa)</em>
</p>

---

<a id="workflow"></a>
## Fluxo e arquitetura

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
## Referências GitHub e otimizações v2

A v2 incorpora padrões comprovados de 12 projetos open-source (`mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction`).

---

<a id="verified-results"></a>
## Resultados verificados (2027-01-01)

Testado em Chromium headless (`1440×900` e `440×956`): **0 erros**, **`overflowPx = 0`**, 10 pares complementares somando **`100,0%`**; APK aprovado no `apksigner verify` (v1+v2+v3 PASS) com 12/12 arquivos SHA-256 idênticos.

---

<a id="faq"></a>
## Perguntas frequentes (FAQ)

**Q: Como atualizar uma instalação existente?**  
No Windows execute `installer\UPDATE_FROM_REPO.bat`; no Android baixe o APK mais recente em GitHub Releases.

**Q: Por que minhas repetições não foram contadas?**  
Fique a `1,5–2 m` da câmera com o corpo inteiro visível, selecione o equipamento correto e mantenha a postura `>= 70%`.

**Q: Minhas fotos são enviadas para algum servidor?**  
Não. Tudo permanece exclusivamente no `IndexedDB` do seu dispositivo.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

Licenciado sob [MIT License](LICENSE). Veja também [README.md](README.md) e [CHANGELOG.md](CHANGELOG.md).

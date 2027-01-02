<p align="center">
  <strong>Android APK &amp; Windows 빠른 시작:</strong> 서명된 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a>(4.26 MB)를 Android에 설치하거나 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">Windows ZIP</a> 압축 해제 후 <code>INSTALL.bat</code>을 더블클릭하세요(<a href="#quick-start">설치 안내</a>).<br>
  <strong>기존 설치 사용자 안내:</strong> GitHub 코드 업데이트는 이미 설치된 로컬 폴더나 APK를 자동 갱신하지 않습니다. <code>installer\UPDATE_FROM_REPO.bat</code> 또는 최신 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Releases</a>를 이용하세요.
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.zh-TW.md">繁體中文</a> ·
  <a href="README.ja.md">日本語</a> ·
  <strong>한국어</strong>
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

<h1 align="center">AI Fitness Pose Coach v2</h1>

<p align="center">
  <strong>온디바이스 운동 처방·세트 고정 × 오프라인 체형 시뮬레이션 × MediaPipe 33포인트 One-Euro 자세 교정 × 운동 후 3자 검증 (HTTPS PWA + 서명된 Android APK).</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20다운로드%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/HTTPS%20PWA-웹에서%20바로%20실행-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">빠른 시작</a> ·
  <a href="#operation-guide">번호별 조작 가이드</a> ·
  <a href="#workflow">워크플로</a> ·
  <a href="#benchmarks">벤치마크 최적화</a> ·
  <a href="#verified-results">검증 결과</a> ·
  <a href="#faq">FAQ</a> ·
  <a href="#star-history">Star History</a>
</p>

<p align="center">
  <img src="assets/hero-banner.png" alt="AI Fitness Pose Coach v2 Hero Banner" width="880" />
</p>

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1
```

> **iOS 설치 안내 (v2.1.0)**: 미서명 네이티브 [`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa) (3.95 MB, SHA-256 `80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`)는 Mac 없이 Windows의 무료 Sideloadly / AltStore로 개인 Apple ID 서명 후 설치할 수 있으며, iPhone Safari에서 HTTPS PWA를 3초 만에 홈 화면에 추가할 수도 있습니다.

---

## 핵심 성과 및 정량 지표

- **4단계 운동 강도 처방 및 세트 고정(6대 기구 · 9종 운동 · 4/8/12주)** : BMI, RPE(5–9.5), 1RM(55%–92%)을 자동 계산하고 양면 타깃 근육 발광 SVG 및 3중 액티비티 링으로 시각화합니다.
- **서버 업로드 없는 체형 미리보기(로컬 `36×48` 이중선형 메쉬, 쿼터 소모 0)** : 전신 사진을 기기 밖으로 보내지 않고 Before/After 슬라이더로 변화를 확인합니다(선택적 Gemini API 클라우드 모드 및 오프라인 자동 폴백 지원).
- **MediaPipe 33포인트 One-Euro 흔들림 방지 자세 교정(`≥ 70%` 정확도만 유효 카운트)** : One-Euro Filter, 양측 가시성 자동 선택, 5단계 히스테리시스 카운터(`10°` · `650ms`), 60프레임 각도 스파크라인 및 템포 바(`57.1% + 14.3% + 28.6% = 100.0%`).
- **운동 후 Ghost Overlay 정렬 촬영 + 3자 비교 PNG + CSV/PDF 내보내기(상보 지표 합계 `100.0%`)** : 첫날 윤곽선을 겹쳐 같은 거리로 촬영하고 예상·실측 체중 이중 곡선과 함께 로컬 `IndexedDB`에 안전하게 보관합니다.

> **비의료 고지**: 본 앱은 일상 운동 보조용 오픈소스 도구이며 의학적 진단이나 물리치료를 대체하지 않습니다.

---

<a id="quick-start"></a>
## 빠른 시작

### Android APK (v2.1.0)
1. 서명된 APK 다운로드: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4.26 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Android에서 설치(출처를 알 수 없는 앱 허용) 후 카메라 권한을 승인하세요. PNG/CSV는 `Downloads` 폴더에 바로 저장됩니다.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
설치 없이 바로 실행: [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (iPhone Safari '공유 → 홈 화면에 추가' / Android Chrome '홈 화면에 추가').

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
ZIP 압축 해제 후 **`INSTALL.bat`**을 더블클릭하면 Python 3 확인/자동 설치 후 `http://localhost:8765/`가 자동 실행됩니다.

---

<a id="operation-guide"></a>
## 번호별 앱 조작 가이드 (실제 화면 스크린샷)

### 1단계: 신체 수치 입력, 타깃 근육 확인 및 표준 세트 고정

![1단계: 신체 수치 입력, 타깃 근육 확인 및 표준 세트 고정](assets/screenshots/guide-op-step1.png)

키·체중·목표 주수를 입력하고 4단계 강도와 기구를 선택하면 타깃 근육 SVG와 목표 세트가 즉시 계산됩니다.

### 2단계: 기준 사진 촬영 및 오프라인 체형 시뮬레이션 슬라이더

![2단계: 기준 사진 촬영 및 오프라인 체형 시뮬레이션 슬라이더](assets/screenshots/guide-op-step2.png)

카메라 촬영, 사진 업로드 또는 데모 인물로 기준 이미지를 불러온 뒤 슬라이더로 Before/After를 비교합니다.

### 3단계: 기구 인식, 33포인트 One-Euro 골격 교정 및 스파크라인

![3단계: 기구 인식, 33포인트 One-Euro 골격 교정 및 스파크라인](assets/screenshots/guide-op-step3.png)

기구를 촬영하거나 선택한 뒤 카메라/데모 훈련을 시작하세요. 자세 정확도 70% 이상일 때만 유효 횟수가 올라갑니다.

### 4단계: Ghost Overlay 정렬 촬영, 체중 기록 및 PNG/CSV/PDF 내보내기

![4단계: Ghost Overlay 정렬 촬영, 체중 기록 및 PNG/CSV/PDF 내보내기](assets/screenshots/guide-op-step4.png)

반투명 기준 윤곽에 맞춰 촬영하고 당일 체중을 입력하면 3자 비교 PNG, CSV 로그, PDF 리포트를 즉시 내보냅니다.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="모바일 한 손 조작 UI (440 × 956 @3x 가로 넘침 0px, 하단 고정 탭 바)" width="320" /><br>
  <em>모바일 한 손 조작 UI (440 × 956 @3x 가로 넘침 0px, 하단 고정 탭 바)</em>
</p>

---

<a id="workflow"></a>
## 워크플로 및 아키텍처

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
## GitHub 레퍼런스 및 v2 최적화

v2는 `mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction` 등 12개 오픈소스 모범 사례를 반영했습니다.

---

<a id="verified-results"></a>
## 검증된 테스트 결과 (2027-01-01)

Headless Chromium(`1440×900` & `440×956`) 실측: **콘솔/페이지/HTTP 오류 0**, 모든 탭 **`overflowPx = 0`**, 10개 상보 지표 합계 **`100.0%`**; APK `apksigner verify`(v1+v2+v3 PASS) 및 내장 12개 웹 자산 SHA-256 100% 일치.

---

<a id="faq"></a>
## 자주 묻는 질문 (FAQ)

**Q: 기존 설치 버전은 어떻게 업데이트하나요?**  
GitHub 변경 사항은 로컬 폴더나 APK에 자동 반영되지 않습니다. Windows는 `installer\UPDATE_FROM_REPO.bat`, Android는 Releases에서 최신 APK를 설치하세요.

**Q: 횟수가 올라가지 않는 이유는 무엇인가요?**  
카메라에서 `1.5–2 m` 떨어져 전신이 보이게 서고, 선택한 기구와 동작을 맞춘 뒤 가동범위를 채워 자세 점수 `≥ 70%`를 달성하세요.

**Q: 사진이나 체중이 외부 서버로 전송되나요?**  
아니요. 모든 데이터는 기기 내부 `IndexedDB`에만 저장됩니다.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

[MIT License](LICENSE)로 배포됩니다. 영문 문서는 [README.md](README.md), 변경 내역은 [CHANGELOG.md](CHANGELOG.md)을 참고하세요.

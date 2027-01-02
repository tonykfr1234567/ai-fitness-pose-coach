<p align="center">
  <strong>Android APK 与 Windows 快速开始：</strong>Android 手机直接下载已签名 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a>（4.26 MB），或下载 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">Windows ZIP</a> 解压后双击 <code>INSTALL.bat</code>（<a href="#quick-start">安装指南</a>）。<br>
  <strong>已有安装更新提醒：</strong>更新 GitHub 源码<em>不会</em>自动更新已安装的本地文件夹或 APK —— 请运行 <code>installer\UPDATE_FROM_REPO.bat</code> 或前往 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Releases</a> 获取最新版。
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <strong>简体中文</strong> ·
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

<h1 align="center">AI 健身姿势教练 v2（AI Fitness Pose Coach）</h1>

<p align="center">
  <strong>处方组数锁定 × 离线体态成果模拟 × MediaPipe 33 点一欧元防抖骨架校正 × 练后对齐拍照三方验收 —— 同时提供在线 HTTPS PWA 与离线签名 Android APK。</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20一键下载%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/在线%20HTTPS%20免安装-立即体验-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">快速开始</a> ·
  <a href="#operation-guide">编号操作手法</a> ·
  <a href="#workflow">运作流程</a> ·
  <a href="#benchmarks">参考优化</a> ·
  <a href="#verified-results">实测验证</a> ·
  <a href="#faq">常见问题</a> ·
  <a href="#star-history">Star History</a>
</p>

<p align="center">
  <img src="assets/hero-banner.png" alt="AI Fitness Pose Coach v2 Hero Banner" width="880" />
</p>

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1
```

> **iOS 安装说明（v2.1.0）**：支持下载未签名原生 [`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa)（3.95 MB，SHA-256 `80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`），无需 Mac，可在 Windows 用免费 Sideloadly / AltStore 以个人 Apple ID 签名装入 iPhone；或直接用 iPhone Safari 打开 HTTPS 网址 3 秒添加到主屏幕（永不过期）。

---

## 核心亮点与量化指标（前因 → 对策 → 后果）

- **4 级量化强度处方与标准组数锁定（6 大器材、9 项动作、4/8/12 周周期）**：自动计算 BMI、RPE（5–9.5）与 1RM（55%–92%）目标负重，搭配正/背面互动目标肌群发光图与 SVG 三圆环仪表。
- **零上传离线体态模拟（本地 `36×48` 双线性网格，0 额度消耗）**：无需上传全身照即可左右拖动滑杆预览肩背扩展（`+2.0%～+7.5%`）与腰腹收紧（`-2.5%～-9.5%`），并支持选填 Gemini API 云端渲染且断网自动降级。
- **MediaPipe 33 点一欧元防抖骨架校正（`≥ 70%` 才算有效次数）**：内置 One-Euro Filter、双侧可见度自动择优、5 阶段迟滞防误判计数（`10°` 迟滞带 + `650ms` 防抖）、实时 60 帧角度波形 Sparkline 与 Tempo 节拍条（`57.1% + 14.3% + 28.6% = 100.0%`）。
- **练后 Ghost Overlay 对齐拍照 + 三方 PNG + CSV/PDF 导出（互补百分比严格 = `100.0%`）**：叠加第一天半透明轮廓对齐自拍，自动合成 `1200px` 三方对比图卡与预期/实测双折线体重图，全部数据 100% 留存本地 `IndexedDB`。

> **非医疗声明**：本应用为开源自主健身辅助工具，仅供日常训练参考，不构成医疗诊断或物理治疗建议。

---

<a id="quick-start"></a>
## 快速开始

### Android APK (v2.1.0)
1. 直接下载签名 APK：[**`AI-Fitness-Coach-v2.1.0.apk`（v2.1.0 · 4.26 MB）**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk)（SHA-256：`428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`，v1+v2+v3 签名已验证）。
2. 在 Android 手机点击安装（如提示请开启「允许安装未知应用」），授权**相机权限**即可使用；导出的 PNG 与 CSV 自动保存至手机 `Downloads` 目录。

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
免安装直连：[**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/)（iPhone Safari 点击「分享 → 添加到主屏幕」，Android Chrome 点击「添加到主屏幕」即可全屏离线使用）。

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
下载并解压仓库 ZIP 后双击 **`INSTALL.bat`**，自动检测或通过 `winget` 安装 Python 3.12 并打开 `http://localhost:8765/`。

---

<a id="operation-guide"></a>
## APP 四步骤编号操作手法截图

### 步骤 ①：输入身体数据、检视目标肌群并锁定标准组数

![步骤 ①：输入身体数据、检视目标肌群并锁定标准组数](assets/screenshots/guide-op-step1.png)

填写身高/体重/训练周期，选择 4 级强度与器材，确认互动目标肌群发光图与锁定组数后进入下一步。

### 步骤 ②：拍摄基准照并用滑杆预览离线模拟成果

![步骤 ②：拍摄基准照并用滑杆预览离线模拟成果](assets/screenshots/guide-op-step2.png)

自拍、上传照片或加载示范人像，一键运行本地 36×48 网格雕塑并左右拖动滑杆对比 Before / After。

### 步骤 ③：拍器材自动识别、33 点防抖骨架纠错与波形监测

![步骤 ③：拍器材自动识别、33 点防抖骨架纠错与波形监测](assets/screenshots/guide-op-step3.png)

识别或手动切换 6 大器材，开启真实相机或互动示范，紧盯 One-Euro 角度波形 Sparkline 与 Tempo 节拍，姿势 ≥ 70% 计入有效次数。

### 步骤 ④：Ghost Overlay 对齐拍照、体重验收与 PNG/CSV/PDF 导出

![步骤 ④：Ghost Overlay 对齐拍照、体重验收与 PNG/CSV/PDF 导出](assets/screenshots/guide-op-step4.png)

开启半透明基准对齐框拍摄练后照，填写当日体重，一键导出 1200px 三方对比 PNG、CSV 历史与防截断 PDF 报告。


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="手机直向单手界面（440 × 956 @3x 实测零横向溢出，底部固定拇指导航栏）" width="320" /><br>
  <em>手机直向单手界面（440 × 956 @3x 实测零横向溢出，底部固定拇指导航栏）</em>
</p>

---

<a id="workflow"></a>
## 运作流程与架构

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
## GitHub 标杆参考与 v2 优化对照

v2 融合了 12 个 GitHub 开源标杆的设计精髓：`mediapipe`、`openGym`、`tfjs-models`、`workout-cool`、`wger`、`ryot`、`free-exercise-db`、`OpenStrap/edge`、`Good-GYM`、`MuscleMap`、`OneEuroFilter` 与 `Exercise-Correction`，将防抖滤波、自动选边、迟滞计数、肌群热图、三圆环与 Android `WebViewAssetLoader` 安全相机桥接完整落地。

---

<a id="verified-results"></a>
## 实测数据与 APK 签名验收（2027-01-01）

无头 Chromium（桌面 `1440×900` + 手机 `440×956`）闭环实测：**0 控制台/页面/HTTP 错误**、全视图 **`overflowPx = 0`**、10 组互补百分比严格 **`100.0%`**、Angle Sparkline `9,460` 非零像素；Android APK 通过 `apksigner verify`（v1+v2+v3 PASS），内置 12 个 Web 资产 SHA-256 逐字节吻合。

---

<a id="faq"></a>
## 常见问题（FAQ）

**Q: 如何更新已安装的本地版或 APK？**  
GitHub 更新不会自动覆盖本地目录或手机 App；Windows 请运行 `installer\UPDATE_FROM_REPO.bat`，Android 请从 Releases 下载新版 APK。

**Q: 为什么动作没计入有效次数？**  
请退后 `1.5–2 m` 让全身入镜、选对上方器材并确保动作幅度与姿态标准度达到 `≥ 70%`。无摄像头可直接点击「启动互动骨架示范训练」。

**Q: 照片和体重会上传服务器吗？**  
完全不会。所有照片与记录均保存在设备本地 `IndexedDB`，零后端收集。

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

本项目采用 [MIT License](LICENSE) 开源发布。完整繁中手册请见 [README.zh-TW.md](README.zh-TW.md)，版本历史见 [CHANGELOG.md](CHANGELOG.md)。

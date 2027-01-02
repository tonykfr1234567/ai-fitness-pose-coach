<p align="center">
  <strong>Android ＋ iOS 雙平台與 Windows 快速開始（v2.1.0）：</strong>Android 直接下載已簽章的 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a>（4.26 MB）；iPhone 可下載未簽章原生 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><code>AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa</code></a>（3.95 MB，免 Mac 用免費 Sideloadly／AltStore 裝入）或直接用 Safari 3 秒加入 <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/">線上 HTTPS 主畫面</a>（<a href="#快速開始">安裝指南</a>）。<br>
  <strong>既有安裝更新提醒：</strong>更新 GitHub 原始碼<em>不會</em>自動更新你電腦或手機上已安裝的舊版程式——請執行 <code>installer\UPDATE_FROM_REPO.bat</code> 或前往 <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Releases</a> 下載新版安裝檔（<a href="#常見問題-faq">更新說明</a>）。
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <strong>繁體中文</strong> ·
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
  <img src="assets/app-icon.png" alt="AI 健身姿勢教練 v2 應用程式圖示" width="112" style="border-radius: 24px;" />
</p>

<h1 align="center">AI 健身姿勢教練 v2.1（AI Fitness Pose Coach）</h1>

<p align="center">
  <strong>3 秒極簡開練 × AI 自動判斷動作 × 3D 斜側防透視 33 點骨架糾正 × 奶油白 Bento／深夜純黑雙主題 × 真人寫實示範與 Google 設定檔備份——同步提供 Android 簽章 APK、iOS 原生 IPA 與線上 HTTPS PWA。</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20一鍵下載%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="一鍵下載 Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20原生%20IPA%20(未簽章)-v2.1.0%20下載%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="下載 iOS 未簽章 IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/iPhone%20Safari%20免裝-3%20秒線上%20HTTPS-f97316?style=for-the-badge&logo=safari&logoColor=white" alt="立即開啟線上 HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/支援平台-Android%20APK%20%7C%20iOS%20IPA%20%26%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="支援平台" />
  <img src="https://img.shields.io/badge/姿勢引擎-MediaPipe%2033點%203D%20%2B%20AI自動判動作-0891b2?style=flat-square" alt="姿勢引擎" />
  <img src="https://img.shields.io/badge/隱私架構-100%25%20本機%20IndexedDB%20%2B%20Google備份-059669?style=flat-square" alt="隱私架構" />
  <img src="https://img.shields.io/badge/說明書-12%20國語言-6366f1?style=flat-square" alt="12 國語言" />
  <img src="https://img.shields.io/badge/授權-MIT-f59e0b?style=flat-square" alt="MIT 授權" />
</p>

<p align="center">
  <a href="#快速開始">快速開始</a> ·
  <a href="#app-四步驟編號操作手法圖文教學">編號操作手法教學</a> ·
  <a href="#運作流程與系統架構">運作流程</a> ·
  <a href="#github-參考專案與-v2-優化對照表">參考優化對照</a> ·
  <a href="#功能總表">功能</a> ·
  <a href="#端到端實測數據與簽章驗證">實測驗證</a> ·
  <a href="#常見問題-faq">常見問題</a> ·
  <a href="#專案檔案樹與文件">檔案與文件</a> ·
  <a href="#star-history">Star History</a>
</p>

<p align="center">
  <img src="assets/hero-banner.png" alt="AI 健身姿勢教練 v2 OLED 暗黑質感英雄主視覺" width="880" />
</p>

<p align="center">
  <img src="assets/screenshots/real-demo-03c-wrong-vs-correct.png" alt="相機即時抓錯警示 vs 修正標準深蹲綠燈計次 — AI 生成虛擬示範人物 × 真實 MediaPipe 33 點骨架實測" width="900" />
</p>

<p align="center">
  <em><strong>相機即時抓錯與修正實測</strong>（AI 生成虛擬示範人物 × 100% 本機 MediaPipe 33 點骨架＋3D 斜側防透視校正）：左圖抓到蹲太淺（<code>121°</code>）＋低頭過度前傾，立刻亮紅框（<code>60.5%</code>）＋語音糾正且不計次；右圖照提示修正至大腿平行（<code>86°～88°</code>），立即轉翠綠（<code>98.5%</code>）＋有效次數 <code>+1</code>。完整 6 張真人感步驟圖文教學請見：<a href="實操圖文說明書_真人示範版.md"><code>實操圖文說明書_真人示範版.md</code></a>。</em>
</p>

```powershell
# Windows 命令列一鍵檢查環境並啟動本機伺服器（純 Python 3 標準庫，零 pip／npm 套件依賴）
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1
```

---

## 一、核心重點與量化成果（前因 → 對策 → 後果）

這是一套打開手機或電腦就能直接上陣的**漸進式網頁應用程式（Progressive Web App，PWA：免逛商店、開網頁就能裝到主畫面且支援離線運作的應用）**，並在 v2 同步推出已簽章的**原生 Android 離線安裝包（Android Package，APK：可直接安裝在 Android 手機上的應用程式封裝檔）**。

- **4 級量化強度處方與標準組數鎖定（涵蓋 6 大類器材、9 項核心動作、4／8／12 週週期試算）**：
  - **前因**：自己去健身房或在家運動最常憑感覺抓組數與重量，練太輕沒變化，練太猛又容易過度疲勞受傷。
  - **對策**：依身高與體重自動換算**身體質量指數（Body Mass Index，BMI：用來評估體位落點的基礎指標）**，對應 4 級**自覺運動強度（Rating of Perceived Exertion，RPE 5–9.5：運動當下自己感覺有多費力的 1 到 10 分量表）**與**單次最大肌力（One-Repetition Maximum，1RM 55%–92%：標準姿勢下全力只能舉起 1 下的最大重量百分比）**，搭配互動式**正／背面目標肌群發光圖**與 **SVG 三圓環儀表**，開練前就把「標準組數 × 每組標準次數」鎖定清楚。
  - **後果**：每次開練都有明確的建議負重（kg）、組間休息秒數、單次預估熱量消耗與逐週預期體重曲線，不再憑感覺亂練。

- **開練前離線體態成果模擬（本機 `36×48` 雙線性網格雕塑，0 額度費用、照片 0 上傳）**：
  - **前因**：體態變化需要 4 到 12 週才明顯，初期看不到目標很容易放棄；但把全身照傳到外部陌生網站又擔心隱私外洩。
  - **對策**：預設以本機**雙線性變形網格（Bilinear Mesh Grid：把照片切成細密網格、只平滑調整肩背與腰腹線條而不拉歪背景的影像技術）**，依處方預估的增肌與減脂量即時算出肩背擴展（`+2.0%～+7.5%`）與腰腹收緊（`-2.5%～-9.5%`）效果；進階使用者也可選填自己的 Gemini **應用程式介面金鑰（API Key：連線呼叫雲端人工智慧模型的專屬密碼）**切去雲端渲染，斷網或額度用完會自動退回本機離線保底。
  - **後果**：第一天就能左右拖曳滑桿直觀預覽「現在 vs. 達標後」，所有照片全程留在你自己的裝置記憶體與本機資料庫。

- **MediaPipe 33 點一歐元防抖骨架校正（姿勢標準度 `≥ 70%` 才算有效次數，徹底消除抖動假次數）**：
  - **前因**：獨自做深蹲、硬舉或臥推時看不到側面角度，一般網頁骨架追蹤又常在靜止時亂抖、側拍被遮擋就亂跳次數。
  - **對策**：在 `js/equipment-pose.js` 實作**一歐元濾波器（One-Euro Filter：動作慢時加強平滑除抖、發力快時降低延遲不拖影的動態濾波演算法）**（骨架座標 `minCutoff=1.2, beta=0.007`；關節角度 `minCutoff=1.0, beta=0.015`）、**雙側可見度加權自動擇優（Auto Best-Side Selection，含 `0.08` 遲滯防閃跳與 `< 0.50` 遮擋保留上幀）**，以及 **5 階段遲滯計次狀態機**（`10°` 遲滯帶＋`650ms` 最短單次防抖），搭配即時 60 幀 **關節角度波形圖（Angle Sparkline）**與 **Tempo 三段節拍條**（離心 `57.1%` ＋ 底停 `14.3%` ＋ 向心 `28.6%` ＝ `100.0%`）。
  - **後果**：姿勢標準度達 `70%` 以上才計入 1 下有效次數，動作太淺或左右歪斜馬上亮警示＋中文語音提醒該調整幾度，杜絕偷懶代償。

- **練後強制對齊拍照 ＋ 三方體態比對卡 ＋ CSV／PDF 匯出（全部互補百分比精確等於 `100.0%`）**：
  - **前因**：平常自拍站遠站近角度不一，根本看不出體態有沒有進步；單看一天體重起伏也很難判斷長期趨勢。
  - **對策**：做完標準組數自動切到練後驗收，取景窗疊加**半透明基準對齊框（Ghost Overlay：把第一天基準照的淡淡輪廓疊在鏡頭畫面上，幫你每次都站回一樣的位置與距離）**，填入當日體重後自動產出 `1200px` 三欄式 PNG 對比卡（初始基準照 vs. 預期模擬照 vs. 今日實拍照）、預期與實測雙折線體重圖，並支援一鍵匯出 **CSV 歷史紀錄**與防跨頁切斷的 **PDF 完整報告**。所有互補指標（目標達成率＋剩餘距離、輪廓貼合率＋尚差幅度、組數完成率＋未完成率、姿勢合格率＋待調整率）皆由程式鎖定同一基準驗算加總為 **`100.0%`**。
  - **後果**：每次練完 30 秒就拿到一份可存檔追蹤的視覺與體重成績單，APK 版更透過原生橋接直存手機 `Downloads` 資料夾。

> **非醫療聲明**：本工具為開源自主健身輔助系統，所提供的訓練處方、建議負重、模擬體態與姿勢角度提醒僅供日常運動參考，不構成醫療診斷或物理治療建議。運動過程中若有任何刺痛或頭暈，請立即停止並諮詢專業醫師或合格教練。

---

## 二、v2 核心優點總整理

| 圖示 | 核心優點 | 一句白話說明 |
| :---: | :--- | :--- |
| 📱 | **Android 簽章 APK ＋ iOS 原生 IPA ＋ 線上 HTTPS** | Android 一鍵裝 `4.26 MB` 離線 APK（v1+v2+v3 簽章）；iPhone 免 Mac 可用 Sideloadly／AltStore 裝 `3.95 MB` 原生 `.ipa`，或用 Safari 3 秒加入主畫面永不過期。 |
| 🤖 | **3 秒極簡開練 ＋ AI 自動判斷訓練動作** | 首屏只要填身高、體重、選強度，一按就開鏡頭！AI 自動偵測你正在練深蹲、伏地挺身、硬舉、肩推或彎舉，自動切安全角度與語音糾正。 |
| 🎯 | **3D 斜側防透視 ＋ 一歐元防抖雙側擇優** | 加入 `worldLandmarks` 3D 斜側角度校正，手機擺斜側 `30°～60°` 也不誤判；靜止穩如泰山、快速發力零拖影。 |
| 🎨 | **奶油白 Bento 觸覺美學 ＋ 深夜純黑一鍵切換** | 告別廉價紫青霓虹！預設清爽奶油白卡片＋純黑膠囊主按鈕＋48 條垂直刻度波形尺與懸浮毛玻璃底欄，右上角一鍵切純黑模式，並全面改用真人寫實示範圖（0 漫畫小人）。 |
| ☁️ | **個人設定檔 1 秒備份／還原到 Google** | 免設定憑證即可把身高／體重／強度／打卡紀錄打包為 `AI_Fitness_Coach_Profile.json` 透過手機分享列秒存 Google 雲端硬碟 App，也支援選填個人 Google OAuth Client ID 直存。 |
| 🔒 | **100% 本機隱私零上傳（IndexedDB）** | 不必註冊登入、無外部後台資料庫，全身照與體重全程存在你自己的裝置上。 |
| 📤 | **PNG 圖卡＋CSV＋防切斷 PDF 三合一匯出** | Android 經 `MediaStore.Downloads` 直存下載夾，iOS 經原生 `iosBridge` 喚起系統分享與列印／另存 PDF。 |

---

## 快速開始

### 方式 1：Android 手機直接安裝離線 APK（`v2.1.0`，Android 最推薦）

1. 直接點下方連結下載官方簽章 Release 安裝檔：
   - **一鍵下載 APK**：[**`AI-Fitness-Coach-v2.1.0.apk`（v2.1.0 · 4.26 MB）**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk)
   - **SHA-256 雜湊校驗碼**：`428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`
   - **套件與簽章規格**：`com.fitnesscoach.ai`（`versionCode=3`, `versionName=2.1.0`, `minSdk=26`, `targetSdk=34`，`apksigner verify` v1+v2+v3 三重簽章通過，完整打包 17 個最新 Web 資產）。
2. 在手機「下載」資料夾點開 `AI-Fitness-Coach-v2.1.0.apk`；若系統提示安全阻擋，點「設定 → 允許安裝未知應用程式」後按安裝。
3. 開啟 **AI健身姿勢教練** 並允許**相機權限**即可直接開練。匯出的三方對比 PNG 與 CSV 會直接存進手機的 **`Downloads`** 資料夾，PDF 會自動喚起 Android 原生列印／另存 PDF 畫面。

### 方式 2：iPhone / iOS 雙方案（Safari 3 秒免重簽安裝，或免 Mac 裝原生 `.ipa`）

> **老實說在前面**：本次 `v2.1.0` 已於 GitHub Actions `macos-15`（Xcode 16）真實編出 ARM64 原生 SwiftUI **未簽章 `.ipa`**。因為蘋果規定未上架 App Store 的 `.ipa` 必須用個人 Apple ID 簽章才能裝進實機，iPhone 用戶有以下兩種免 Mac 的簡單裝法：

#### 裝法 2A：iPhone Safari 3 秒原生體驗（最推薦，免電腦、免每 7 天重簽！）
1. 用 iPhone 相機掃描下方 QR Code，或直接用 **Safari** 打開 [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/)。
2. 點底部中央 **「分享」**（`↑`）→ 往下滑點 **「加入主畫面」** → **「新增」**。
3. 桌面立刻出現 `180×180` 圓角圖示，打開就是全螢幕原生體驗（支援瀏海／動態島安全區、內嵌鏡頭、語音解鎖與 Service Worker 離線快取），完全不需每 7 天重簽。

#### 裝法 2B：免 Mac 把原生 `.ipa` 裝進 iPhone（Windows 免費 Sideloadly ／ AltStore）
1. 下載 Xcode 16 實編未簽章原生安裝包：
   - **一鍵下載 iOS IPA**：[**`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`（v2.1.0 · 3.95 MB）**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa)
   - **SHA-256 雜湊校驗碼**：`80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`
   - **規格說明**：`com.fitnesscoach.ai`（`v2.1.0 (3)`，ARM64 實編 Mach-O、內建零依賴 `LocalAssetServer` 本機伺服器與 `iosBridge` 原生分享／列印／狀態列主題連動）。
2. 在 Windows 電腦安裝免費的 **[Sideloadly](https://sideloadly.io/)** 或 **[AltStore](https://altstore.io/)**（需先裝蘋果官網版 iTunes／iCloud），用 USB 線接上 iPhone。
3. 把 `AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa` 拖進 Sideloadly，輸入自己的個人 **Apple ID** 進行本機簽章並按 **Start**（免費 Apple ID 有效 7 天可隨時重簽，付費開發者帳號有效 1 年）。
4. 裝完後到 iPhone「設定 → 一般 → VPN 與裝置管理」點自己的 Apple ID 按 **「信任」**，即可直接點開桌面 **AI健身姿勢教練** 原生 App！

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="手機掃碼直接開啟 AI 健身姿勢教練 v2.1 HTTPS 安全網址" width="320" />
</p>

- **Android（Chrome）**：點右上角「`⋮`」→ **「加到主畫面／安裝應用程式」**。

### 方式 3：Windows 電腦雙擊一鍵啟動

1. 下載本專案 ZIP 並解壓縮（或 `git clone https://github.com/tonykfr1234567/ai-fitness-pose-coach.git`）。
2. 直接滑鼠左鍵**雙擊 `INSTALL.bat`**。
3. 腳本會自動排除 Windows 商店空殼 Python、檢查 Python 3（若沒裝會自動透過 `winget` 安裝 Python 3.12），並在 1 秒內啟動 `http://localhost:8765/`（若連接埠被佔用會自動切換 `8766`、`8767`...）自動打開瀏覽器。

```powershell
# 只檢查環境與 10 個核心檔案是否完整（不開瀏覽器）
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1 --check

# 背景靜默啟動（不自動彈出瀏覽器視窗）
python ./installer/launch_server.py --no-browser --port 8765

# 開放同一個 Wi-Fi 區網內其他裝置連線
python ./installer/launch_server.py --lan --port 8765
```

---

## APP 四步驟編號操作手法圖文教學（AI 虛擬示範人物實操版）

下面完整展示以 **AI 生成虛擬示範人物**在真實 App 上走完四步驟的**帶編號實操截圖**（含真實 MediaPipe 33 點骨架抓錯與修正實測），完整白話教學與手機架設清單請見 [**《實操圖文說明書_真人示範版.md》**](實操圖文說明書_真人示範版.md)。

### 步驟 ①：輸入身體數據、檢視發光目標肌群並鎖定標準組數

![步驟一真人感實操示範圖：身體數據輸入、組數鎖定與目標肌群檢核](assets/screenshots/real-demo-01-setup.png)

1. **填寫基本資料與週期**：輸入身高（cm）、目前體重（kg）、訓練目標（增肌減脂／減脂／增肌）、週期（4／8／12 週）與每週訓練天數（2～6 天）。
2. **選 4 級強度與今日器材動作**：點選強度卡片與器材後，觀察畫面中的**正／背面互動目標肌群圖**是否亮起你想練的部位（翠綠＝主肌群、青色＝協同穩定肌群）。
3. **鎖定「標準組數 × 每組次數」**：依當天體力微調組數與次數，確認右側 **SVG 三圓環**與建議負重（kg）、期末預期體重無誤後，點下一步進入步驟 ②。

<details>
<summary>點此展開查看步驟 ① 乾淨全螢幕實機截圖</summary>

![步驟一乾淨實機截圖](assets/screenshots/step1-prescription.png)

</details>

---

### 步驟 ②：拍訓練前基準照、離線雕塑並用滑桿預覽預期成果

![步驟二真人感實操示範圖：基準照取得、一鍵體態模擬與左右滑桿檢視](assets/screenshots/real-demo-02-baseline-sim.png)

1. **取得基準全身／半身照**：點「📷 開啟相機倒數自拍」或「📁 上傳本機照片」；如果電腦沒接鏡頭想先試用，直接點 **「🧍 載入標準示範人像」**。
2. **一鍵生成預期成果模擬照**：點擊 **「✨ 生成預期健身成果模擬照」**，預設走本機 `36×48` 雙線性網格離線雕塑，零花費且照片完全不離開本機。
3. **左右拖曳滑桿對比並儲存基準檔**：按住中間滑桿左右拖拉比對 `Before（現在）↔ After（目標週數後）`，確認預估增肌／減脂數據後自動寫入本機 `IndexedDB` 供步驟 ④ 比對。

<details>
<summary>點此展開查看步驟 ② 乾淨全螢幕實機截圖</summary>

![步驟二乾淨實機截圖](assets/screenshots/step2-simulation.png)

</details>

---

### 步驟 ③：真實相機 33 點防抖骨架——錯誤深蹲紅燈警示 vs. 修正標準綠燈計次

![步驟三A真人感實操示範圖：錯誤深蹲紅框警示、語音提醒修正與未達標不計次](assets/screenshots/real-demo-03a-wrong-posture.png)

![步驟三B真人感實操示範圖：修正為標準深蹲後骨架轉翠綠且有效次數加一](assets/screenshots/real-demo-03b-correct-posture.png)

1. **辨識或切換器材**：把鏡頭對準眼前器材按「🔍 拍器材自動辨識」，或直接點上方 6 大器材快速標籤切換，並依需求開關「🔊 語音教練」。
2. **開啟真實鏡頭或互動示範**：點「📹 開啟真實相機訓練」並退後 `1.5～2 公尺` 讓頭到腳踝完整入鏡（沒鏡頭可點 **「▶️ 啟動互動骨架示範訓練」**）。
3. **盯緊大數字、波形曲線與 Tempo 節拍完成組數**：
   - 確認左上角 **`One-Euro・雙側加權`** 穩定運作，觀察即時 **60 幀角度波形圖（Sparkline）**是否落進綠色目標安全帶與 **Tempo 三段節拍條**。
   - **姿勢標準度 `≥ 70%`**：完整起落計入 **1 下有效次數**，滿 1 組自動啟動休息倒數。
   - **姿勢標準度 `< 70%`**：記為無效次數並立刻跳出大字體修正提示＋中文語音糾正；全部組數完成後自動跳轉步驟 ④。

<details>
<summary>點此展開查看步驟 ③ 乾淨全螢幕實機截圖</summary>

![步驟三乾淨實機截圖](assets/screenshots/step3-pose-coach.png)

</details>

---

### 步驟 ④：開啟 Ghost Overlay 對齊拍照、登錄體重並匯出 PNG／CSV／PDF

![步驟四真人感實操示範圖：Ghost Overlay 對齊拍照、體重驗收與 PNG／CSV／PDF 匯出](assets/screenshots/real-demo-04-post-checkin.png)

1. **開啟半透明基準對齊框拍照**：讓肩膀與腰線對準第一天基準照的淡淡輪廓（消除站遠站近誤差），拍下今日練後實拍照（或上傳／載入示範照）。
2. **填入今日練後體重並產出三方報告**：輸入實測體重（kg）按 **「📊 產出三方成效＆體重比對報告」**，系統同步呈現並排三方照、雙折線體重趨勢圖與四組嚴格加總 `100.0%` 的量化進度條。
3. **一鍵下載與匯出保存**：點擊下載 **`1200px` 三方對比圖卡 PNG**、匯出完整 **CSV 歷史紀錄**，或開啟防切斷排版的 **PDF 報告**列印／存檔。

<details>
<summary>點此展開查看步驟 ④ 乾淨全螢幕實機截圖</summary>

![步驟四乾淨實機截圖](assets/screenshots/step4-checkin-compare.png)

</details>

---

### 手機直向單手操作介面（440 × 956 @3x 實測零橫向溢位）

<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="手機直向 OLED 暗黑介面與底部固定拇指導覽列" width="340" />
</p>

- 在螢幕寬度 `<= 768px` 的手機上，頂部頁籤會自動收合並改由**底部固定拇指導覽列**接手單手切換 4 步驟，保留底欄安全區（`safe-area-inset-bottom`），健身房單手滑動完全不卡手。

---

## 運作流程與系統架構

```mermaid
flowchart LR
    A["步驟 ① 處方與標準組數鎖定<br/>BMI · RPE/1RM · 雙面肌群圖"] --> B["步驟 ② 基準照與體態成果模擬<br/>本機 36x48 網格（選填 Gemini）"]
    B --> C["步驟 ③ 拍器材＋33 點防抖骨架<br/>One-Euro · 雙側擇優 · 5 態計次"]
    C --> G{"姿勢標準度 >= 70%？"}
    G -- "否 (< 70%)" --> F["大字警示＋中文語音糾正<br/>計入無效次數"]
    F --> C
    G -- "是 (>= 70%)" --> R["有效次數 +1 · 自動休息倒數<br/>即時更新波形與 Tempo"]
    R --> D["步驟 ④ Ghost Overlay 練後驗收<br/>三方 PNG · 雙線體重 · CSV/PDF"]
    D --> S[("本機 IndexedDB ＋<br/>Android MediaStore Downloads")]
```

![AI 健身姿勢教練 v2 四階段視覺架構流程圖](assets/workflow-diagram.svg)

---

## GitHub 參考專案與 v2 優化對照表

v2 參考 12 個 GitHub 標竿開源專案（以下皆為透過 GitHub API 實測查證之真實專案與星數），將最實用的防抖演算法、肌群視覺化與手機操作細節全部落地到本專案：

| GitHub 參考專案 | 實測星數 | 借鏡設計重點 | 本專案 v2 實際落地優化 |
| :--- | :---: | :--- | :--- |
| [`google-ai-edge/mediapipe`](https://github.com/google-ai-edge/mediapipe) | 38,479 ★ | BlazePose 33 點即時骨架推論 | `js/equipment-pose.js` 完整 33 點關節角與左右對稱度即時計算 |
| [`DuarteSantos8/openGym`](https://github.com/DuarteSantos8/openGym) | 28,389 ★ | 單手重訓紀錄與體重追蹤流暢度 | 手機端固定底部拇指導覽列（`<= 768px`）＋ 歷史體重雙折線追蹤 |
| [`tensorflow/tfjs-models`](https://github.com/tensorflow/tfjs-models) | 14,819 ★ | 瀏覽器姿態信心分數篩選 | 雙側可見度加權選邊＋ `< 0.50` 鏡頭遮擋保留上幀防亂跳 |
| [`Snouzy/workout-cool`](https://github.com/Snouzy/workout-cool) | 8,787 ★ | 暗黑高質感與三點擊組課表 | OLED `#050a14` 玻璃擬態卡片、6 大器材快速晶片與三步開練流程 |
| [`wger-project/wger`](https://github.com/wger-project/wger) | 7,494 ★ | 健身房專注模式與體態相簿 | 高對比大字體 `tabular-nums` 不跳動儀表＋ Ghost Overlay 對齊相簿 |
| [`ignisda/ryot`](https://github.com/ignisda/ryot) | 3,725 ★ | 暗色高密度數據儀表與趨勢圖 | 步驟 ①/③ 三圓環進度儀表、體重趨勢雙曲線與 CSV／PDF 報表匯出 |
| [`yuhonas/free-exercise-db`](https://github.com/yuhonas/free-exercise-db) | 2,325 ★ | 動作主／次目標肌群結構 | 為 6 大器材／9 項動作補齊 `primaryMuscles` 與 `secondaryMuscles` 代碼 |
| [`OpenStrap/edge`](https://github.com/OpenStrap/edge) | 1,293 ★ | 暗黑負荷圓環與分區狀態條 | 同心發光 SVG Activity Rings ＋ Tempo 節拍三段進度條與安全色帶 |
| [`yo-WASSUP/Good-GYM`](https://github.com/yo-WASSUP/Good-GYM) | 447 ★ | 即時姿勢辨識與自動計次回饋 | 嚴格 `>= 70%` 姿勢達標計次門檻＋未達標即時偏差角度語音提示 |
| [`melihcolpan/MuscleMap`](https://github.com/melihcolpan/MuscleMap) | 324 ★ | 互動式人體目標肌群熱圖 | 正／背面雙向發光人體 SVG，切換動作即時點亮主發力與協同肌群 |
| [`jaantollander/OneEuroFilter`](https://github.com/jaantollander/OneEuroFilter) | 308 ★ | 依速度動態調整平滑度的濾波器 | 真實影格時間差 `dt` 驅動的座標＋關節角雙層 One-Euro Filter |
| [`NgoQuocBao1010/Exercise-Correction`](https://github.com/NgoQuocBao1010/Exercise-Correction) | 129 ★ | 多動作錯誤姿勢偵測規則 | 5 態遲滯防誤判狀態機（`10°` 遲滯帶＋ `650ms` 最短單次防抖） |

---

## 功能總表

| 功能模組 | 實際行為與規格 |
| :--- | :--- |
| **4 級強度與處方試算** | 支援輕度入門（RPE 5–6 / 55%–65% 1RM）、標準增肌塑形（RPE 7–8 / 68%–76%）、高強度肌肥大（RPE 8–9 / 76%–85%）、極限力量突破（RPE 9–9.5 / 85%–92%）。 |
| **6 大類器材／9 項動作** | 啞鈴（二頭彎舉、肩推）、槓鈴／深蹲架（背深蹲、羅馬尼亞硬舉）、臥推椅（平板臥推）、滑輪下拉機（寬握下拉）、坐姿划船機（水平划船）、徒手（深蹲、伏地挺身）。 |
| **本機／雲端雙模體態模擬** | 預設本機 `36×48` 雙線性變形網格離線執行；選填 Gemini API Key 時支援雲端渲染，遇斷網或限流自動無縫降級本機模式。 |
| **One-Euro 33 點姿勢引擎** | 座標＋角度雙層平滑、雙側自動擇優（`0.08` 遲滯）、5 態防連跳計次、60 幀即時 Angle Sparkline 與 Tempo 節拍條。 |
| **練後三方對比與多格式匯出** | Ghost Overlay 對齊自拍、`1200px` 三欄式對比 PNG 圖卡、預期 vs. 實測體重雙曲線、CSV 原始資料與防切斷 PDF 報告。 |
| **Android 原生 APK 封裝** | `WebViewAssetLoader` HTTPS 安全上下文、三層 `CAMERA` 權限閉環、`onShowFileChooser` 拍照／相簿選擇、`MediaStore.Downloads` 存檔與原生 `PrintManager`。 |

---

## 端到端實測數據與簽章驗證

於 **2027-01-02（v2.1.0）** 完成無頭 Playwright（iPhone 16 Pro Max `440×956 @3x` ＋ 桌面 `1440×900 @2x`）、GitHub Actions `macos-15`（Xcode 16）與 Android SDK Build-Tools `34.0.0` 雙平台獨立驗收：

- **iPhone 16 Pro Max 零錯誤與零跑版**：奶油白 Bento 預設模式與深夜純黑模式、`440×956` 全部 4 頁籤皆為 **`0` Console Error、`0` Page Error、`0` HTTP 4xx/5xx、`overflowPx = 0`**；`viewport-fit=cover`、`apple-touch-icon.png`（`180×180` 不透明 RGB）與 3 個 `<video>` 內嵌播放屬性全過。
- **真人寫實圖、Google 同步與 AI 自動判動作實測**：3 張真人示範照（`demo-baseline.jpg`／`demo-postworkout.jpg`／`demo-squat-action.jpg`）皆回傳 HTTP 200（0 漫畫小人）；`google-sync.js` 往返測試與 `PoseCoachEngine` 自動動作分類單元測試通過；畫面全部 `10` 組可見互補百分比嚴格等於 **`100.0%`**。
- **iOS 原生 IPA 實編驗收**：`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`（`4,137,161` bytes／`3.95 MB`，SHA-256 `80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`）由 GitHub Actions `macos-15`（Xcode 16）實編綠燈通過，內含 ARM64 64-bit Mach-O 主程式與全部 `17/17` 最新 Web 資產。
- **Android APK 簽章與逐檔核對**：`AI-Fitness-Coach-v2.1.0.apk`（`4,468,538` bytes／`4.26 MB`，SHA-256 `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`，`versionCode=3`）通過 `apksigner verify`（**v1 + v2 + v3 全過**），完整內嵌全部 `17/17` 最新 Web 資產。

---

## 常見問題（FAQ）

### Q1：已經裝好的電腦版或手機 APK，之後有新版要怎麼更新？
GitHub 原始碼更新**不會**自動覆蓋你電腦上解壓好的資料夾或手機裡的舊版 APK。如果你是用 `git clone` 下載的 Windows 版本，直接雙擊 `installer\UPDATE_FROM_REPO.bat`；如果是下載 ZIP 或使用 Android APK，請直接前往 [GitHub Releases](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases) 下載最新版本安裝。

### Q2：Android 安裝 APK 時跳出「已封鎖不安全的應用程式」或無法安裝怎麼辦？
因為這是開源直出簽章 APK、未上架 Google Play，請在跳出的提示框點「設定」→ 開啟該瀏覽器或檔案管理員的 **「允許安裝未知應用程式」** 權限後再點一次 `AI-Fitness-Coach-v2.apk` 即可。

### Q3：步驟 ③ 為什麼我已經在動了，但「標準次數」沒增加？
請檢查三個最常見原因：(1) 退後至距離鏡頭 `1.5～2 公尺`，讓頭到腳踝全身入鏡不逆光；(2) 上方選中的器材動作需與實際做的動作一致；(3) 動作幅度需達標讓姿勢標準度 **`≥ 70%`**，未達標會計入無效次數並由上方橫幅告訴你還差幾度。電腦沒鏡頭時，可直接點「啟動互動骨架示範訓練」完整體驗。

### Q4：為什麼 Windows 不能直接雙擊 `index.html`，一定要跑 `INSTALL.bat`？
現代瀏覽器基於安全限制，不允許 `file://` 本機路徑載入 ES Module、開啟即時相機串流或註冊離線 Service Worker。雙擊 `INSTALL.bat` 會以 Python 標準庫開啟 `http://localhost:8765/`（若連接埠被佔用自動順移 `8766`、`8767`...），一次搞定所有安全條件。

### Q5：關掉 App 或瀏覽器後，我的基準照跟體重紀錄會不見嗎？
不會。只要不用無痕視窗且不手動清除網站／App 資料，你的基準照、模擬照與歷史體重打卡紀錄都會保存在裝置本機 `IndexedDB` 中，下次打開自動載入完整曲線。

---

## 專案檔案樹與文件

```text
./
├── INSTALL.bat                          # Windows 雙擊一鍵檢查／自動安裝 Python 3 並啟動本機伺服器
├── README.md                            # 英文預設首頁（另附 11 語系 README.*.md）
├── README.zh-TW.md                      # 繁體中文完整圖文操作手冊（本頁）
├── LICENSE                              # MIT 開源授權條款
├── CONTRIBUTING.md                      # 貢獻與 PR 驗收指南
├── SECURITY.md                          # 隱私架構與安全漏洞回報政策
├── CHANGELOG.md                         # 版本更新紀錄（v2.0.0、v1.0.0）
├── index.html                           # 四階段 OLED 暗黑健身姿勢教練主頁
├── manifest.webmanifest                 # PWA 安裝描述檔
├── sw.js                                # Service Worker 離線快取腳本（fitness-pose-coach-v2）
├── css/
│   └── styles.css                       # OLED 暗黑玻璃樣式與手機底部拇指導覽列排版
├── js/
│   ├── app.js                           # 四階段狀態控制、三圓環／肌群 SVG、CSV/PDF 與 AndroidBridge
│   ├── prescription-store.js            # 4 級處方精算與本機 IndexedDB 儲存庫
│   ├── physique-simulator.js            # 本機 36×48 雙線性網格雕塑＋選填 Gemini API 降級引擎
│   ├── equipment-pose.js                # 6 大器材辨識、One-Euro 33 點骨架、Sparkline 與 Tempo
│   └── checkin-compare.js               # Ghost Overlay、三方 PNG 合成圖卡與雙折線體重趨勢圖
├── installer/
│   ├── launch_server.py                 # 零第三方依賴 Python HTTP 伺服器（含自動尋埠與正確 MIME）
│   ├── INSTALL_FROM_REPO.ps1            # PowerShell 環境檢測、自動安裝與啟動腳本
│   ├── INSTALL_FROM_REPO.bat            # Windows 一鍵啟動包裝腳本
│   └── UPDATE_FROM_REPO.bat             # 既有安裝一鍵更新腳本
├── scripts/
│   └── generate_star_history.py         # 串接真實 GitHub API 產出手繪風 Star History SVG
├── .github/workflows/
│   └── update-star-history.yml          # 每日 00:00 UTC 自動更新 Star History 折線圖工作流
└── assets/
    ├── app-icon.png                     # 512×512 應用程式啟動圖示
    ├── hero-banner.png                  # 1280×720 OLED 首頁英雄主視覺
    ├── icon.svg                         # 向量 PWA 圖示
    ├── mobile-https-qrcode.svg          # 專屬線上 HTTPS 掃碼圖卡
    ├── workflow-diagram.svg             # 四階段視覺運作流程圖
    ├── star-history.svg                 # 每日自動更新真實 Star History 折線圖
    └── screenshots/                     # 5 張乾淨 v2 實機截圖 ＋ 4 張帶編號操作手法標註圖
```

- 版本異動明細：[CHANGELOG.md](CHANGELOG.md)
- 隱私與資安政策：[SECURITY.md](SECURITY.md)
- 參與貢獻指南：[CONTRIBUTING.md](CONTRIBUTING.md)

---

## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History 每日真實星數成長圖" width="700" />
  </a>
</p>

---

## 授權與專有名詞附錄

本專案採 [MIT License](LICENSE) 開源釋出。

- **PWA（漸進式網頁應用程式，Progressive Web App）**：免經應用程式商店、直接用瀏覽器即可加入桌面並支援離線快取與相機呼叫的跨平台網頁程式。
- **One-Euro Filter（一歐元濾波器）**：依動作速度快慢自動切換平滑強度的低延遲演算法，慢動時強力除抖、快動時不拖影。
- **RPE（自覺運動強度）與 1RM（單次最大肌力）**：重量訓練用來衡量當下費力程度（1～10 分）與標準姿勢下單次最大舉重百分比的國際量化標準。
- **Ghost Overlay（半透明基準對齊框）**：將第一天基準照的淡淡輪廓疊加在相機畫面中，確保每次練後拍照的站距與角度保持一致。
- **IndexedDB（瀏覽器本機資料庫）**：內建於瀏覽器與 Android WebView 的大容量本機儲存空間，所有照片與體重紀錄都留在你的裝置內不外傳。

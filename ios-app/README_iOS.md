# AI 健身姿勢教練 — iOS 安裝與編譯說明書（v2.1.0）

本目錄包含「AI 健身姿勢教練」的 **原生 SwiftUI + `WKWebView` + Apple 原生 `Network.framework` 本機離線伺服器** iOS 專案（零第三方相依，支援 iOS 15.0+ 與 iPhone 16 Pro Max 動態島）。

> [!NOTE]
> 本專案採用零第三方套件設計：App 啟動後會透過 Apple 內建 `Network.framework`（`NWListener`）在 `127.0.0.1` 啟動離線靜態檔案伺服器，讓 `WKWebView` 取得標準安全環境（Secure Context），完整支援離線 ES Modules、`IndexedDB` 本機資料持久保存、MediaPipe 33 點骨架分析、相機即時鏡頭、iOS 原生分享存檔（相簿／檔案 App）與原生列印／另存 PDF。

---

## 方式一：iPhone Safari 3 秒加入主畫面（免電腦、免簽章、最簡單）

適合所有 iPhone 使用者，完全不需要電腦或開發者帳號，外觀與體驗接近原生 App：

1. 使用 iPhone 內建 **Safari** 開啟線上版網址：
   `https://tonykfr1234567.github.io/ai-fitness-pose-coach/`
2. 點擊畫面底部中央的 **「分享」** 按鈕（方框加上箭頭圖示）。
3. 往下滑動選單，點擊 **「加入主畫面」**。
4. 確認名稱為 **「健身姿勢教練」**，點右上角 **「新增」**。
5. 回到 iPhone 桌面點擊圖示即可全螢幕啟動；首次開啟相機時點選「允許」即可開始 33 點骨架即時偵測。

---

## 方式二：Windows 電腦免費免 Mac 安裝 `.ipa`（Sideloadly / AltStore）

如果你想直接安裝本專案 GitHub Release 提供的原生未簽章安裝檔 **`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`**，在 Windows 電腦上即可用自己的免費 Apple ID 進行本機簽章安裝：

### 方案 A：使用 Sideloadly（推薦，免常駐伺服器）
1. 至 GitHub Releases 下載 `AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`。
2. 在 Windows 安裝最新版 [iTunes（非 Microsoft Store 版）](https://support.apple.com/zh-tw/106372) 與 [Sideloadly](https://sideloadly.io/)。
3. 使用傳輸線將 iPhone 連接至 Windows 電腦，並在手機上點選 **「信任這部電腦」**。
4. 開啟 **Sideloadly**：
   - **iDevice** 欄位會自動偵測到你的 iPhone。
   - 將 `AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa` 拖曳到左側的 **IPA** 圖示區。
   - 在 **Apple ID** 欄位輸入你的 Apple ID，按下 **Start** 並依提示輸入密碼與雙重認證碼。
5. 等待進度條顯示 `Done` 後，iPhone 桌面即會出現 **「AI健身姿勢教練」** 圖示。
6. **首次開啟前必做信任設定**：
   - 打開 iPhone **「設定」→「一般」→「VPN 與裝置管理」**，點選你的 Apple ID 開發者 App，按下 **「信任」**。
   - iOS 16 以上機型請同步至 **「設定」→「隱私權與安全性」→ 最下方「開發者模式」** 開啟並依指示重新開機。

> [!TIP]
> 免費 Apple ID 簽章的有效期限為 **7 天**，到期前只要再次插上電腦重新簽章（或在 Sideloadly 開啟 Wi-Fi 自動續簽）即可延續使用，訓練紀錄會完整保留。

### 方案 B：使用 AltStore（支援區網自動續簽）
1. 在 Windows 安裝 [AltServer](https://altstore.io/) 並先將 **AltStore** 安裝到 iPhone。
2. 在 iPhone 打開 Safari 下載 `AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa` 至「檔案」App。
3. 打開 iPhone 上的 **AltStore** → 切換至 **My Apps** → 點左上角 **`+`** → 選取剛下載的 `.ipa` 即可自動簽章並安裝（同一 Wi-Fi 下與 Windows AltServer 連線即可自動續簽）。

---

## 方式三：使用 Mac 與 Xcode 自行編譯與簽章

適合擁有 Mac 與 Xcode 15 / 16 的開發者：

```bash
# 1. 安裝 XcodeGen（若尚未安裝）
brew install xcodegen

# 2. 複製最新前端資產到 ios-app/WebAssets/
mkdir -p ios-app/WebAssets/assets
cp index.html manifest.webmanifest sw.js ios-app/WebAssets/
cp -R css js ios-app/WebAssets/
cp assets/icon.svg assets/app-icon.png assets/apple-touch-icon.png assets/hero-banner.png assets/demo-baseline.jpg assets/demo-postworkout.jpg assets/demo-squat-action.jpg ios-app/WebAssets/assets/

# 3. 產生 Xcode 專案檔並開啟
cd ios-app
xcodegen generate
open AIFitnessCoach.xcodeproj
```

在 Xcode 中：
1. 點選左側專案根節點 `AIFitnessCoach` → 切換至 **Signing & Capabilities**。
2. 勾選 **Automatically manage signing**，在 **Team** 選擇你的 Apple 開發者帳號或個人團隊，若 Bundle Identifier 衝突可改為自訂值（如 `com.yourname.fitnesscoach`）。
3. 頂部裝置選單選擇已連接的 iPhone，按下 **`Cmd + R`** 即可直接編譯並安裝到實機。

---

## 隱私權與本機架構說明

- **100% 離線本機處理**：所有相機影像與 33 點姿態推理皆在 iPhone 端本機運算，不會上傳至任何外部伺服器。
- **App 權限最小化**：`Info.plist` 僅開啟本機迴路存取（`NSAllowsLocalNetworking = true`），不放寬外部不安全 HTTP 連線。
- **原生橋接能力（`iosBridge`）**：
  - `saveBase64File`：透過 iOS 原生 `UIActivityViewController` 分享選單，將訓練前後對比 PNG 與 CSV 直接存進相簿或「檔案」App。
  - `printHtml`：透過 `UIPrintInteractionController` 與 `UIMarkupTextPrintFormatter` 喚起 iOS 原生列印介面（預覽畫面雙指放大即可直接另存成 PDF）。

<p align="center">
  <strong>Android APK・Windows クイックスタート：</strong>署名済み <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a>（4.26 MB）を Android にインストール、または <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">Windows ZIP</a> を展開して <code>INSTALL.bat</code> をダブルクリック（<a href="#quick-start">導入ガイド</a>）。<br>
  <strong>既存環境をご利用の方へ：</strong>GitHub の更新はインストール済みフォルダや APK を自動更新しません。<code>installer\UPDATE_FROM_REPO.bat</code> または最新の <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Releases</a> をご利用ください。
</p>

<p align="center">
  <a href="README.md">English</a> ·
  <a href="README.zh-CN.md">简体中文</a> ·
  <a href="README.zh-TW.md">繁體中文</a> ·
  <strong>日本語</strong> ·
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

<h1 align="center">AI Fitness Pose Coach v2</h1>

<p align="center">
  <strong>オンデバイス処方セット管理 × オフライン体型シミュレーション × MediaPipe 33点 One-Euro 姿勢矯正 × トレーニング後3方向検証（HTTPS PWA + 署名済み Android APK）。</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20ダウンロード%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/HTTPS%20PWA-ブラウザですぐ起動-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">クイックスタート</a> ·
  <a href="#operation-guide">番号付き操作ガイド</a> ·
  <a href="#workflow">ワークフロー</a> ·
  <a href="#benchmarks">参考最適化</a> ·
  <a href="#verified-results">検証結果</a> ·
  <a href="#faq">FAQ</a> ·
  <a href="#star-history">Star History</a>
</p>

<p align="center">
  <img src="assets/hero-banner.png" alt="AI Fitness Pose Coach v2 Hero Banner" width="880" />
</p>

```powershell
powershell.exe -NoProfile -ExecutionPolicy Bypass -File .\installer\INSTALL_FROM_REPO.ps1
```

> **iOS インストール（v2.1.0）**：未署名ネイティブ [`AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa`](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa)（3.95 MB, SHA-256 `80cca6972a4408b736f1a1490dc10acd81e826077fa8265a42609194a9c31252`）は Mac 不要で Windows の無料 Sideloadly / AltStore で個人 Apple ID 署名して導入可能。または iPhone Safari で HTTPS PWA を 3 秒でホーム画面に追加できます。

---

## 主な特長と定量指標

- **4段階トレーニング処方＆セット固定（6種器具・9種目・4/8/12週）**：BMI・RPE（5–9.5）・1RM（55%–92%）を自動算出し、両面ターゲット筋群SVGマップと3重アクティビティリングで直感的に管理。
- **アップロード不要の体型プレビュー（ローカル `36×48` 双線形メッシュ、クォータ消費 0）**：写真を外部送信せずビフォー／アフターをスライダー比較。任意で Gemini API クラウド生成にも対応（オフライン自動フォールバック付）。
- **MediaPipe 33点 One-Euro 防振フォーム矯正（姿勢精度 `≥ 70%` のみ有効カウント）**：One-Euro Filter、左右可視度自動選択、5状態ヒステリシスカウンター（`10°`・`650ms`）、60フレーム角度スパークライン＆テンポバー（`57.1% + 14.3% + 28.6% = 100.0%`）。
- **Ghost Overlay 撮影＋3方向 PNG＋CSV/PDF 出力（相補指標合計 `100.0%` 厳密検証）**：初日シルエットを重ねて毎回同距離で撮影し、予想・実測の2本線体重グラフとともに全データをローカル `IndexedDB` に保存。

> **非医療免責事項**：本アプリは日常トレーニング支援用のオープンソースツールであり、医療診断や理学療法の代替ではありません。

---

<a id="quick-start"></a>
## クイックスタート

### Android APK (v2.1.0)
1. 署名済み APK をダウンロード：[**`AI-Fitness-Coach-v2.1.0.apk`（v2.1.0 · 4.26 MB）**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk)（SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`）。
2. Android 端末でインストール（「提供元不明のアプリ」を許可）し、カメラ権限を付与。PNG/CSV は `Downloads` に直接保存されます。

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
インストール不要で今すぐ起動：[**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/)（iPhone Safari「共有 → ホーム画面に追加」／Android Chrome「ホーム画面に追加」でオフライン対応）。

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
ZIP 展開後に **`INSTALL.bat`** をダブルクリックするだけ。Python 3 を自動検出（未導入時は `winget` で自動導入）し `http://localhost:8765/` を開きます。

---

<a id="operation-guide"></a>
## 番号付きアプリ操作ガイド（実画面スクリーンショット）

### ステップ ①：身体データ入力・ターゲット筋群確認・セット数固定

![ステップ ①：身体データ入力・ターゲット筋群確認・セット数固定](assets/screenshots/guide-op-step1.png)

身長・体重・期間を入力し、4段階強度と器具を選択。発光するターゲット筋群と目標セット数を確認します。

### ステップ ②：基準写真撮影とビフォー／アフター体型シミュレーション

![ステップ ②：基準写真撮影とビフォー／アフター体型シミュレーション](assets/screenshots/guide-op-step2.png)

カメラ撮影・写真アップロード・デモ人像のいずれかで基準画像を取得し、ローカルメッシュ変形で目標体型をスライダー比較します。

### ステップ ③：器具自動認識・33点防振骨格コーチング・角度スパークライン

![ステップ ③：器具自動認識・33点防振骨格コーチング・角度スパークライン](assets/screenshots/guide-op-step3.png)

器具を撮影または選択し、実カメラまたはデモ骨格を開始。角度波形とテンポを確認しながらフォーム精度 70% 以上で有効回数を積み上げます。

### ステップ ④：Ghost Overlay 撮影・体重記録・PNG/CSV/PDF エクスポート

![ステップ ④：Ghost Overlay 撮影・体重記録・PNG/CSV/PDF エクスポート](assets/screenshots/guide-op-step4.png)

半透明シルエットに合わせて撮影し、当日体重を入力。3方向比較 PNG・CSV・改ページ保護付き PDF をワンタップ出力できます。


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="モバイル片手操作レイアウト（440 × 956 @3x・横スクロール 0px・下部固定タブバー）" width="320" /><br>
  <em>モバイル片手操作レイアウト（440 × 956 @3x・横スクロール 0px・下部固定タブバー）</em>
</p>

---

<a id="workflow"></a>
## ワークフローとアーキテクチャ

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
## GitHub ベンチマークと v2 最適化

v2 は 12 の代表的オープンソースプロジェクト（`mediapipe`、`openGym`、`tfjs-models`、`workout-cool`、`wger`、`ryot`、`free-exercise-db`、`OpenStrap/edge`、`Good-GYM`、`MuscleMap`、`OneEuroFilter`、`Exercise-Correction`）の知見を統合し、滑らかな防振追跡・筋群マップ・Android ネイティブカメラ／保存ブリッジを実現しています。

---

<a id="verified-results"></a>
## 検証済みテスト結果（2027-01-01）

Headless Chromium（`1440×900` ＆ `440×956`）実測：**コンソール／ページ／HTTP エラー 0**、全画面 **`overflowPx = 0`**、10組の相補パーセント合計 **`100.0%`**；APK は `apksigner verify`（v1+v2+v3）合格、内蔵12ファイル SHA-256 完全一致。

---

<a id="faq"></a>
## よくある質問（FAQ）

**Q: 既存環境をアップデートするには？**  
GitHub の更新はローカル環境を自動上書きしません。Windows は `installer\UPDATE_FROM_REPO.bat`、Android は Releases から最新 APK を再インストールしてください。

**Q: 回数がカウントされない原因は？**  
カメラから `1.5–2 m` 離れて全身を映し、器具設定を一致させ、可動域を満たしてフォーム精度 `≥ 70%` を達成してください。カメラなしでもデモモードが動作します。

**Q: 写真や体重データは外部に送信されますか？**  
いいえ。すべて端末内 `IndexedDB` にのみ保存されます。

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

[MIT License](LICENSE) の下で公開されています。英語原本は [README.md](README.md)、変更履歴は [CHANGELOG.md](CHANGELOG.md) をご覧ください。

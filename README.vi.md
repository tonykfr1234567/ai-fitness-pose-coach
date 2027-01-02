<p align="center">
  <strong>Khởi động nhanh Android APK &amp; Windows:</strong> Tải APK đã ký <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><code>AI-Fitness-Coach-v2.1.0.apk</code></a> (4.26 MB) cho Android, hoặc giải nén <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/archive/refs/heads/main.zip">Windows ZIP</a> rồi nhấp đúp <code>INSTALL.bat</code> (<a href="#quick-start">hướng dẫn</a>).<br>
  <strong>Bản đã cài trước đó:</strong> Cập nhật trên GitHub <em>không</em> tự động cập nhật thư mục cục bộ hay APK — hãy chạy <code>installer\UPDATE_FROM_REPO.bat</code> hoặc tải bản mới tại <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases">GitHub Releases</a>.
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
  <strong>Tiếng Việt</strong> ·
  <a href="README.id.md">Bahasa Indonesia</a> ·
  <a href="README.it.md">Italiano</a>
</p>

<p align="center">
  <img src="assets/app-icon.png" alt="AI Fitness Pose Coach v2 Icon" width="112" style="border-radius: 24px;" />
</p>

<h1 align="center">AI Fitness Pose Coach v2</h1>

<p align="center">
  <strong>Khóa số hiệp tập chuẩn × Mô phỏng hình thể ngoại tuyến × Chỉnh tư thế MediaPipe 33 điểm lọc One-Euro × Đối chiếu 3 ảnh sau tập — hỗ trợ HTTPS PWA và Android APK đã ký.</strong>
</p>

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk"><img src="https://img.shields.io/badge/Android%20APK-v2.1.0%20Tải%20ngay%20(4.26%20MB)-10b981?style=for-the-badge&logo=android&logoColor=white" alt="Android APK v2.1.0" /></a>
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0-iOS-unsigned.ipa"><img src="https://img.shields.io/badge/iOS%20IPA%20(Unsigned)-v2.1.0%20(3.95%20MB)-111827?style=for-the-badge&logo=apple&logoColor=white" alt="Download iOS Unsigned IPA v2.1.0" /></a>
  <a href="https://tonykfr1234567.github.io/ai-fitness-pose-coach/"><img src="https://img.shields.io/badge/HTTPS%20PWA-Mở%20trực%20tuyến-06b6d4?style=for-the-badge&logo=googlechrome&logoColor=white" alt="HTTPS PWA" /></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Platform-Android%20APK%20%7C%20iOS%20PWA%20%7C%20Windows%20%7C%20Web-0f172a?style=flat-square" alt="Platform" />
  <img src="https://img.shields.io/badge/Pose-MediaPipe%2033--Point%20%2B%20One--Euro-0891b2?style=flat-square" alt="Pose" />
  <img src="https://img.shields.io/badge/Privacy-100%25%20Local%20IndexedDB-059669?style=flat-square" alt="Privacy" />
  <img src="https://img.shields.io/badge/Docs-12%20Languages-6366f1?style=flat-square" alt="12 Languages" />
  <img src="https://img.shields.io/badge/License-MIT-f59e0b?style=flat-square" alt="MIT" />
</p>

<p align="center">
  <a href="#quick-start">Khởi động nhanh</a> ·
  <a href="#operation-guide">Hướng dẫn thao tác</a> ·
  <a href="#workflow">Quy trình</a> ·
  <a href="#benchmarks">Tối ưu v2</a> ·
  <a href="#verified-results">Kiểm thử</a> ·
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

## Điểm nổi bật và chỉ số kiểm chứng

- **Phác đồ 4 cấp độ & khóa số hiệp (6 nhóm dụng cụ, 9 bài tập, 4/8/12 tuần)**: Tự tính BMI, RPE (5–9.5), 1RM (55%–92%) kèm bản đồ cơ SVG phát sáng và 3 vòng hoạt động.
- **Mô phỏng hình thể không tải ảnh lên mạng (lưới song tuyến tính `36×48` cục bộ, 0 phí)**: Kéo thanh trượt so sánh Trước/Sau ngay trên thiết bị; tùy chọn Gemini API có tự động dự phòng ngoại tuyến.
- **Khung xương MediaPipe 33 điểm + bộ lọc One-Euro (chỉ đếm lần tập đạt `>= 70%`)**: Tự chọn bên rõ nhất, bộ đếm trễ 5 trạng thái (`10°` / `650ms`), biểu đồ góc Sparkline 60 khung và thanh Tempo (`57.1% + 14.3% + 28.6% = 100.0%`).
- **Chụp căn khung Ghost Overlay + PNG 3 ảnh + xuất CSV/PDF (tổng chỉ số bù = `100.0%`)**: Chồng đường viền ngày đầu, vẽ biểu đồ cân nặng dự kiến vs thực tế và lưu 100% trong `IndexedDB`.

> **Miễn trừ y tế**: Ứng dụng mã nguồn mở chỉ hỗ trợ tập luyện hàng ngày, không thay thế chẩn đoán y khoa hay vật lý trị liệu.

---

<a id="quick-start"></a>
## Khởi động nhanh

### Android APK (v2.1.0)
1. Tải APK đã ký: [**`AI-Fitness-Coach-v2.1.0.apk` (v2.1.0 · 4.26 MB)**](https://github.com/tonykfr1234567/ai-fitness-pose-coach/releases/download/v2.1.0/AI-Fitness-Coach-v2.1.0.apk) (SHA-256: `428eb3b151e37ba49f9885e6a8919a1cd60e4b53905cdea7bd23c3f447139ec9`).
2. Cài trên Android (bật «Cài ứng dụng không rõ nguồn gốc») và cấp quyền Camera. PNG/CSV được lưu thẳng vào thư mục `Downloads`.

### HTTPS PWA (iPhone Safari / Android Chrome / Desktop)
Mở ngay không cần cài đặt: [**`https://tonykfr1234567.github.io/ai-fitness-pose-coach/`**](https://tonykfr1234567.github.io/ai-fitness-pose-coach/) (iPhone Safari / Android Chrome → «Thêm vào màn hình chính»).

<p align="center">
  <img src="assets/mobile-https-qrcode.svg" alt="QR Code — HTTPS PWA" width="300" />
</p>

### Windows One-Click (`INSTALL.bat`)
Giải nén ZIP rồi nhấp đúp **`INSTALL.bat`** — tự kiểm tra/cài Python 3.12 và mở `http://localhost:8765/`.

---

<a id="operation-guide"></a>
## Hướng dẫn thao tác theo số thứ tự trên ảnh chụp thật

### Bước 1: Nhập chỉ số cơ thể, xem nhóm cơ mục tiêu và khóa số hiệp

![Bước 1: Nhập chỉ số cơ thể, xem nhóm cơ mục tiêu và khóa số hiệp](assets/screenshots/guide-op-step1.png)

Nhập chiều cao, cân nặng, số tuần và cường độ; kiểm tra bản đồ cơ phát sáng rồi khóa số hiệp.

### Bước 2: Chụp ảnh gốc & kéo thanh trượt mô phỏng hình thể

![Bước 2: Chụp ảnh gốc & kéo thanh trượt mô phỏng hình thể](assets/screenshots/guide-op-step2.png)

Chụp, tải ảnh hoặc dùng ảnh mẫu để chạy mô phỏng ngoại tuyến và so sánh Trước/Sau.

### Bước 3: Nhận diện dụng cụ, chỉnh tư thế 33 điểm & biểu đồ Sparkline

![Bước 3: Nhận diện dụng cụ, chỉnh tư thế 33 điểm & biểu đồ Sparkline](assets/screenshots/guide-op-step3.png)

Quét hoặc chọn dụng cụ, bật camera hoặc chế độ demo và thực hiện đúng kỹ thuật >= 70%.

### Bước 4: Chụp căn khung Ghost Overlay, nhập cân nặng & xuất PNG/CSV/PDF

![Bước 4: Chụp căn khung Ghost Overlay, nhập cân nặng & xuất PNG/CSV/PDF](assets/screenshots/guide-op-step4.png)

Căn khớp đường viền ngày đầu, nhập cân nặng và tải thẻ so sánh PNG 1200px, CSV hoặc PDF.


<p align="center">
  <img src="assets/screenshots/mobile-iphone16promax.png" alt="Giao diện di động dùng một tay (440 × 956 @3x, 0 px tràn ngang, thanh điều hướng đáy cố định)" width="320" /><br>
  <em>Giao diện di động dùng một tay (440 × 956 @3x, 0 px tràn ngang, thanh điều hướng đáy cố định)</em>
</p>

---

<a id="workflow"></a>
## Quy trình & kiến trúc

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
## Dự án GitHub tham chiếu & nâng cấp v2

v2 tổng hợp tinh hoa từ 12 dự án mã nguồn mở hàng đầu (`mediapipe`, `openGym`, `tfjs-models`, `workout-cool`, `wger`, `ryot`, `free-exercise-db`, `OpenStrap/edge`, `Good-GYM`, `MuscleMap`, `OneEuroFilter`, `Exercise-Correction`).

---

<a id="verified-results"></a>
## Kết quả kiểm thử thực tế (2027-01-01)

Kiểm thử Chromium headless (`1440×900` & `440×956`): **0 lỗi**, **`overflowPx = 0`**, 10 cặp phần trăm bù cộng chính xác **`100.0%`**; APK đạt `apksigner verify` (v1+v2+v3 PASS) và khớp SHA-256 12/12 tệp web.

---

<a id="faq"></a>
## Câu hỏi thường gặp (FAQ)

**Q: Làm sao cập nhật bản đã cài?**  
Trên Windows chạy `installer\UPDATE_FROM_REPO.bat`; trên Android tải APK mới nhất tại GitHub Releases.

**Q: Vì sao số lần tập không tăng?**  
Đứng cách camera `1.5–2 m` để thấy toàn thân, chọn đúng dụng cụ và giữ độ chuẩn tư thế `>= 70%`.

**Q: Ảnh cơ thể có bị gửi lên máy chủ không?**  
Không. Toàn bộ ảnh và cân nặng chỉ lưu cục bộ trong `IndexedDB`.

---

<a id="star-history"></a>
## Star History

<p align="center">
  <a href="https://github.com/tonykfr1234567/ai-fitness-pose-coach/stargazers">
    <img src="assets/star-history.svg" alt="Star History" width="700" />
  </a>
</p>

---

Phát hành theo giấy phép [MIT License](LICENSE). Xem thêm [README.md](README.md) và [CHANGELOG.md](CHANGELOG.md).

# Contributing to AI Fitness Pose Coach

Thank you for your interest in improving **AI Fitness Pose Coach**!

## How to Contribute

1. **Fork & Clone** the repository:
   ```bash
   git clone https://github.com/tonykfr1234567/ai-fitness-pose-coach.git
   cd ai-fitness-pose-coach
   ```
2. **Run locally** (zero third-party dependencies, Python 3.7+ standard library only):
   ```powershell
   python ./installer/launch_server.py --port 8765
   ```
3. **Create a focused feature branch**:
   ```bash
   git checkout -b feat/your-improvement
   ```
4. **Verify before opening a Pull Request**:
   - Check JavaScript syntax with `node --check js/*.js`.
   - Confirm desktop (`1440x900`) and mobile (`440x956`) views have zero console errors and zero horizontal overflow (`overflowPx === 0`).
   - Ensure every pair of complementary percentages sums strictly to `100.0%`.
   - Never commit personal photos, API keys, local user paths, or `.apk` / `.keystore` binaries into the Git tree.

## Reporting Bugs or Suggesting Exercises

Please open a GitHub Issue with:
- Device & browser/APK version (e.g., Android 14 APK v2.0.0, Chrome Desktop, iOS Safari)
- Exercise/equipment selected and expected vs. observed behavior
- Console log or anonymized screenshot (no personal information)

## Code of Conduct

Be respectful, constructive, and privacy-first. All contributions are released under the MIT License.

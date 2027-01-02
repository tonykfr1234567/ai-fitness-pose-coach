import SwiftUI
import WebKit
import AVFoundation
import UIKit

/// 避免 WKUserContentController 強引用 Coordinator 導致記憶體洩漏
private final class WeakScriptMessageHandler: NSObject, WKScriptMessageHandler {
    weak var delegate: WKScriptMessageHandler?

    init(delegate: WKScriptMessageHandler) {
        self.delegate = delegate
    }

    func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
        delegate?.userContentController(userContentController, didReceive: message)
    }
}

struct FitnessWebView: UIViewRepresentable {
    let url: URL
    let isDarkTheme: Bool
    var onServerNeeded: (() -> Void)? = nil
    var onThemeChange: ((Bool) -> Void)? = nil

    func makeCoordinator() -> Coordinator {
        Coordinator(onServerNeeded: onServerNeeded, onThemeChange: onThemeChange)
    }

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.allowsInlineMediaPlayback = true
        config.mediaTypesRequiringUserActionForPlayback = []
        config.allowsAirPlayForMediaPlayback = true
        config.allowsPictureInPictureMediaPlayback = true
        config.websiteDataStore = .default()
        config.defaultWebpagePreferences.allowsContentJavaScript = true
        config.preferences.javaScriptCanOpenWindowsAutomatically = true

        let contentController = WKUserContentController()
        contentController.add(WeakScriptMessageHandler(delegate: context.coordinator), name: "iosBridge")
        let themeObserverJS = """
        (function() {
          function notifyTheme() {
            var t = document.documentElement.getAttribute('data-theme') || 'light';
            if (window.webkit && window.webkit.messageHandlers && window.webkit.messageHandlers.iosBridge) {
              window.webkit.messageHandlers.iosBridge.postMessage({ action: 'setTheme', theme: t });
            }
          }
          notifyTheme();
          new MutationObserver(notifyTheme).observe(document.documentElement, { attributes: true, attributeFilter: ['data-theme'] });
        })();
        """
        contentController.addUserScript(WKUserScript(source: themeObserverJS, injectionTime: .atDocumentEnd, forMainFrameOnly: true))
        config.userContentController = contentController

        let webView = WKWebView(frame: .zero, configuration: config)
        let bgColor = backgroundColor(forDarkTheme: isDarkTheme)
        webView.isOpaque = false
        webView.backgroundColor = bgColor
        webView.scrollView.backgroundColor = bgColor
        webView.scrollView.contentInsetAdjustmentBehavior = .never
        webView.allowsBackForwardNavigationGestures = true
        webView.uiDelegate = context.coordinator
        webView.navigationDelegate = context.coordinator

        context.coordinator.webView = webView
        context.coordinator.loadIfNeeded(url: url, in: webView)
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        context.coordinator.onServerNeeded = onServerNeeded
        context.coordinator.onThemeChange = onThemeChange
        let bgColor = backgroundColor(forDarkTheme: isDarkTheme)
        webView.backgroundColor = bgColor
        webView.scrollView.backgroundColor = bgColor
        context.coordinator.loadIfNeeded(url: url, in: webView)
    }

    private func backgroundColor(forDarkTheme dark: Bool) -> UIColor {
        if dark {
            return UIColor(red: 9.0 / 255.0, green: 9.0 / 255.0, blue: 11.0 / 255.0, alpha: 1.0)
        }
        return UIColor(red: 243.0 / 255.0, green: 244.0 / 255.0, blue: 246.0 / 255.0, alpha: 1.0)
    }

    final class Coordinator: NSObject, WKUIDelegate, WKNavigationDelegate, WKScriptMessageHandler {
        weak var webView: WKWebView?
        var onServerNeeded: (() -> Void)?
        var onThemeChange: ((Bool) -> Void)?
        private var lastLoadedURL: URL?

        init(onServerNeeded: (() -> Void)?, onThemeChange: ((Bool) -> Void)?) {
            self.onServerNeeded = onServerNeeded
            self.onThemeChange = onThemeChange
        }

        func loadIfNeeded(url: URL, in webView: WKWebView) {
            guard lastLoadedURL != url else { return }
            lastLoadedURL = url
            var request = URLRequest(url: url)
            request.cachePolicy = .reloadIgnoringLocalCacheData
            webView.load(request)
        }

        // MARK: - iOS 15+ 原生鏡頭／麥克風授權（避免重複跳窗或黑畫面）
        @available(iOS 15.0, *)
        func webView(
            _ webView: WKWebView,
            requestMediaCapturePermissionFor origin: WKSecurityOrigin,
            initiatedByFrame frame: WKFrameInfo,
            type: WKMediaCaptureType,
            decisionHandler: @escaping (WKPermissionDecision) -> Void
        ) {
            switch type {
            case .camera:
                requestVideoAccess { granted in
                    decisionHandler(granted ? .grant : .deny)
                }
            case .microphone:
                requestAudioAccess { granted in
                    decisionHandler(granted ? .grant : .deny)
                }
            case .cameraAndMicrophone:
                requestVideoAccess { videoGranted in
                    guard videoGranted else {
                        decisionHandler(.deny)
                        return
                    }
                    self.requestAudioAccess { _ in
                        // 相機已核准即可放行即時姿勢分析（即使麥克風未授權也不阻斷鏡頭）
                        decisionHandler(.grant)
                    }
                }
            @unknown default:
                requestVideoAccess { granted in
                    decisionHandler(granted ? .grant : .deny)
                }
            }
        }

        private func requestVideoAccess(completion: @escaping (Bool) -> Void) {
            switch AVCaptureDevice.authorizationStatus(for: .video) {
            case .authorized:
                DispatchQueue.main.async { completion(true) }
            case .notDetermined:
                AVCaptureDevice.requestAccess(for: .video) { granted in
                    DispatchQueue.main.async { completion(granted) }
                }
            case .denied, .restricted:
                DispatchQueue.main.async { completion(false) }
            @unknown default:
                DispatchQueue.main.async { completion(false) }
            }
        }

        private func requestAudioAccess(completion: @escaping (Bool) -> Void) {
            switch AVCaptureDevice.authorizationStatus(for: .audio) {
            case .authorized:
                DispatchQueue.main.async { completion(true) }
            case .notDetermined:
                AVCaptureDevice.requestAccess(for: .audio) { granted in
                    DispatchQueue.main.async { completion(granted) }
                }
            case .denied, .restricted:
                DispatchQueue.main.async { completion(false) }
            @unknown default:
                DispatchQueue.main.async { completion(false) }
            }
        }

        // MARK: - JS 橋接（iosBridge）：存檔分享與原生列印／PDF
        func userContentController(_ userContentController: WKUserContentController, didReceive message: WKScriptMessage) {
            guard message.name == "iosBridge",
                  let payload = message.body as? [String: Any],
                  let action = payload["action"] as? String else {
                return
            }

            switch action {
            case "saveBase64File":
                let rawName = (payload["fileName"] as? String) ?? "ai-fitness-coach-export.png"
                let rawBase64 = (payload["base64"] as? String) ?? ""
                handleSaveBase64File(fileName: rawName, base64String: rawBase64)

            case "printHtml":
                let html = (payload["html"] as? String) ?? ""
                let title = (payload["title"] as? String) ?? "AI 健身姿勢教練報告"
                handlePrintHtml(html: html, title: title)

            case "setTheme":
                let theme = (payload["theme"] as? String)?.lowercased() ?? "light"
                DispatchQueue.main.async { [weak self] in
                    self?.onThemeChange?(theme == "dark")
                }

            default:
                break
            }
        }

        private func handleSaveBase64File(fileName: String, base64String: String) {
            let cleanBase64: String
            if let commaIndex = base64String.firstIndex(of: ","), base64String.hasPrefix("data:") {
                cleanBase64 = String(base64String[base64String.index(after: commaIndex)...])
            } else {
                cleanBase64 = base64String
            }

            guard let data = Data(base64Encoded: cleanBase64, options: .ignoreUnknownCharacters), !data.isEmpty else {
                return
            }

            let sanitizedName = fileName
                .replacingOccurrences(of: "/", with: "_")
                .replacingOccurrences(of: "\\", with: "_")
                .trimmingCharacters(in: .whitespacesAndNewlines)
            let finalName = sanitizedName.isEmpty ? "ai-fitness-coach-export.bin" : sanitizedName
            let tempURL = FileManager.default.temporaryDirectory.appendingPathComponent(finalName)

            do {
                try data.write(to: tempURL, options: .atomic)
            } catch {
                return
            }

            DispatchQueue.main.async { [weak self] in
                guard let presenter = self?.topViewController() else { return }
                let activityVC = UIActivityViewController(activityItems: [tempURL], applicationActivities: nil)
                if let popover = activityVC.popoverPresentationController {
                    popover.sourceView = presenter.view
                    popover.sourceRect = CGRect(
                        x: presenter.view.bounds.midX,
                        y: presenter.view.bounds.midY,
                        width: 1,
                        height: 1
                    )
                    popover.permittedArrowDirections = []
                }
                presenter.present(activityVC, animated: true)
            }
        }

        private func handlePrintHtml(html: String, title: String) {
            guard !html.isEmpty else { return }
            DispatchQueue.main.async {
                let printController = UIPrintInteractionController.shared
                let printInfo = UIPrintInfo(dictionary: nil)
                printInfo.outputType = .general
                printInfo.jobName = title
                printController.printInfo = printInfo

                let formatter = UIMarkupTextPrintFormatter(markupText: html)
                formatter.perPageContentInsets = UIEdgeInsets(top: 24, left: 24, bottom: 24, right: 24)
                printController.printFormatter = formatter
                printController.present(animated: true, completionHandler: nil)
            }
        }

        // MARK: - 外部連結與 JS 彈窗支援
        func webView(
            _ webView: WKWebView,
            createWebViewWith configuration: WKWebViewConfiguration,
            for navigationAction: WKNavigationAction,
            windowFeatures: WKWindowFeatures
        ) -> WKWebView? {
            if let targetURL = navigationAction.request.url {
                if isLoopbackURL(targetURL) {
                    webView.load(navigationAction.request)
                } else {
                    UIApplication.shared.open(targetURL, options: [:], completionHandler: nil)
                }
            }
            return nil
        }

        func webView(
            _ webView: WKWebView,
            decidePolicyFor navigationAction: WKNavigationAction,
            decisionHandler: @escaping (WKNavigationActionPolicy) -> Void
        ) {
            if navigationAction.navigationType == .linkActivated,
               let targetURL = navigationAction.request.url,
               !isLoopbackURL(targetURL),
               (targetURL.scheme == "http" || targetURL.scheme == "https") {
                UIApplication.shared.open(targetURL, options: [:], completionHandler: nil)
                decisionHandler(.cancel)
                return
            }
            decisionHandler(.allow)
        }

        func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
            // 自動同步網頁當前 data-theme，確保 iPhone 狀態列與安全區底色 100% 協調
            webView.evaluateJavaScript("document.documentElement.getAttribute('data-theme') || 'light'") { [weak self] result, _ in
                guard let theme = result as? String else { return }
                DispatchQueue.main.async {
                    self?.onThemeChange?(theme.lowercased() == "dark")
                }
            }
        }

        func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
            onServerNeeded?()
        }

        func webView(
            _ webView: WKWebView,
            runJavaScriptAlertPanelWithMessage message: String,
            initiatedByFrame frame: WKFrameInfo,
            completionHandler: @escaping () -> Void
        ) {
            DispatchQueue.main.async { [weak self] in
                guard let presenter = self?.topViewController() else {
                    completionHandler()
                    return
                }
                let alert = UIAlertController(title: "AI 健身姿勢教練", message: message, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "確定", style: .default) { _ in completionHandler() })
                presenter.present(alert, animated: true)
            }
        }

        func webView(
            _ webView: WKWebView,
            runJavaScriptConfirmPanelWithMessage message: String,
            initiatedByFrame frame: WKFrameInfo,
            completionHandler: @escaping (Bool) -> Void
        ) {
            DispatchQueue.main.async { [weak self] in
                guard let presenter = self?.topViewController() else {
                    completionHandler(false)
                    return
                }
                let alert = UIAlertController(title: "AI 健身姿勢教練", message: message, preferredStyle: .alert)
                alert.addAction(UIAlertAction(title: "取消", style: .cancel) { _ in completionHandler(false) })
                alert.addAction(UIAlertAction(title: "確定", style: .default) { _ in completionHandler(true) })
                presenter.present(alert, animated: true)
            }
        }

        private func isLoopbackURL(_ url: URL) -> Bool {
            guard let host = url.host?.lowercased() else { return false }
            return host == "127.0.0.1" || host == "localhost"
        }

        private func topViewController() -> UIViewController? {
            let scenes = UIApplication.shared.connectedScenes.compactMap { $0 as? UIWindowScene }
            let keyWindow = scenes.flatMap { $0.windows }.first(where: { $0.isKeyWindow })
                ?? scenes.flatMap { $0.windows }.first
            var top = keyWindow?.rootViewController
            while let presented = top?.presentedViewController {
                top = presented
            }
            return top
        }
    }
}

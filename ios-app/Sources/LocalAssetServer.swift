import Combine
import Foundation
import Network

/// 零第三方相依的 iOS 本機靜態檔案伺服器（Apple Network.framework NWListener）
/// 綁定於 127.0.0.1，讓 WKWebView 透過 http://127.0.0.1:<port>/index.html
/// 取得完整 Secure Context，原生支援 ES Modules、IndexedDB、MediaPipe WASM 與即時鏡頭。
final class LocalAssetServer: ObservableObject {
    @Published private(set) var port: UInt16?
    @Published private(set) var isReady: Bool = false
    @Published private(set) var lastError: String?

    var baseURL: URL? {
        guard let port = port else { return nil }
        return URL(string: "http://127.0.0.1:\(port)/index.html")
    }

    private let preferredPort: UInt16
    private let webRootURL: URL
    private let queue = DispatchQueue(label: "com.fitnesscoach.ai.localserver", qos: .userInitiated)
    private var listener: NWListener?
    private var isStarting = false
    private var usedFallbackPort = false

    init(preferredPort: UInt16 = 18765) {
        self.preferredPort = preferredPort
        if let bundleWebURL = Bundle.main.url(forResource: "WebAssets", withExtension: nil) {
            self.webRootURL = bundleWebURL.standardizedFileURL
        } else {
            self.webRootURL = Bundle.main.bundleURL.appendingPathComponent("WebAssets", isDirectory: true).standardizedFileURL
        }
    }

    deinit {
        stop()
    }

    func start() {
        queue.async { [weak self] in
            guard let self = self else { return }
            if self.isReady, let current = self.listener, case .ready = current.state {
                return
            }
            if self.isStarting {
                return
            }
            self.usedFallbackPort = false
            self.startListener(on: self.preferredPort)
        }
    }

    func ensureRunning() {
        queue.async { [weak self] in
            guard let self = self else { return }
            if let current = self.listener, case .ready = current.state, self.port != nil {
                DispatchQueue.main.async {
                    if !self.isReady {
                        self.isReady = true
                    }
                }
                return
            }
            self.teardownListener()
            self.usedFallbackPort = false
            self.startListener(on: self.preferredPort)
        }
    }

    func stop() {
        queue.async { [weak self] in
            self?.teardownListener()
        }
    }

    private func teardownListener() {
        listener?.stateUpdateHandler = nil
        listener?.newConnectionHandler = nil
        listener?.cancel()
        listener = nil
        isStarting = false
    }

    private func startListener(on desiredPort: UInt16?) {
        teardownListener()
        isStarting = true

        do {
            let params = NWParameters.tcp
            params.allowLocalEndpointReuse = true
            let endpointPort: NWEndpoint.Port
            if let raw = desiredPort, let validPort = NWEndpoint.Port(rawValue: raw) {
                endpointPort = validPort
            } else {
                endpointPort = .any
            }
            params.requiredLocalEndpoint = NWEndpoint.hostPort(
                host: .ipv4(.loopback),
                port: endpointPort
            )

            let newListener = try NWListener(using: params)
            self.listener = newListener

            newListener.stateUpdateHandler = { [weak self] state in
                guard let self = self else { return }
                switch state {
                case .ready:
                    self.isStarting = false
                    let actualPort = newListener.port?.rawValue ?? desiredPort ?? 0
                    DispatchQueue.main.async {
                        self.port = actualPort > 0 ? actualPort : nil
                        self.isReady = actualPort > 0
                        self.lastError = nil
                    }
                case .failed(let error):
                    self.isStarting = false
                    if !self.usedFallbackPort {
                        self.usedFallbackPort = true
                        self.startListener(on: nil)
                    } else {
                        DispatchQueue.main.async {
                            self.isReady = false
                            self.lastError = "本機資源伺服器啟動失敗：\(error.localizedDescription)"
                        }
                    }
                case .cancelled:
                    self.isStarting = false
                    DispatchQueue.main.async {
                        self.isReady = false
                    }
                default:
                    break
                }
            }

            newListener.newConnectionHandler = { [weak self] connection in
                self?.handleConnection(connection)
            }

            newListener.start(queue: queue)
        } catch {
            self.isStarting = false
            if !self.usedFallbackPort {
                self.usedFallbackPort = true
                self.startListener(on: nil)
            } else {
                DispatchQueue.main.async {
                    self.isReady = false
                    self.lastError = "建立本機監聽失敗：\(error.localizedDescription)"
                }
            }
        }
    }

    private func handleConnection(_ connection: NWConnection) {
        connection.start(queue: queue)
        receiveHTTPRequest(on: connection, buffer: Data())
    }

    private func receiveHTTPRequest(on connection: NWConnection, buffer: Data) {
        connection.receive(minimumIncompleteLength: 1, maximumLength: 65536) { [weak self] data, _, isComplete, error in
            guard let self = self else {
                connection.cancel()
                return
            }

            if error != nil {
                connection.cancel()
                return
            }

            var accumulated = buffer
            if let chunk = data {
                accumulated.append(chunk)
            }

            let headerDelimiter = Data([13, 10, 13, 10]) // \r\n\r\n
            if accumulated.range(of: headerDelimiter) != nil || isComplete || accumulated.count >= 65536 {
                self.processRequestData(accumulated, on: connection)
            } else {
                self.receiveHTTPRequest(on: connection, buffer: accumulated)
            }
        }
    }

    private func processRequestData(_ data: Data, on connection: NWConnection) {
        guard let requestText = String(data: data, encoding: .utf8) ?? String(data: data, encoding: .ascii),
              let firstLine = requestText.components(separatedBy: "\r\n").first else {
            sendResponse(status: "400 Bad Request", mimeType: "text/plain; charset=utf-8", body: Data("Bad Request".utf8), headOnly: false, on: connection)
            return
        }

        let parts = firstLine.split(separator: " ")
        guard parts.count >= 2 else {
            sendResponse(status: "400 Bad Request", mimeType: "text/plain; charset=utf-8", body: Data("Bad Request".utf8), headOnly: false, on: connection)
            return
        }

        let method = String(parts[0]).uppercased()
        let rawTarget = String(parts[1])

        if method == "OPTIONS" {
            sendResponse(status: "204 No Content", mimeType: "text/plain; charset=utf-8", body: Data(), headOnly: true, on: connection)
            return
        }

        guard method == "GET" || method == "HEAD" else {
            sendResponse(status: "405 Method Not Allowed", mimeType: "text/plain; charset=utf-8", body: Data("Method Not Allowed".utf8), headOnly: false, on: connection)
            return
        }

        let headOnly = (method == "HEAD")
        guard let fileURL = resolveSafeFileURL(for: rawTarget) else {
            sendResponse(status: "404 Not Found", mimeType: "text/plain; charset=utf-8", body: Data("Not Found".utf8), headOnly: headOnly, on: connection)
            return
        }

        do {
            let fileData = try Data(contentsOf: fileURL, options: .mappedIfSafe)
            let mime = mimeType(for: fileURL.pathExtension.lowercased())
            sendResponse(status: "200 OK", mimeType: mime, body: fileData, headOnly: headOnly, on: connection)
        } catch {
            sendResponse(status: "404 Not Found", mimeType: "text/plain; charset=utf-8", body: Data("Not Found".utf8), headOnly: headOnly, on: connection)
        }
    }

    private func resolveSafeFileURL(for rawTarget: String) -> URL? {
        let withoutFragment = rawTarget.components(separatedBy: "#").first ?? rawTarget
        let withoutQuery = withoutFragment.components(separatedBy: "?").first ?? withoutFragment
        let decodedPath = withoutQuery.removingPercentEncoding ?? withoutQuery

        var relativePath = decodedPath
        while relativePath.hasPrefix("/") {
            relativePath.removeFirst()
        }
        if relativePath.isEmpty {
            relativePath = "index.html"
        }

        var candidateURL = webRootURL.appendingPathComponent(relativePath).standardizedFileURL
        var isDirectory: ObjCBool = false
        if FileManager.default.fileExists(atPath: candidateURL.path, isDirectory: &isDirectory) {
            if isDirectory.boolValue {
                candidateURL = candidateURL.appendingPathComponent("index.html").standardizedFileURL
            }
        }

        let rootPath = webRootURL.standardizedFileURL.path
        let candidatePath = candidateURL.path
        guard candidatePath == rootPath || candidatePath.hasPrefix(rootPath + "/") else {
            return nil
        }

        guard FileManager.default.fileExists(atPath: candidatePath, isDirectory: &isDirectory), !isDirectory.boolValue else {
            return nil
        }

        return candidateURL
    }

    private func sendResponse(status: String, mimeType: String, body: Data, headOnly: Bool, on connection: NWConnection) {
        let headerString = [
            "HTTP/1.1 \(status)",
            "Content-Type: \(mimeType)",
            "Content-Length: \(body.count)",
            "Cache-Control: no-cache",
            "Access-Control-Allow-Origin: *",
            "Access-Control-Allow-Methods: GET, HEAD, OPTIONS",
            "Access-Control-Allow-Headers: *",
            "Connection: close",
            "",
            ""
        ].joined(separator: "\r\n")

        var payload = Data(headerString.utf8)
        if !headOnly && !body.isEmpty {
            payload.append(body)
        }

        connection.send(content: payload, completion: .contentProcessed { _ in
            connection.cancel()
        })
    }

    private func mimeType(for ext: String) -> String {
        switch ext {
        case "html", "htm":
            return "text/html; charset=utf-8"
        case "js", "mjs":
            return "application/javascript; charset=utf-8"
        case "css":
            return "text/css; charset=utf-8"
        case "svg":
            return "image/svg+xml"
        case "png":
            return "image/png"
        case "jpg", "jpeg":
            return "image/jpeg"
        case "webp":
            return "image/webp"
        case "gif":
            return "image/gif"
        case "ico":
            return "image/x-icon"
        case "json":
            return "application/json; charset=utf-8"
        case "webmanifest":
            return "application/manifest+json; charset=utf-8"
        case "wasm":
            return "application/wasm"
        case "woff2":
            return "font/woff2"
        case "woff":
            return "font/woff"
        case "ttf":
            return "font/ttf"
        case "mp4":
            return "video/mp4"
        case "txt":
            return "text/plain; charset=utf-8"
        default:
            return "application/octet-stream"
        }
    }
}

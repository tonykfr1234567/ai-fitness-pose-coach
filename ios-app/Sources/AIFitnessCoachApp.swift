import SwiftUI

@main
struct AIFitnessCoachApp: App {
    @StateObject private var assetServer = LocalAssetServer(preferredPort: 18765)
    @Environment(\.scenePhase) private var scenePhase

    private let appBackground = Color(red: 5.0 / 255.0, green: 10.0 / 255.0, blue: 20.0 / 255.0)

    var body: some Scene {
        WindowGroup {
            ZStack {
                appBackground.ignoresSafeArea()

                if assetServer.isReady, let url = assetServer.baseURL {
                    FitnessWebView(url: url) {
                        assetServer.ensureRunning()
                    }
                    .ignoresSafeArea()
                } else {
                    VStack(spacing: 16) {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: .mint))
                            .scaleEffect(1.25)

                        Text("AI 健身姿勢教練")
                            .font(.headline)
                            .foregroundColor(.white)

                        if let errorMessage = assetServer.lastError {
                            Text(errorMessage)
                                .font(.footnote)
                                .foregroundColor(.orange)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 24)

                            Button("重新啟動引擎") {
                                assetServer.start()
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(.mint)
                        } else {
                            Text("正在啟動離線本機視覺引擎...")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                        }
                    }
                    .padding()
                }
            }
            .preferredColorScheme(.dark)
            .onAppear {
                assetServer.start()
            }
            .onChange(of: scenePhase) { newPhase in
                if newPhase == .active {
                    assetServer.ensureRunning()
                }
            }
        }
    }
}

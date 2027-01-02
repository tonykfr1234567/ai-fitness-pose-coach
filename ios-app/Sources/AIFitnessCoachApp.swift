import SwiftUI

@main
struct AIFitnessCoachApp: App {
    @StateObject private var assetServer = LocalAssetServer(preferredPort: 18765)
    @Environment(\.scenePhase) private var scenePhase
    @AppStorage("aiFitnessCoach.isDarkTheme") private var isDarkTheme: Bool = false

    private var appBackground: Color {
        if isDarkTheme {
            return Color(red: 9.0 / 255.0, green: 9.0 / 255.0, blue: 11.0 / 255.0)
        }
        return Color(red: 243.0 / 255.0, green: 244.0 / 255.0, blue: 246.0 / 255.0)
    }

    private var primaryText: Color {
        isDarkTheme ? .white : Color(red: 17.0 / 255.0, green: 24.0 / 255.0, blue: 39.0 / 255.0)
    }

    private var secondaryText: Color {
        isDarkTheme ? Color(white: 0.65) : Color(red: 100.0 / 255.0, green: 116.0 / 255.0, blue: 139.0 / 255.0)
    }

    private let accentOrange = Color(red: 249.0 / 255.0, green: 115.0 / 255.0, blue: 22.0 / 255.0)

    var body: some Scene {
        WindowGroup {
            ZStack {
                appBackground.ignoresSafeArea()

                if assetServer.isReady, let url = assetServer.baseURL {
                    FitnessWebView(
                        url: url,
                        isDarkTheme: isDarkTheme,
                        onServerNeeded: {
                            assetServer.ensureRunning()
                        },
                        onThemeChange: { dark in
                            if isDarkTheme != dark {
                                isDarkTheme = dark
                            }
                        }
                    )
                    .ignoresSafeArea()
                } else {
                    VStack(spacing: 16) {
                        ProgressView()
                            .progressViewStyle(CircularProgressViewStyle(tint: accentOrange))
                            .scaleEffect(1.2)

                        Text("AI 健身姿勢教練")
                            .font(.headline)
                            .foregroundColor(primaryText)

                        if let errorMessage = assetServer.lastError {
                            Text(errorMessage)
                                .font(.footnote)
                                .foregroundColor(accentOrange)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal, 24)

                            Button("重新啟動引擎") {
                                assetServer.start()
                            }
                            .buttonStyle(.borderedProminent)
                            .tint(primaryText)
                        } else {
                            Text("正在啟動離線本機視覺引擎...")
                                .font(.subheadline)
                                .foregroundColor(secondaryText)
                        }
                    }
                    .padding()
                }
            }
            .preferredColorScheme(isDarkTheme ? .dark : .light)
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

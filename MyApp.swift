import SwiftUI

@main
struct OrigameApp: App {
    @State private var progressStore = OrigameProgressStore()
    
    init() {
        _ = SoundManager.shared
    }
    
    var body: some Scene {
        WindowGroup {
            SplashScreenView()
                .environment(progressStore)
                .preferredColorScheme(.light)
        }
    }
}

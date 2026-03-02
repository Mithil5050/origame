import SwiftUI

@main
struct OrigameApp: App {
    init() {
        _ = SoundManager.shared
    }
    
    var body: some Scene {
        WindowGroup {
            SplashScreenView()
                .preferredColorScheme(.dark)
        }
    }
}

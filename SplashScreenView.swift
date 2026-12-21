import SwiftUI

struct SplashScreenView: View {
    @State private var isActive = false
    @State private var logoScale: CGFloat = 0.72
    @State private var logoOpacity: Double = 0.0
    @State private var textOpacity: Double = 0.0
    @State private var floatingOffset: CGFloat = 6
    
    var body: some View {
        if isActive {
            HomeGalleryView()
                .transition(.opacity)
        } else {
            ZStack {
                CraftDotGridBackground(showGridLines: true)
                
                // Subtle pastel craft glows
                Circle()
                    .fill(OrigameTheme.secondary.opacity(0.14))
                    .frame(width: 340, height: 340)
                    .blur(radius: 90)
                    .offset(x: -140, y: -120)
                
                Circle()
                    .fill(OrigameTheme.primary.opacity(0.14))
                    .frame(width: 340, height: 340)
                    .blur(radius: 90)
                    .offset(x: 140, y: 120)
                
                VStack(spacing: 22) {
                    AppLogoTile(size: 112, showSparkleBadge: false)
                        .scaleEffect(logoScale)
                        .opacity(logoOpacity)
                        .offset(y: floatingOffset)
                    
                    VStack(spacing: 10) {
                        HStack(spacing: 10) {
                            Text("Origapals")
                                .font(OrigameTheme.font(size: 46, weight: .heavy))
                                .foregroundColor(OrigameTheme.ink)
                            
                            KidsLabBadge()
                        }
                        
                        Text("Fold, Create, Enjoy!")
                            .font(OrigameTheme.font(size: 18, weight: .bold))
                            .foregroundColor(OrigameTheme.inkSecondary)
                    }
                    .opacity(textOpacity)
                }
            }
            .onAppear {
                withAnimation(.spring(response: 0.65, dampingFraction: 0.72)) {
                    logoScale = 1.0
                    logoOpacity = 1.0
                }
                withAnimation(.easeOut(duration: 0.55).delay(0.25)) {
                    textOpacity = 1.0
                }
                withAnimation(.easeInOut(duration: 1.5).repeatForever(autoreverses: true)) {
                    floatingOffset = -6
                }
                Task { @MainActor in
                    try? await Task.sleep(for: .seconds(1.7))
                    withAnimation(.easeInOut(duration: 0.35)) {
                        isActive = true
                    }
                }
            }
        }
    }
}

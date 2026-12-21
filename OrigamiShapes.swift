import SwiftUI

// MARK: - Shapes

struct ButterflyShape: Shape {
    var pointiness: CGFloat
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.height))
        path.addCurve(to: CGPoint(x: rect.maxX, y: rect.minY), control1: CGPoint(x: rect.maxX * pointiness, y: rect.maxY), control2: CGPoint(x: rect.maxX, y: rect.midY))
        path.addCurve(to: CGPoint(x: rect.midX, y: rect.maxY * 0.8), control1: CGPoint(x: rect.midX, y: rect.minY), control2: CGPoint(x: rect.midX, y: rect.maxY))
        return path
    }
}

struct AirplaneVictoryShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.midX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY * 0.8))
        path.addLine(to: CGPoint(x: rect.midX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.minX, y: rect.maxY * 0.8))
        path.closeSubpath()
        return path
    }
}

struct BoatHullShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.width * 0.1, y: rect.height))
        path.addLine(to: CGPoint(x: rect.width * 0.9, y: rect.height))
        path.addLine(to: CGPoint(x: rect.width, y: 0))
        path.addLine(to: CGPoint(x: 0, y: 0))
        path.closeSubpath()
        return path
    }
}

struct Triangle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.closeSubpath()
        return path
    }
}

struct PaperShape: Shape {
    let points: [CGPoint]
    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard let first = points.first else { return path }
        path.move(to: CGPoint(x: first.x * rect.width, y: first.y * rect.height))
        for i in 1..<points.count { path.addLine(to: CGPoint(x: points[i].x * rect.width, y: points[i].y * rect.height)) }
        path.closeSubpath()
        return path
    }
}

struct VectorCreaseLine: Shape {
    let points: [CGPoint]
    func path(in rect: CGRect) -> Path {
        var path = Path()
        guard points.count >= 2 else { return path }
        path.move(to: CGPoint(x: points[0].x * rect.width, y: points[0].y * rect.height))
        for i in 1..<points.count { path.addLine(to: CGPoint(x: points[i].x * rect.width, y: points[i].y * rect.height)) }
        return path
    }
}

// MARK: - Unified Origami Vector Artwork

struct OrigamiAnimalArtwork: View {
    let projectTitle: String
    let accentColor: Color
    
    var body: some View {
        switch projectTitle {
        case "Jumpy Frog":
            FrogVictoryGraphic(color: accentColor)
        case "Cute Bunny":
            RabbitVictoryGraphic(color: accentColor)
        case "Blue Whale":
            WhaleFoldGraphic(color: accentColor)
        case "Puppy Dog":
            DogVictoryGraphic(color: accentColor)
        case "Cute Kitty":
            CatVictoryGraphic(color: accentColor)
        case "Origami Fox":
            FoxVictoryGraphic(color: accentColor)
        case "Origami Heart":
            HeartVictoryGraphic(color: accentColor)
        case "Paper Tulip":
            TulipFoldGraphic(color: accentColor)
        case "Secret Envelope":
            EnvelopeFoldGraphic(color: accentColor)
        case "Little Penguin":
            PenguinFoldGraphic(color: accentColor)
        case "Paper Glider":
            FoldIllustrationView(illustration: .glider, color: accentColor)
        case "Little Goldfish":
            FoldIllustrationView(illustration: .goldfish, color: accentColor)
        case "Flutter Butterfly":
            FoldIllustrationView(illustration: .butterfly, color: accentColor)
        case "Monster Bookmark":
            FoldIllustrationView(illustration: .bookmark, color: accentColor)
        case "Lucky Star":
            FoldIllustrationView(illustration: .star, color: accentColor)
        default:
            SailboatFoldGraphic(color: accentColor)
        }
    }
}

private struct TulipFoldGraphic: View {
    let color: Color

    var body: some View {
        ZStack {
            PaperShape(points: [
                CGPoint(x: 0.16, y: 0.37), CGPoint(x: 0.35, y: 0.46),
                CGPoint(x: 0.5, y: 0.14), CGPoint(x: 0.65, y: 0.46),
                CGPoint(x: 0.84, y: 0.37), CGPoint(x: 0.70, y: 0.76),
                CGPoint(x: 0.30, y: 0.76)
            ])
            .fill(color)

            PaperShape(points: [
                CGPoint(x: 0.16, y: 0.37), CGPoint(x: 0.65, y: 0.76),
                CGPoint(x: 0.30, y: 0.76)
            ])
            .fill(.white.opacity(0.24))

            PaperShape(points: [
                CGPoint(x: 0.84, y: 0.37), CGPoint(x: 0.39, y: 0.76),
                CGPoint(x: 0.70, y: 0.76)
            ])
            .fill(.black.opacity(0.10))
        }
    }
}

private struct EnvelopeFoldGraphic: View {
    let color: Color

    var body: some View {
        ZStack {
            PaperShape(points: [
                CGPoint(x: 0.10, y: 0.22), CGPoint(x: 0.90, y: 0.22),
                CGPoint(x: 0.90, y: 0.78), CGPoint(x: 0.10, y: 0.78)
            ])
            .fill(color)

            PaperShape(points: [
                CGPoint(x: 0.10, y: 0.78), CGPoint(x: 0.50, y: 0.42),
                CGPoint(x: 0.90, y: 0.78)
            ])
            .fill(.white.opacity(0.23))

            PaperShape(points: [
                CGPoint(x: 0.10, y: 0.22), CGPoint(x: 0.90, y: 0.22),
                CGPoint(x: 0.50, y: 0.64)
            ])
            .fill(.white.opacity(0.55))
        }
    }
}

private struct PenguinFoldGraphic: View {
    let color: Color

    var body: some View {
        ZStack {
            PaperShape(points: [
                CGPoint(x: 0.32, y: 0.18), CGPoint(x: 0.68, y: 0.18),
                CGPoint(x: 0.775, y: 0.275), CGPoint(x: 0.775, y: 0.725),
                CGPoint(x: 0.73, y: 0.77), CGPoint(x: 0.27, y: 0.77),
                CGPoint(x: 0.225, y: 0.725), CGPoint(x: 0.225, y: 0.275)
            ])
            .fill(color)

            PaperShape(points: [
                CGPoint(x: 0.225, y: 0.275), CGPoint(x: 0.45, y: 0.50),
                CGPoint(x: 0.225, y: 0.725)
            ])
            .fill(.white.opacity(0.92))

            PaperShape(points: [
                CGPoint(x: 0.775, y: 0.275), CGPoint(x: 0.55, y: 0.50),
                CGPoint(x: 0.775, y: 0.725)
            ])
            .fill(.white)

            PaperShape(points: [
                CGPoint(x: 0.27, y: 0.77), CGPoint(x: 0.50, y: 0.54),
                CGPoint(x: 0.73, y: 0.77)
            ])
            .fill(.white.opacity(0.84))

            PaperShape(points: [
                CGPoint(x: 0.32, y: 0.18), CGPoint(x: 0.68, y: 0.18),
                CGPoint(x: 0.50, y: 0.36)
            ])
            .fill(.white)

            PenguinFaceDrawnOverlay()
        }
    }
}

struct PenguinFaceDrawnOverlay: View {
    var body: some View {
        GeometryReader { geometry in
            let size = geometry.size
            Circle()
                .fill(OrigameTheme.ink)
                .frame(width: size.width * 0.045, height: size.height * 0.045)
                .position(x: size.width * 0.42, y: size.height * 0.23)
            Circle()
                .fill(OrigameTheme.ink)
                .frame(width: size.width * 0.045, height: size.height * 0.045)
                .position(x: size.width * 0.58, y: size.height * 0.23)
            PaperShape(points: [
                CGPoint(x: 0.45, y: 0.26), CGPoint(x: 0.55, y: 0.26),
                CGPoint(x: 0.50, y: 0.34)
            ])
            .fill(OrigameTheme.orange)
        }
        .allowsHitTesting(false)
        .accessibilityHidden(true)
    }
}

struct WhaleFoldGraphic: View {
    var color: Color
    
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                // Main whale body fold
                Path { p in
                    p.move(to: CGPoint(x: w * 0.08, y: h * 0.56))
                    p.addLine(to: CGPoint(x: w * 0.32, y: h * 0.34))
                    p.addLine(to: CGPoint(x: w * 0.72, y: h * 0.54))
                    p.addLine(to: CGPoint(x: w * 0.52, y: h * 0.72))
                    p.addLine(to: CGPoint(x: w * 0.16, y: h * 0.70))
                    p.closeSubpath()
                }
                .fill(color)
                
                // Lighter belly fold facet
                Path { p in
                    p.move(to: CGPoint(x: w * 0.16, y: h * 0.70))
                    p.addLine(to: CGPoint(x: w * 0.52, y: h * 0.72))
                    p.addLine(to: CGPoint(x: w * 0.72, y: h * 0.54))
                    p.addLine(to: CGPoint(x: w * 0.36, y: h * 0.62))
                    p.closeSubpath()
                }
                .fill(Color(hex: 0x0284C7).opacity(0.6))
                
                // Upturned tail fin
                Path { p in
                    p.move(to: CGPoint(x: w * 0.70, y: h * 0.56))
                    p.addLine(to: CGPoint(x: w * 0.84, y: h * 0.24))
                    p.addLine(to: CGPoint(x: w * 0.94, y: h * 0.24))
                    p.addLine(to: CGPoint(x: w * 0.86, y: h * 0.58))
                    p.closeSubpath()
                }
                .fill(Color(hex: 0x0369A1))
                
                // Cute cheek blush
                Circle()
                    .fill(OrigameTheme.primary.opacity(0.65))
                    .frame(width: w * 0.07, height: w * 0.07)
                    .position(x: w * 0.21, y: h * 0.61)
                
                // Expressive whale eye
                Circle()
                    .fill(Color.white)
                    .frame(width: w * 0.15, height: w * 0.15)
                    .position(x: w * 0.26, y: h * 0.51)
                Circle()
                    .fill(OrigameTheme.ink)
                    .frame(width: w * 0.08, height: w * 0.08)
                    .position(x: w * 0.27, y: h * 0.51)
                Circle()
                    .fill(Color.white)
                    .frame(width: w * 0.028, height: w * 0.028)
                    .position(x: w * 0.255, y: h * 0.495)
            }
        }
    }
}

struct SailboatFoldGraphic: View {
    var color: Color
    
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            ZStack {
                // Main white sail
                Path { p in
                    p.move(to: CGPoint(x: w * 0.50, y: h * 0.12))
                    p.addLine(to: CGPoint(x: w * 0.22, y: h * 0.62))
                    p.addLine(to: CGPoint(x: w * 0.50, y: h * 0.62))
                    p.closeSubpath()
                }
                .fill(Color.white)
                .shadow(color: Color.black.opacity(0.08), radius: 3, y: 2)
                
                // Accent secondary sail
                Path { p in
                    p.move(to: CGPoint(x: w * 0.52, y: h * 0.18))
                    p.addLine(to: CGPoint(x: w * 0.78, y: h * 0.62))
                    p.addLine(to: CGPoint(x: w * 0.52, y: h * 0.62))
                    p.closeSubpath()
                }
                .fill(OrigameTheme.primary.opacity(0.9))
                
                // Mast line
                Path { p in
                    p.move(to: CGPoint(x: w * 0.51, y: h * 0.12))
                    p.addLine(to: CGPoint(x: w * 0.51, y: h * 0.66))
                }
                .stroke(OrigameTheme.ink.opacity(0.25), lineWidth: 2)
                
                // Boat hull
                Path { p in
                    p.move(to: CGPoint(x: w * 0.16, y: h * 0.66))
                    p.addLine(to: CGPoint(x: w * 0.84, y: h * 0.66))
                    p.addLine(to: CGPoint(x: w * 0.72, y: h * 0.86))
                    p.addLine(to: CGPoint(x: w * 0.28, y: h * 0.86))
                    p.closeSubpath()
                }
                .fill(color)
            }
        }
    }
}

// MARK: - Pastel Crease Preview Box (Used in Gallery Cards)

struct OrigamiCardPreviewBox: View {
    let project: OrigamiProject
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [project.cardTint.opacity(0.85), project.cardTint.opacity(0.45)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
            
            // Subtle dashed origami fold diagram lines
            Canvas { context, size in
                let dashStyle = StrokeStyle(lineWidth: 1.2, dash: [5, 5])
                let strokeColor = project.accentColor.opacity(0.24)
                
                var path = Path()
                if project.title == "Cute Kitty" {
                    let inset: CGFloat = 24
                    let rect = CGRect(x: size.width / 2 - inset * 1.4, y: size.height / 2 - inset * 1.4, width: inset * 2.8, height: inset * 2.8)
                    path.addEllipse(in: rect)
                } else {
                    path.move(to: CGPoint(x: 16, y: size.height / 2))
                    path.addLine(to: CGPoint(x: size.width - 16, y: size.height / 2))
                    path.move(to: CGPoint(x: size.width / 2, y: 12))
                    path.addLine(to: CGPoint(x: size.width / 2, y: size.height - 12))
                }
                context.stroke(path, with: .color(strokeColor), style: dashStyle)
            }
            
            OrigamiAnimalArtwork(projectTitle: project.title, accentColor: project.accentColor)
                .frame(width: 96, height: 96)
                .shadow(color: project.accentColor.opacity(0.25), radius: 8, y: 5)
            
            // Top-right fold count badge
            VStack {
                HStack {
                    Spacer()
                    HStack(spacing: 4) {
                        Image(systemName: "square.stack.3d.up.fill")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(project.accentColor)
                        Text("\(project.steps.count) Folds")
                            .font(OrigameTheme.font(size: 11, weight: .bold))
                            .foregroundColor(OrigameTheme.ink)
                    }
                    .padding(.horizontal, 9)
                    .padding(.vertical, 5)
                    .background(Color.white.opacity(0.92), in: Capsule())
                    .shadow(color: Color.black.opacity(0.06), radius: 3, y: 1)
                }
                Spacer()
            }
            .padding(10)
        }
    }
}

// MARK: - Workspace Craft Background (Grid + Props + Wooden Ruler)

struct CraftWorkspaceBackground: View {
    let difficultyLabel: String
    let showCornerProps: Bool
    
    var body: some View {
        ZStack {
            CraftDotGridBackground(showGridLines: true)
            
            if showCornerProps {
                VStack {
                    HStack(alignment: .top) {
                        // Top-left craft tape + yellow star sticker
                        VStack(alignment: .leading, spacing: 10) {
                            WashiTapeStrip(color: OrigameTheme.primary.opacity(0.45), width: 78, height: 22, rotation: .degrees(-10))
                            
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .fill(OrigameTheme.tertiary)
                                .frame(width: 40, height: 40)
                                .overlay(
                                    Image(systemName: "star.fill")
                                        .font(.system(size: 18, weight: .bold))
                                        .foregroundColor(Color(hex: 0xFFF3C4))
                                )
                                .rotationEffect(.degrees(7))
                                .shadow(color: Color.black.opacity(0.08), radius: 4, y: 2)
                                .padding(.leading, 4)
                        }
                        .padding(.leading, 22)
                        .padding(.top, 92)
                        
                        Spacer()
                        
                        // Top-right Difficulty paper tag + blue pastel pencil prop
                        ZStack(alignment: .bottomTrailing) {
                            VStack(spacing: 6) {
                                RoundedRectangle(cornerRadius: 3, style: .continuous)
                                    .fill(Color(hex: 0xE7B887))
                                    .frame(width: 24, height: 14)
                                    .overlay(
                                        Circle()
                                            .fill(Color.white)
                                            .frame(width: 5, height: 5)
                                    )
                                
                                Text("Difficulty: \(difficultyLabel)")
                                    .font(OrigameTheme.font(size: 11, weight: .bold))
                                    .foregroundColor(OrigameTheme.inkSecondary)
                            }
                            .padding(.horizontal, 12)
                            .padding(.vertical, 12)
                            .background(Color.white.opacity(0.95), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(OrigameTheme.border, lineWidth: 1)
                            )
                            .rotationEffect(.degrees(4))
                            .shadow(color: Color.black.opacity(0.06), radius: 5, y: 2)
                            
                            Capsule()
                                .fill(Color(hex: 0x93C5FD))
                                .frame(width: 11, height: 48)
                                .rotationEffect(.degrees(-40))
                                .offset(x: -14, y: 22)
                        }
                        .padding(.trailing, 24)
                        .padding(.top, 96)
                    }
                    Spacer()
                }
                .allowsHitTesting(false)
            }
            
            VStack {
                Spacer()
                CraftRulerBar()
            }
            .ignoresSafeArea(edges: .bottom)
            .allowsHitTesting(false)
        }
    }
}

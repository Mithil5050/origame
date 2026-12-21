 import SwiftUI
import Observation

// MARK: - Design System Tokens

enum OrigameTheme {
    // Core Palette
    static let primary = Color(hex: 0xFF5E7E)       // Coral Pink
    static let primaryDeep = Color(hex: 0xB81D46)   // Deep Crimson for high-contrast accents
    static let secondary = Color(hex: 0x29B6F6)     // Sky Blue
    static let tertiary = Color(hex: 0xFFB500)      // Golden Amber
    static let creamCanvas = Color(hex: 0xFAF6EE)   // Warm Craft Paper Neutral
    static let surface = Color.white
    static let surfaceMuted = Color(hex: 0xF3EFE6)
    static let surfaceBlush = Color(hex: 0xFFE9EE)
    static let surfaceGold = Color(hex: 0xFFF4D8)
    static let surfaceLavender = Color(hex: 0xF1ECFA)
    static let surfaceMint = Color(hex: 0xE6F7EE)
    
    // Text & Borders
    static let ink = Color(hex: 0x24211E)
    static let inkSecondary = Color(hex: 0x7A7267)
    static let inkMuted = Color(hex: 0xA89F92)
    static let border = Color(hex: 0xE7E0D3)
    
    // Category / Model Accents
    static let easyGreen = Color(hex: 0x22B51E)
    static let easyGreenDark = Color(hex: 0x168A13)
    static let orange = Color(hex: 0xFF8A00)
    static let indigo = Color(hex: 0x5C6BC0)
    static let mint = Color(hex: 0x4DD0B8)
    
    // Washi Tape Colors
    static let washiBlue = Color(hex: 0xBAE6FD)
    static let washiPeach = Color(hex: 0xFDE68A)
    static let washiLemon = Color(hex: 0xFEF08A)
    static let washiPeriwinkle = Color(hex: 0xC7D2FE)
    static let washiPink = Color(hex: 0xFBCFE8)
    static let washiMint = Color(hex: 0xBBF7D0)
    
    // Typography Helpers (Rounded Friendly Typeface)
    static func font(size: CGFloat, weight: Font.Weight = .bold) -> Font {
        .system(size: size, weight: weight, design: .rounded)
    }
}

extension Color {
    init(hex: UInt, alpha: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: alpha
        )
    }
}

// MARK: - Paper Size Option

enum PaperSizeOption: String, CaseIterable, Identifiable {
    case square15cm = "Square 15cm"
    case mini10cm = "Mini 10cm"
    
    var id: String { rawValue }
    
    var baseDisplaySize: CGFloat {
        switch self {
        case .square15cm: return 340
        case .mini10cm: return 260
        }
    }
}

// MARK: - Persistent Progress Store

struct ScrapbookEntry: Identifiable, Codable, Hashable {
    let id: UUID
    let projectTitle: String
    let badgeName: String
    let timeFormatted: String
    let dateSaved: Date
    
    init(id: UUID = UUID(), projectTitle: String, badgeName: String, timeFormatted: String, dateSaved: Date = Date()) {
        self.id = id
        self.projectTitle = projectTitle
        self.badgeName = badgeName
        self.timeFormatted = timeFormatted
        self.dateSaved = dateSaved
    }
}

@Observable
@MainActor
final class OrigameProgressStore {
    private enum Keys {
        static let starsByProject = "origame.starsByProject"
        static let scrapbookEntries = "origame.scrapbookEntries"
        static let kidName = "origame.kidName"
        static let kidAge = "origame.kidAge"
        static let paperSize = "origame.paperSize"
    }
    
    var starsByProject: [String: Int] {
        didSet { saveStars() }
    }
    
    var scrapbookEntries: [ScrapbookEntry] {
        didSet { saveScrapbook() }
    }
    
    var kidName: String {
        didSet { UserDefaults.standard.set(kidName, forKey: Keys.kidName) }
    }
    
    var kidAge: Int {
        didSet { UserDefaults.standard.set(kidAge, forKey: Keys.kidAge) }
    }
    
    var paperSize: PaperSizeOption {
        didSet { UserDefaults.standard.set(paperSize.rawValue, forKey: Keys.paperSize) }
    }
    
    init() {
        if let data = UserDefaults.standard.data(forKey: Keys.starsByProject),
           let decoded = try? JSONDecoder().decode([String: Int].self, from: data) {
            self.starsByProject = decoded
        } else {
            self.starsByProject = [:]
        }
        
        if let data = UserDefaults.standard.data(forKey: Keys.scrapbookEntries),
           let decoded = try? JSONDecoder().decode([ScrapbookEntry].self, from: data) {
            self.scrapbookEntries = decoded
        } else {
            self.scrapbookEntries = []
        }
        
        let storedName = UserDefaults.standard.string(forKey: Keys.kidName)
        self.kidName = (storedName?.isEmpty == false) ? storedName! : "Leo"
        
        let storedAge = UserDefaults.standard.integer(forKey: Keys.kidAge)
        self.kidAge = storedAge > 0 ? storedAge : 7
        
        if let rawSize = UserDefaults.standard.string(forKey: Keys.paperSize),
           let option = PaperSizeOption(rawValue: rawSize) {
            self.paperSize = option
        } else {
            self.paperSize = .square15cm
        }
    }
    
    var totalStars: Int {
        starsByProject.values.reduce(0, +)
    }
    
    var completedCount: Int {
        starsByProject.filter { $0.value > 0 }.count
    }
    
    var rankTitle: String {
        switch totalStars {
        case 0..<3: return "Paper Explorer"
        case 3..<9: return "Clever Folder"
        case 9..<15: return "Origami Ace"
        default: return "Paper Master"
        }
    }
    
    func recordCompletion(for projectTitle: String, stars: Int = 3) {
        let current = starsByProject[projectTitle] ?? 0
        starsByProject[projectTitle] = max(current, stars)
    }
    
    func saveToScrapbook(projectTitle: String, badgeName: String, timeFormatted: String) {
        let entry = ScrapbookEntry(projectTitle: projectTitle, badgeName: badgeName, timeFormatted: timeFormatted)
        scrapbookEntries.insert(entry, at: 0)
    }
    
    func resetAllData() {
        starsByProject = [:]
        scrapbookEntries = []
        kidName = "Leo"
        kidAge = 7
        paperSize = .square15cm
        UserDefaults.standard.removeObject(forKey: Keys.starsByProject)
        UserDefaults.standard.removeObject(forKey: Keys.scrapbookEntries)
        UserDefaults.standard.removeObject(forKey: Keys.kidName)
        UserDefaults.standard.removeObject(forKey: Keys.kidAge)
        UserDefaults.standard.removeObject(forKey: Keys.paperSize)
    }
    
    private func saveStars() {
        if let data = try? JSONEncoder().encode(starsByProject) {
            UserDefaults.standard.set(data, forKey: Keys.starsByProject)
        }
    }
    
    private func saveScrapbook() {
        if let data = try? JSONEncoder().encode(scrapbookEntries) {
            UserDefaults.standard.set(data, forKey: Keys.scrapbookEntries)
        }
    }
}

// MARK: - Craft Paper Background

struct CraftDotGridBackground: View {
    var showGridLines: Bool = false
    
    var body: some View {
        ZStack {
            OrigameTheme.creamCanvas
                .ignoresSafeArea()
            
            Canvas { context, size in
                let spacing: CGFloat = 28
                
                if showGridLines {
                    var gridPath = Path()
                    for x in stride(from: CGFloat(0), through: size.width, by: spacing) {
                        gridPath.move(to: CGPoint(x: x, y: 0))
                        gridPath.addLine(to: CGPoint(x: x, y: size.height))
                    }
                    for y in stride(from: CGFloat(0), through: size.height, by: spacing) {
                        gridPath.move(to: CGPoint(x: 0, y: y))
                        gridPath.addLine(to: CGPoint(x: size.width, y: y))
                    }
                    context.stroke(gridPath, with: .color(Color(hex: 0xE6DCCB).opacity(0.45)), lineWidth: 0.75)
                }
                
                let dotColor = Color(hex: 0xD8CCB8).opacity(0.65)
                for x in stride(from: spacing / 2, through: size.width, by: spacing) {
                    for y in stride(from: spacing / 2, through: size.height, by: spacing) {
                        let rect = CGRect(x: x - 1.2, y: y - 1.2, width: 2.4, height: 2.4)
                        context.fill(Path(ellipseIn: rect), with: .color(dotColor))
                    }
                }
            }
            .ignoresSafeArea()
        }
    }
}

// MARK: - Craft Props & Badges

struct WashiTapeStrip: View {
    let color: Color
    var width: CGFloat = 68
    var height: CGFloat = 18
    var rotation: Angle = .degrees(-2)
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 3, style: .continuous)
                .fill(color.opacity(0.75))
            
            // Subtle diagonal craft stripes
            HStack(spacing: 6) {
                ForEach(0..<6, id: \.self) { _ in
                    Rectangle()
                        .fill(Color.white.opacity(0.28))
                        .frame(width: 4)
                        .rotationEffect(.degrees(25))
                }
            }
            .clipShape(RoundedRectangle(cornerRadius: 3, style: .continuous))
        }
        .frame(width: width, height: height)
        .rotationEffect(rotation)
        .shadow(color: Color.black.opacity(0.05), radius: 2, y: 1)
    }
}

struct AppLogoTile: View {
    var size: CGFloat = 54
    var showSparkleBadge: Bool = true
    
    var body: some View {
        ZStack(alignment: .topTrailing) {
            RoundedRectangle(cornerRadius: size * 0.23, style: .continuous)
                .fill(
                    LinearGradient(
                        colors: [Color(hex: 0x7B5CFF), Color(hex: 0xB845FF), Color(hex: 0xFF5E9D)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    )
                )
                .frame(width: size, height: size)
                .shadow(color: Color(hex: 0x8F4DFF).opacity(0.28), radius: 8, y: 4)
                .overlay(
                    ZStack {
                        // Back wing
                        PaperShape(points: [CGPoint(x: 0.44, y: 0.52), CGPoint(x: 0.14, y: 0.18), CGPoint(x: 0.62, y: 0.34)])
                            .fill(Color.white.opacity(0.82))
                        // Tail fold
                        PaperShape(points: [CGPoint(x: 0.18, y: 0.78), CGPoint(x: 0.44, y: 0.52), CGPoint(x: 0.32, y: 0.88)])
                            .fill(Color(red: 0.88, green: 0.94, blue: 1.0).opacity(0.88))
                        // Main body wing
                        PaperShape(points: [CGPoint(x: 0.44, y: 0.52), CGPoint(x: 0.80, y: 0.58), CGPoint(x: 0.18, y: 0.78)])
                            .fill(Color.white)
                        // Front raised wing
                        PaperShape(points: [CGPoint(x: 0.44, y: 0.52), CGPoint(x: 0.34, y: 0.08), CGPoint(x: 0.70, y: 0.44)])
                            .fill(Color.white.opacity(0.95))
                        // Neck & head
                        PaperShape(points: [CGPoint(x: 0.80, y: 0.58), CGPoint(x: 0.88, y: 0.24), CGPoint(x: 0.66, y: 0.48)])
                            .fill(Color(red: 0.97, green: 0.95, blue: 1.0))
                        // Golden beak
                        PaperShape(points: [CGPoint(x: 0.87, y: 0.24), CGPoint(x: 0.98, y: 0.20), CGPoint(x: 0.84, y: 0.32)])
                            .fill(OrigameTheme.tertiary)
                    }
                    .padding(size * 0.16)
                    .shadow(color: Color(hex: 0x200A47).opacity(0.16), radius: size * 0.04, y: size * 0.025)
                )
            
            if showSparkleBadge {
                Circle()
                    .fill(OrigameTheme.tertiary)
                    .frame(width: size * 0.30, height: size * 0.30)
                    .overlay(
                        Image(systemName: "plus")
                            .font(.system(size: size * 0.15, weight: .black))
                            .foregroundColor(.white)
                    )
                    .overlay(Circle().stroke(Color.white, lineWidth: 2))
                    .offset(x: size * 0.07, y: -size * 0.07)
            }
        }
    }
}

struct KidsLabBadge: View {
    var body: some View {
        Text("KIDS LAB")
            .font(OrigameTheme.font(size: 11, weight: .heavy))
            .tracking(0.6)
            .foregroundColor(OrigameTheme.primary)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(OrigameTheme.surfaceBlush, in: Capsule())
    }
}

// MARK: - Wooden Ruler Bar

struct CraftRulerBar: View {
    var maxCentimeters: Int = 35
    
    var body: some View {
        ZStack(alignment: .bottom) {
            LinearGradient(
                colors: [Color(hex: 0xE7C697), Color(hex: 0xDFB983)],
                startPoint: .top,
                endPoint: .bottom
            )
            .overlay(
                Rectangle()
                    .fill(Color(hex: 0xC69A60))
                    .frame(height: 1.5),
                alignment: .top
            )
            
            GeometryReader { geo in
                let width = geo.size.width
                let tickStep = max(width / CGFloat(maxCentimeters + 5), 6)
                let totalTicks = Int(width / tickStep)
                
                Canvas { context, size in
                    let markColor = Color(hex: 0x7B592B).opacity(0.65)
                    for i in 0...totalTicks {
                        let x = CGFloat(i) * tickStep + 14
                        guard x < size.width - 10 else { break }
                        let isMajor = i % 5 == 0
                        let h: CGFloat = isMajor ? 14 : 7
                        var path = Path()
                        path.move(to: CGPoint(x: x, y: 0))
                        path.addLine(to: CGPoint(x: x, y: h))
                        context.stroke(path, with: .color(markColor), lineWidth: isMajor ? 1.5 : 1.0)
                    }
                }
                
                HStack(spacing: 0) {
                    ForEach(0...((totalTicks / 5)), id: \.self) { group in
                        let cm = group * 5
                        if cm <= maxCentimeters {
                            Text(cm == 0 ? "0 cm" : "\(cm)")
                                .font(OrigameTheme.font(size: 10, weight: .bold))
                                .foregroundColor(Color(hex: 0x6B4C23))
                                .frame(width: tickStep * 5, alignment: .leading)
                        }
                    }
                    Spacer()
                }
                .padding(.leading, 12)
                .padding(.top, 14)
            }
            
            HStack {
                Spacer()
                HStack(spacing: 4) {
                    Text("Origapals Kids Workspace")
                        .font(OrigameTheme.font(size: 11, weight: .bold))
                        .foregroundColor(Color(hex: 0x6B4C23))
                    Image(systemName: "ruler.fill")
                        .font(.system(size: 10, weight: .bold))
                        .foregroundColor(OrigameTheme.secondary)
                }
                .padding(.trailing, 16)
                .padding(.bottom, 6)
            }
        }
        .frame(height: 30)
    }
}

// MARK: - Interactive Button Styles

struct BouncyCardButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.96 : 1.0)
            .animation(.interactiveSpring(response: 0.28, dampingFraction: 0.68), value: configuration.isPressed)
    }
}

struct BouncyPillButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.94 : 1.0)
            .opacity(configuration.isPressed ? 0.92 : 1.0)
            .animation(.interactiveSpring(response: 0.25, dampingFraction: 0.7), value: configuration.isPressed)
    }
}


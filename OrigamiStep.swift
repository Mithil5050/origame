import SwiftUI
import Observation

// MARK: - Computational Geometry

struct OrigamiMath {
    static func axis(from start: CGPoint, to end: CGPoint) -> (x: CGFloat, y: CGFloat, z: CGFloat) {
        return (x: end.x - start.x, y: end.y - start.y, z: 0)
    }
    
    static func anchor(from start: CGPoint, to end: CGPoint) -> UnitPoint {
        return UnitPoint(x: (start.x + end.x) / 2, y: (start.y + end.y) / 2)
    }
    
    static func mirror(_ point: CGPoint, start: CGPoint, end: CGPoint) -> CGPoint {
        let dx = end.x - start.x
        let dy = end.y - start.y
        let a = (dx * dx - dy * dy) / (dx * dx + dy * dy)
        let b = 2 * dx * dy / (dx * dx + dy * dy)
        let x2 = a * (point.x - start.x) + b * (point.y - start.y) + start.x
        let y2 = b * (point.x - start.x) - a * (point.y - start.y) + start.y
        return CGPoint(x: x2, y: y2)
    }
    
    static func mirror(polygons: [[CGPoint]], start: CGPoint, end: CGPoint) -> [[CGPoint]] {
        return polygons.map { poly in poly.map { mirror($0, start: start, end: end) } }
    }
    
    static func slice(_ polygon: [CGPoint], start: CGPoint, end: CGPoint) -> (staying: [CGPoint], moving: [CGPoint]) {
        var staying: [CGPoint] = []
        var moving: [CGPoint] = []
        
        let side = { (p: CGPoint) -> CGFloat in
            return (end.x - start.x) * (p.y - start.y) - (end.y - start.y) * (p.x - start.x)
        }
        
        for i in 0..<polygon.count {
            let current = polygon[i]
            let next = polygon[(i + 1) % polygon.count]
            let d1 = side(current)
            let d2 = side(next)
            
            if d1 >= -0.0001 { staying.append(current) }
            if d1 <= 0.0001 { moving.append(current) }
            
            if (d1 > 0.0001 && d2 < -0.0001) || (d1 < -0.0001 && d2 > 0.0001) {
                let a1 = next.y - current.y
                let b1 = current.x - next.x
                let c1 = a1 * current.x + b1 * current.y
                let a2 = end.y - start.y
                let b2 = start.x - end.x
                let c2 = a2 * start.x + b2 * start.y
                let det = a1 * b2 - a2 * b1
                if abs(det) > 0.00001 {
                    let intersection = CGPoint(x: (b2 * c1 - b1 * c2) / det, y: (a1 * c2 - a2 * c1) / det)
                    staying.append(intersection)
                    moving.append(intersection)
                }
            }
        }
        return (clean(staying), clean(moving))
    }
    
    static func slice(polygons: [[CGPoint]], start: CGPoint, end: CGPoint, filter: (([CGPoint]) -> Bool)? = nil) -> (staying: [[CGPoint]], moving: [[CGPoint]]) {
        var staying: [[CGPoint]] = []
        var moving: [[CGPoint]] = []
        for poly in polygons {
            if let filter = filter, !filter(poly) {
                staying.append(poly)
                continue
            }
            let (s, m) = slice(poly, start: start, end: end)
            if s.count >= 3 { staying.append(s) }
            if m.count >= 3 { moving.append(m) }
        }
        return (staying, moving)
    }
    
    private static func clean(_ poly: [CGPoint]) -> [CGPoint] {
        var result: [CGPoint] = []
        for p in poly {
            if result.isEmpty || hypot(result.last!.x - p.x, result.last!.y - p.y) > 0.001 { result.append(p) }
        }
        if result.count > 1 && hypot(result.first!.x - result.last!.x, result.first!.y - result.last!.y) < 0.001 { result.removeLast() }
        return result
    }
}

// MARK: - Builder

class OrigamiBuilder {
    var staticPolygons: [[CGPoint]]
    var whitePolygons: [[CGPoint]]
    var steps: [OrigamiStep] = []
    var isFlippedInternally: Bool = false
    var currentColorOverride: Color? = nil
    
    init(startPolygon: [CGPoint] = [CGPoint(x: 0, y: 0), CGPoint(x: 1, y: 0), CGPoint(x: 1, y: 1), CGPoint(x: 0, y: 1)]) {
        self.staticPolygons = [startPolygon]
        self.whitePolygons = []
    }
    
    func addFold(instruction: String, start: CGPoint, end: CGPoint, angle: Double = 180.0, filter: (([CGPoint]) -> Bool)? = nil) {
        let engineStart = isFlippedInternally ? CGPoint(x: 1.0 - start.x, y: start.y) : start
        let engineEnd = isFlippedInternally ? CGPoint(x: 1.0 - end.x, y: end.y) : end
        
        let staticSlices = OrigamiMath.slice(polygons: staticPolygons, start: engineStart, end: engineEnd, filter: filter)
        let whiteSlices = OrigamiMath.slice(polygons: whitePolygons, start: engineStart, end: engineEnd, filter: filter)
        
        let step = OrigamiStep(
            instruction: instruction,
            staticBase: staticSlices.staying, whiteBase: whiteSlices.staying,
            staticMoving: staticSlices.moving, whiteMoving: whiteSlices.moving,
            creaseStart: engineStart, creaseEnd: engineEnd,
            targetAngle: angle, isFlipStep: false, isNextPartStep: false,
            colorOverride: currentColorOverride
        )
        steps.append(step)
        
        let mirroredStatic = OrigamiMath.mirror(polygons: staticSlices.moving, start: engineStart, end: engineEnd)
        let mirroredWhite = OrigamiMath.mirror(polygons: whiteSlices.moving, start: engineStart, end: engineEnd)
        
        staticPolygons = staticSlices.staying + mirroredWhite
        whitePolygons = whiteSlices.staying + mirroredStatic
    }
    
    func addFlip(instruction: String) {
        isFlippedInternally.toggle()
        let step = OrigamiStep(
            instruction: instruction,
            staticBase: staticPolygons, whiteBase: whitePolygons,
            staticMoving: [], whiteMoving: [],
            creaseStart: .zero, creaseEnd: .zero,
            targetAngle: 0, isFlipStep: true, isNextPartStep: false,
            colorOverride: currentColorOverride
        )
        steps.append(step)
    }
    
    func startNewPart(instruction: String, startPolygon: [CGPoint], color: Color) {
        self.staticPolygons = [startPolygon]
        self.whitePolygons = []
        self.isFlippedInternally = false
        self.currentColorOverride = color
        
        let step = OrigamiStep(
            instruction: instruction,
            staticBase: staticPolygons, whiteBase: whitePolygons,
            staticMoving: [], whiteMoving: [],
            creaseStart: .zero, creaseEnd: .zero,
            targetAngle: 0, isFlipStep: false, isNextPartStep: true,
            colorOverride: color
        )
        steps.append(step)
    }
}

// MARK: - Data Models

struct OrigamiStep: Identifiable, Hashable {
    let id = UUID()
    let instruction: String
    let staticBase: [[CGPoint]]
    let whiteBase: [[CGPoint]]
    let staticMoving: [[CGPoint]]
    let whiteMoving: [[CGPoint]]
    let creaseStart: CGPoint
    let creaseEnd: CGPoint
    let targetAngle: Double
    var isFlipStep: Bool = false
    var isNextPartStep: Bool = false
    var colorOverride: Color? = nil
    
    var anchor: UnitPoint { OrigamiMath.anchor(from: creaseStart, to: creaseEnd) }
    var rotationAxis: (x: CGFloat, y: CGFloat, z: CGFloat) { OrigamiMath.axis(from: creaseStart, to: creaseEnd) }
    var creasePoints: [CGPoint] { [creaseStart, creaseEnd] }
    
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: OrigamiStep, rhs: OrigamiStep) -> Bool { lhs.id == rhs.id }
}

struct OrigamiProject: Identifiable, Hashable {
    let id = UUID()
    let title: String
    let subtitle: String
    let difficulty: String
    let iconName: String
    let emoji: String
    let accentColor: Color
    let cardTint: Color
    let washiColor: Color
    let victoryExclamation: String
    let victoryHeadline: String
    let badgeName: String
    let tapActionVerb: String
    let soundButtonLabel: String
    var steps: [OrigamiStep]
    
    var difficultyTierLabel: String {
        switch difficulty.lowercased() {
        case "beginner": return "Easy"
        case "intermediate": return "Medium"
        case "expert": return "Champion"
        default: return difficulty
        }
    }
    
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
    static func == (lhs: OrigamiProject, rhs: OrigamiProject) -> Bool { lhs.id == rhs.id }
}

// MARK: - Engine

@Observable
@MainActor
class OrigamiEngine {
    var currentProject: OrigamiProject?
    private(set) var currentStepIndex: Int = 0
    private(set) var isProjectComplete: Bool = false
    private(set) var isWaitingForDone: Bool = false
    private var projectStartDate: Date?
    private(set) var completedDurationSeconds: Int = 0
    
    var activeStep: OrigamiStep? {
        guard let project = currentProject, currentStepIndex < project.steps.count else { return nil }
        return project.steps[currentStepIndex]
    }
    
    var progressText: String {
        guard let project = currentProject else { return "" }
        return "Step \(currentStepIndex + 1) / \(project.steps.count)"
    }
    
    var elapsedTimeFormatted: String {
        let total = max(completedDurationSeconds, 1)
        let mins = total / 60
        let secs = total % 60
        if mins > 0 {
            return "\(mins)m \(secs)s"
        }
        return "\(secs)s"
    }
    
    func startProject(_ project: OrigamiProject) {
        self.currentProject = project
        self.currentStepIndex = 0
        self.isProjectComplete = false
        self.isWaitingForDone = false
        self.projectStartDate = Date()
        self.completedDurationSeconds = 0
    }
    
    func completeCurrentStep() {
        guard let project = currentProject else { return }
        if currentStepIndex < project.steps.count - 1 {
            currentStepIndex += 1
            UISelectionFeedbackGenerator().selectionChanged()
        } else {
            isWaitingForDone = true
            UISelectionFeedbackGenerator().selectionChanged()
        }
    }
    
    func previousStep() {
        guard currentProject != nil else { return }
        if isWaitingForDone {
            isWaitingForDone = false
            UISelectionFeedbackGenerator().selectionChanged()
            return
        }
        if currentStepIndex > 0 {
            currentStepIndex -= 1
            UISelectionFeedbackGenerator().selectionChanged()
        }
    }
    
    func expectedFlippedState(forStepIndex index: Int) -> Bool {
        guard let project = currentProject, !project.steps.isEmpty else { return false }
        let upperBound = min(index, project.steps.count)
        var flipped = false
        for i in 0..<upperBound {
            if project.steps[i].isNextPartStep {
                flipped = false
            } else if project.steps[i].isFlipStep {
                flipped.toggle()
            }
        }
        return flipped
    }
    
    func finishProject() {
        if let start = projectStartDate {
            completedDurationSeconds = max(Int(Date().timeIntervalSince(start)), 1)
        }
        isWaitingForDone = false
        isProjectComplete = true
        UINotificationFeedbackGenerator().notificationOccurred(.success)
    }
    
    // MARK: - Projects
    
    static let mockProjects: [OrigamiProject] = [
        buildWhale(), buildDog(), buildCat(), buildSailboat(),
        buildFrog(), buildRabbit(), buildFox(), buildHeart()
    ]
    
    static func buildFrog() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0), CGPoint(x: 1, y: 0.5), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0.5)])
        builder.addFold(instruction: "Fold the bottom corner up to the top corner.", start: CGPoint(x: 1, y: 0.5), end: CGPoint(x: 0, y: 0.5))
        builder.addFold(instruction: "Fold the top point down as shown.", start: CGPoint(x: 0, y: 0.25), end: CGPoint(x: 1, y: 0.25))
        builder.addFold(instruction: "Fold the left corner up to start the first eye.", start: CGPoint(x: 0.45, y: 0.5), end: CGPoint(x: 0.25, y: 0.15))
        builder.addFold(instruction: "Fold the right corner up for the other eye.", start: CGPoint(x: 0.75, y: 0.15), end: CGPoint(x: 0.55, y: 0.5))
        builder.addFold(instruction: "Fold the bottom point up to shape the chin.", start: CGPoint(x: 1, y: 0.42), end: CGPoint(x: 0, y: 0.42))
        builder.addFlip(instruction: "Turn the paper over to see your frog!")
        return OrigamiProject(
            title: "Jumpy Frog",
            subtitle: "Taps and jumps real far!",
            difficulty: "Intermediate",
            iconName: "leaf.fill",
            emoji: "🐸",
            accentColor: OrigameTheme.easyGreen,
            cardTint: Color(hex: 0xDCFCE7),
            washiColor: OrigameTheme.washiMint,
            victoryExclamation: "Ribbit!",
            victoryHeadline: "You made a Jumpy Frog!",
            badgeName: "Master Pond Jumper",
            tapActionVerb: "Hop",
            soundButtonLabel: "Hear Ribbit & Pond Splash",
            steps: builder.steps
        )
    }
    
    static func buildRabbit() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0.2), CGPoint(x: 1, y: 0.7), CGPoint(x: 0.5, y: 1.2), CGPoint(x: 0, y: 0.7)])
        builder.addFold(instruction: "Fold the bottom half up.", start: CGPoint(x: 1, y: 0.7), end: CGPoint(x: 0, y: 0.7))
        builder.addFold(instruction: "Fold the bottom edge up slightly.", start: CGPoint(x: 1, y: 0.6), end: CGPoint(x: 0, y: 0.6))
        builder.addFold(instruction: "Fold the left corner up to form an ear.", start: CGPoint(x: 0.46, y: 0.6), end: CGPoint(x: 0.0, y: 0.14))
        builder.addFold(instruction: "Fold the right corner up to form the other ear.", start: CGPoint(x: 1.0, y: 0.14), end: CGPoint(x: 0.54, y: 0.6))
        builder.addFlip(instruction: "Turn the paper over to see the face.")
        builder.addFold(instruction: "Fold the top point backwards to flatten the head.", start: CGPoint(x: 1, y: 0.4), end: CGPoint(x: 0, y: 0.4), angle: -180.0) { poly in
            let minY = poly.map { $0.y }.min() ?? 0
            return minY > 0.15
        }
        return OrigamiProject(
            title: "Cute Bunny",
            subtitle: "Fluffy ears & cute hop",
            difficulty: "Intermediate",
            iconName: "hare.fill",
            emoji: "🐰",
            accentColor: OrigameTheme.primary,
            cardTint: Color(hex: 0xFCE7F3),
            washiColor: OrigameTheme.washiPink,
            victoryExclamation: "Hop Hop!",
            victoryHeadline: "You made a Cute Bunny!",
            badgeName: "Fluffy Ear Crafter",
            tapActionVerb: "Hop",
            soundButtonLabel: "Hear Bunny Hop & Giggle",
            steps: builder.steps
        )
    }
    
    static func buildWhale() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0), CGPoint(x: 1, y: 0.5), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0.5)])
        builder.addFold(instruction: "Fold the top-right edge down to meet the center dotted line!", start: CGPoint(x: 0.25, y: 0.25), end: CGPoint(x: 1, y: 0.5))
        builder.addFold(instruction: "Fold the bottom-right edge up to meet the center line.", start: CGPoint(x: 1, y: 0.5), end: CGPoint(x: 0.25, y: 0.75))
        builder.addFold(instruction: "Fold the left pointy nose in to flatten the front.", start: CGPoint(x: 0.15, y: 0.8), end: CGPoint(x: 0.15, y: 0.2))
        builder.addFold(instruction: "Fold the entire whale in half!", start: CGPoint(x: 1, y: 0.5), end: CGPoint(x: 0, y: 0.5))
        builder.addFold(instruction: "Fold the tail up to make it swim!", start: CGPoint(x: 0.9, y: 0.2), end: CGPoint(x: 0.7, y: 0.5))
        return OrigamiProject(
            title: "Blue Whale",
            subtitle: "Gentle ocean swimmer",
            difficulty: "Beginner",
            iconName: "fish.fill",
            emoji: "🐳",
            accentColor: OrigameTheme.secondary,
            cardTint: Color(hex: 0xDBF4FF),
            washiColor: OrigameTheme.washiBlue,
            victoryExclamation: "Splash!",
            victoryHeadline: "You made a Friendly Blue Whale!",
            badgeName: "Master Ocean Folder",
            tapActionVerb: "Swim",
            soundButtonLabel: "Hear Splash & Whale Song",
            steps: builder.steps
        )
    }

    static func buildDog() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0), CGPoint(x: 1, y: 0.5), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0.5)])
        builder.addFold(instruction: "Fold the top point down to the bottom point to make a triangle.", start: CGPoint(x: 0, y: 0.5), end: CGPoint(x: 1, y: 0.5))
        builder.addFold(instruction: "Fold the left corner down to make a floppy ear.", start: CGPoint(x: 0.1, y: 0.75), end: CGPoint(x: 0.4, y: 0.5))
        builder.addFold(instruction: "Fold the right corner down to make the other ear.", start: CGPoint(x: 0.6, y: 0.5), end: CGPoint(x: 0.9, y: 0.75))
        builder.addFold(instruction: "Fold the bottom tip up a little to make the dog's snout.", start: CGPoint(x: 1, y: 0.9), end: CGPoint(x: 0, y: 0.9))
        return OrigamiProject(
            title: "Puppy Dog",
            subtitle: "Playful floppy ears",
            difficulty: "Beginner",
            iconName: "pawprint.fill",
            emoji: "🐶",
            accentColor: OrigameTheme.orange,
            cardTint: Color(hex: 0xFFEDD5),
            washiColor: OrigameTheme.washiPeach,
            victoryExclamation: "Woof! Woof!",
            victoryHeadline: "You made a Playful Puppy!",
            badgeName: "Best Buddy Folder",
            tapActionVerb: "Wag",
            soundButtonLabel: "Hear Happy Puppy Bark",
            steps: builder.steps
        )
    }
    
    static func buildCat() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0), CGPoint(x: 1, y: 0.5), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0.5)])
        builder.addFold(instruction: "Fold the top point down to make a triangle.", start: CGPoint(x: 0, y: 0.5), end: CGPoint(x: 1, y: 0.5))
        builder.addFold(instruction: "Fold the left corner up to make the left ear.", start: CGPoint(x: 0.25, y: 0.75), end: CGPoint(x: 0.1, y: 0.5))
        builder.addFold(instruction: "Fold the right corner up to make the right ear.", start: CGPoint(x: 0.9, y: 0.5), end: CGPoint(x: 0.75, y: 0.75))
        builder.addFlip(instruction: "Turn the paper over to see your kitty!")
        return OrigamiProject(
            title: "Cute Kitty",
            subtitle: "Whiskered best buddy",
            difficulty: "Beginner",
            iconName: "cat.fill",
            emoji: "🐱",
            accentColor: OrigameTheme.tertiary,
            cardTint: Color(hex: 0xFEF9C3),
            washiColor: OrigameTheme.washiLemon,
            victoryExclamation: "Meow!",
            victoryHeadline: "You made a Cute Kitty!",
            badgeName: "Purrfect Paper Crafter",
            tapActionVerb: "Purr",
            soundButtonLabel: "Hear Sweet Kitty Meow",
            steps: builder.steps
        )
    }

    static func buildFox() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0), CGPoint(x: 1, y: 0.5), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0.5)])
        builder.addFold(instruction: "Fold the top point down to make a triangle.", start: CGPoint(x: 0, y: 0.5), end: CGPoint(x: 1, y: 0.5))
        builder.addFold(instruction: "Fold the left corner up to make the left fox ear.", start: CGPoint(x: 0.2, y: 0.7), end: CGPoint(x: 0.1, y: 0.5))
        builder.addFold(instruction: "Fold the right corner up to make the right fox ear.", start: CGPoint(x: 0.9, y: 0.5), end: CGPoint(x: 0.8, y: 0.7))
        builder.addFlip(instruction: "Turn the paper over to see your fox!")
        return OrigamiProject(
            title: "Origami Fox",
            subtitle: "Clever woodland buddy",
            difficulty: "Intermediate",
            iconName: "service.dog.fill",
            emoji: "🦊",
            accentColor: OrigameTheme.orange,
            cardTint: Color(hex: 0xFFE8CC),
            washiColor: OrigameTheme.washiPeach,
            victoryExclamation: "Yip Yip!",
            victoryHeadline: "You made a Clever Fox!",
            badgeName: "Woodland Fold Master",
            tapActionVerb: "Pounce",
            soundButtonLabel: "Hear Woodland Fox Yip",
            steps: builder.steps
        )
    }
    
    static func buildHeart() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0), CGPoint(x: 1, y: 0.5), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0.5)])
        builder.addFold(instruction: "Fold the top point down to the center.", start: CGPoint(x: 0, y: 0.25), end: CGPoint(x: 1, y: 0.25))
        builder.addFold(instruction: "Fold the bottom point all the way up to the top edge.", start: CGPoint(x: 1, y: 0.625), end: CGPoint(x: 0, y: 0.625))
        builder.addFold(instruction: "Fold the right half diagonally up along the center.", start: CGPoint(x: 1.0, y: 0.125), end: CGPoint(x: 0, y: 1.125))
        builder.addFold(instruction: "Fold the left half diagonally up along the center.", start: CGPoint(x: 1.0, y: 1.125), end: CGPoint(x: 0, y: 0.125))
        builder.addFlip(instruction: "Turn the paper over.")
        return OrigamiProject(
            title: "Origami Heart",
            subtitle: "Lovely folded keepsake",
            difficulty: "Expert",
            iconName: "heart.fill",
            emoji: "💖",
            accentColor: OrigameTheme.primary,
            cardTint: Color(hex: 0xFFE4EA),
            washiColor: OrigameTheme.washiPink,
            victoryExclamation: "Lovely!",
            victoryHeadline: "You made an Origami Heart!",
            badgeName: "Heart Weaver Champion",
            tapActionVerb: "Sparkle",
            soundButtonLabel: "Hear Warm Heart Chime",
            steps: builder.steps
        )
    }

    static func buildSailboat() -> OrigamiProject {
        let builder = OrigamiBuilder(startPolygon: [CGPoint(x: 0.5, y: 0), CGPoint(x: 1, y: 0.5), CGPoint(x: 0.5, y: 1), CGPoint(x: 0, y: 0.5)])
        builder.addFold(instruction: "Fold the bottom half up to create the sail.", start: CGPoint(x: 1, y: 0.5), end: CGPoint(x: 0, y: 0.5))
        builder.addFold(instruction: "Fold the bottom edge up to shape the hull.", start: CGPoint(x: 1, y: 0.42), end: CGPoint(x: 0, y: 0.42))
        return OrigamiProject(
            title: "Pro Sailboat",
            subtitle: "Ready for bathtub seas",
            difficulty: "Beginner",
            iconName: "sailboat.fill",
            emoji: "⛵️",
            accentColor: OrigameTheme.indigo,
            cardTint: Color(hex: 0xE0E7FF),
            washiColor: OrigameTheme.washiPeriwinkle,
            victoryExclamation: "Smooth Sailing!",
            victoryHeadline: "You made a Pro Sailboat!",
            badgeName: "Captain Paper Folder",
            tapActionVerb: "Sail",
            soundButtonLabel: "Hear Ocean Breeze & Bell",
            steps: builder.steps
        )
    }
}

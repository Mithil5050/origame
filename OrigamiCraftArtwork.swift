import SwiftUI

enum FoldIllustration {
    case glider
    case goldfish
    case butterfly
    case bookmark
    case star
}

struct FoldIllustrationView: View {
    let illustration: FoldIllustration
    let color: Color

    var body: some View {
        Canvas { context, size in
            let paper = FoldDiagram(context: context, size: size, color: color)
            switch illustration {
            case .glider: drawGlider(paper)
            case .goldfish: drawGoldfish(paper)
            case .butterfly: drawButterfly(paper)
            case .bookmark: drawBookmark(paper)
            case .star: drawStar(paper)
            }
        }
        .accessibilityHidden(true)
    }

    private func drawGlider(_ paper: FoldDiagram) {
        paper.layer([(0.42, 0.12), (0.58, 0.12), (0.75, 0.29), (0.75, 0.94), (0.25, 0.94), (0.25, 0.29)])
        paper.layer([(0.25, 0.29), (0.32, 0.36), (0.32, 0.94), (0.25, 0.94)], shaded: true)
        paper.layer([(0.75, 0.29), (0.68, 0.36), (0.68, 0.94), (0.75, 0.94)], shaded: true)
        paper.layer([(0.42, 0.12), (0.58, 0.12), (0.50, 0.20)], fill: .white)
    }

    private func drawGoldfish(_ paper: FoldDiagram) {
        paper.layer([(0.637, 0.217), (0.73, 0.50), (0.58, 0.62)], fill: paper.color.opacity(0.72))
        paper.layer([(0.19, 0.39), (0.50, 0.08), (0.637, 0.217), (0.73, 0.50), (0.19, 0.50)])
        paper.layer([(0.49, 0.27), (0.67, 0.41), (0.48, 0.44)], shaded: true)
        paper.dot((0.31, 0.39), diameter: 0.058, fill: OrigameTheme.ink)
    }

    private func drawButterfly(_ paper: FoldDiagram) {
        paper.layer([(0.50, 0.40), (0.08, 0.24), (0.14, 0.54), (0.33, 0.61)])
        paper.layer([(0.50, 0.40), (0.92, 0.24), (0.86, 0.54), (0.67, 0.61)], fill: paper.color.opacity(0.78))
        paper.layer([(0.50, 0.40), (0.33, 0.61), (0.31, 0.82), (0.46, 0.72)], fill: paper.color.opacity(0.72))
        paper.layer([(0.50, 0.40), (0.67, 0.61), (0.69, 0.82), (0.54, 0.72)])
        paper.layer([(0.50, 0.35), (0.57, 0.43), (0.50, 0.73), (0.43, 0.43)], shaded: true)
    }

    private func drawBookmark(_ paper: FoldDiagram) {
        paper.layer([(0.50, 0.08), (0.92, 0.50), (0.50, 0.92), (0.08, 0.50)])
        paper.layer([(0.50, 0.08), (0.92, 0.50), (0.08, 0.50)], shaded: true)
        paper.dot((0.40, 0.36), diameter: 0.15, fill: .white)
        paper.dot((0.60, 0.36), diameter: 0.15, fill: .white)
        paper.dot((0.42, 0.37), diameter: 0.065, fill: OrigameTheme.ink)
        paper.dot((0.58, 0.37), diameter: 0.065, fill: OrigameTheme.ink)
        paper.layer([(0.34, 0.50), (0.44, 0.50), (0.39, 0.61)], fill: .white)
        paper.layer([(0.56, 0.50), (0.66, 0.50), (0.61, 0.61)], fill: .white)
    }

    private func drawStar(_ paper: FoldDiagram) {
        let rim = (0..<5).map { i -> FoldDiagram.Point in
            let angle = CGFloat(i) * 2 * .pi / 5 - .pi / 2
            return (0.5 + 0.33 * cos(angle), 0.50 + 0.33 * sin(angle))
        }
        for index in rim.indices {
            let next = rim[(index + 1) % rim.count]
            let point = rim[index]
            let inset: FoldDiagram.Point = (0.5 + ((point.0 + next.0) / 2 - 0.5) * 0.52,
                                             0.5 + ((point.1 + next.1) / 2 - 0.5) * 0.52)
            paper.layer([(0.50, 0.50), point, inset])
            paper.layer([(0.50, 0.50), inset, next], shaded: true)
        }
    }
}

private struct FoldDiagram {
    typealias Point = (CGFloat, CGFloat)

    let context: GraphicsContext
    let size: CGSize
    let color: Color

    func layer(_ points: [Point], fill: Color? = nil, shaded: Bool = false) {
        var polygon = path(points)
        polygon.closeSubpath()
        context.fill(polygon, with: .color(fill ?? color))
        if shaded {
            context.fill(polygon, with: .color(.black.opacity(0.16)))
        }
        context.stroke(polygon, with: .color(OrigameTheme.ink.opacity(0.20)), lineWidth: size.width * 0.008)
    }

    func dot(_ center: Point, diameter: CGFloat, fill: Color) {
        let side = size.width * diameter
        let bounds = CGRect(x: center.0 * size.width - side / 2, y: center.1 * size.height - side / 2, width: side, height: side)
        context.fill(Path(ellipseIn: bounds), with: .color(fill))
    }

    private func path(_ points: [Point]) -> Path {
        Path { path in
            path.addLines(points.map { CGPoint(x: $0.0 * size.width, y: $0.1 * size.height) })
        }
    }
}

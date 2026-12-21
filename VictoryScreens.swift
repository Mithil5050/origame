import SwiftUI

// MARK: - Face Overlays (Shown on Completed Folded Paper before Victory)

struct FrogFaceDrawnOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                Circle().fill(Color.white).frame(width: w*0.045, height: w*0.045).position(x: w*0.44, y: h*0.33)
                Circle().fill(Color.black).frame(width: w*0.02, height: w*0.02).position(x: w*0.44, y: h*0.33)
                Circle().fill(Color.white).frame(width: w*0.045, height: w*0.045).position(x: w*0.56, y: h*0.33)
                Circle().fill(Color.black).frame(width: w*0.02, height: w*0.02).position(x: w*0.56, y: h*0.33)
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.47, y: h*0.37))
                    p.addCurve(to: CGPoint(x: w*0.53, y: h*0.37), control1: CGPoint(x: w*0.49, y: h*0.39), control2: CGPoint(x: w*0.51, y: h*0.39))
                }
                .stroke(Color.black.opacity(0.8), style: StrokeStyle(lineWidth: 3, lineCap: .round))
                
                Circle().fill(Color.green).frame(width: w*0.02, height: w*0.02).position(x: w*0.41, y: h*0.36)
                Circle().fill(Color.green).frame(width: w*0.02, height: w*0.02).position(x: w*0.59, y: h*0.36)
            }
        }
    }
}

struct WhaleEyeDrawnOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                Circle().fill(Color.white).frame(width: w*0.12, height: w*0.12).position(x: w*0.35, y: h*0.43)
                Circle().fill(Color.black).frame(width: w*0.06, height: w*0.06).position(x: w*0.36, y: h*0.43)
                Circle().fill(Color.white).frame(width: w*0.02, height: w*0.02).position(x: w*0.35, y: h*0.41)
            }
        }
    }
}

struct BunnyFaceDrawnOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                Circle().fill(Color.white).frame(width: w*0.06, height: w*0.06).position(x: w*0.42, y: h*0.48)
                Circle().fill(Color.black).frame(width: w*0.03, height: w*0.03).position(x: w*0.42, y: h*0.48)
                Circle().fill(Color.white).frame(width: w*0.06, height: w*0.06).position(x: w*0.58, y: h*0.48)
                Circle().fill(Color.black).frame(width: w*0.03, height: w*0.03).position(x: w*0.58, y: h*0.48)
                
                Circle().fill(Color.pink).frame(width: w*0.025, height: w*0.025).position(x: w*0.5, y: h*0.52)
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.5, y: h*0.52))
                    p.addLine(to: CGPoint(x: w*0.5, y: h*0.54))
                    p.addCurve(to: CGPoint(x: w*0.47, y: h*0.55), control1: CGPoint(x: w*0.5, y: h*0.55), control2: CGPoint(x: w*0.47, y: h*0.55))
                }
                .stroke(Color.black.opacity(0.8), style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.5, y: h*0.54))
                    p.addCurve(to: CGPoint(x: w*0.53, y: h*0.55), control1: CGPoint(x: w*0.5, y: h*0.55), control2: CGPoint(x: w*0.53, y: h*0.55))
                }
                .stroke(Color.black.opacity(0.8), style: StrokeStyle(lineWidth: 2, lineCap: .round, lineJoin: .round))
            }
        }
    }
}

struct DogFaceDrawnOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                Ellipse().fill(Color.black).frame(width: w*0.065, height: w*0.075).position(x: w*0.38, y: h*0.66)
                Ellipse().fill(Color.white).frame(width: w*0.02, height: w*0.02).position(x: w*0.383, y: h*0.648)
                Ellipse().fill(Color.black).frame(width: w*0.065, height: w*0.075).position(x: w*0.62, y: h*0.66)
                Ellipse().fill(Color.white).frame(width: w*0.02, height: w*0.02).position(x: w*0.623, y: h*0.648)
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.44, y: h*0.75))
                    p.addLine(to: CGPoint(x: w*0.56, y: h*0.75))
                    p.addLine(to: CGPoint(x: w*0.5, y: h*0.79))
                    p.closeSubpath()
                }.fill(Color.black)
            }
        }
    }
}

struct CatFaceDrawnOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                Circle().fill(Color.black).frame(width: w*0.08, height: w*0.08).position(x: w*0.35, y: h*0.6)
                Circle().fill(Color.yellow).frame(width: w*0.04, height: w*0.04).position(x: w*0.35, y: h*0.6)
                Circle().fill(Color.black).frame(width: w*0.02, height: w*0.02).position(x: w*0.35, y: h*0.6)
                Circle().fill(Color.black).frame(width: w*0.08, height: w*0.08).position(x: w*0.65, y: h*0.6)
                Circle().fill(Color.yellow).frame(width: w*0.04, height: w*0.04).position(x: w*0.65, y: h*0.6)
                Circle().fill(Color.black).frame(width: w*0.02, height: w*0.02).position(x: w*0.65, y: h*0.6)
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.47, y: h*0.7))
                    p.addLine(to: CGPoint(x: w*0.53, y: h*0.7))
                    p.addLine(to: CGPoint(x: w*0.5, y: h*0.73))
                    p.closeSubpath()
                }.fill(Color.black)
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.45, y: h*0.77))
                    p.addCurve(to: CGPoint(x: w*0.5, y: h*0.73), control1: CGPoint(x: w*0.45, y: h*0.75), control2: CGPoint(x: w*0.5, y: h*0.75))
                    p.addCurve(to: CGPoint(x: w*0.55, y: h*0.77), control1: CGPoint(x: w*0.5, y: h*0.75), control2: CGPoint(x: w*0.55, y: h*0.75))
                }
                .stroke(Color.black, style: StrokeStyle(lineWidth: w*0.008, lineCap: .round, lineJoin: .round))
                
                Path { p in p.move(to: CGPoint(x: w*0.38, y: h*0.72)); p.addLine(to: CGPoint(x: w*0.28, y: h*0.7)) }.stroke(Color.black, style: StrokeStyle(lineWidth: w*0.005, lineCap: .round))
                Path { p in p.move(to: CGPoint(x: w*0.36, y: h*0.75)); p.addLine(to: CGPoint(x: w*0.26, y: h*0.75)) }.stroke(Color.black, style: StrokeStyle(lineWidth: w*0.005, lineCap: .round))
                Path { p in p.move(to: CGPoint(x: w*0.38, y: h*0.78)); p.addLine(to: CGPoint(x: w*0.28, y: h*0.8)) }.stroke(Color.black, style: StrokeStyle(lineWidth: w*0.005, lineCap: .round))
                Path { p in p.move(to: CGPoint(x: w*0.62, y: h*0.72)); p.addLine(to: CGPoint(x: w*0.72, y: h*0.7)) }.stroke(Color.black, style: StrokeStyle(lineWidth: w*0.005, lineCap: .round))
                Path { p in p.move(to: CGPoint(x: w*0.64, y: h*0.75)); p.addLine(to: CGPoint(x: w*0.74, y: h*0.75)) }.stroke(Color.black, style: StrokeStyle(lineWidth: w*0.005, lineCap: .round))
                Path { p in p.move(to: CGPoint(x: w*0.62, y: h*0.78)); p.addLine(to: CGPoint(x: w*0.72, y: h*0.8)) }.stroke(Color.black, style: StrokeStyle(lineWidth: w*0.005, lineCap: .round))
            }
        }
    }
}

struct FoxFaceDrawnOverlay: View {
    var body: some View {
        GeometryReader { geo in
            let w = geo.size.width
            let h = geo.size.height
            
            ZStack {
                Circle()
                    .fill(Color.black)
                    .frame(width: w*0.06, height: w*0.06)
                    .position(x: w*0.5, y: h*0.85)
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.35, y: h*0.7))
                    p.addCurve(to: CGPoint(x: w*0.42, y: h*0.73), control1: CGPoint(x: w*0.35, y: h*0.7), control2: CGPoint(x: w*0.38, y: h*0.73))
                }
                .stroke(Color.black, style: StrokeStyle(lineWidth: w*0.015, lineCap: .round))
                
                Path { p in
                    p.move(to: CGPoint(x: w*0.65, y: h*0.7))
                    p.addCurve(to: CGPoint(x: w*0.58, y: h*0.73), control1: CGPoint(x: w*0.65, y: h*0.7), control2: CGPoint(x: w*0.62, y: h*0.73))
                }
                .stroke(Color.black, style: StrokeStyle(lineWidth: w*0.015, lineCap: .round))
            }
        }
    }
}

// MARK: - Victory Graphics

struct FrogVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.7, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.95, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.7, y: h*0.9)); p.addLine(to: CGPoint(x: w*0.3, y: h*0.9)); p.addLine(to: CGPoint(x: w*0.05, y: h*0.6)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.2, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.4, y: h*0.3)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: 2, y: -2); Path { p in p.move(to: CGPoint(x: w*0.7, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.8, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.6, y: h*0.3)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: -2, y: -2); Circle().fill(Color.white).frame(width: w*0.16, height: w*0.16).position(x: w*0.28, y: h*0.25); Circle().fill(Color.black).frame(width: w*0.06, height: w*0.06).position(x: w*0.28, y: h*0.25); Circle().fill(Color.white).frame(width: w*0.16, height: w*0.16).position(x: w*0.72, y: h*0.25); Circle().fill(Color.black).frame(width: w*0.06, height: w*0.06).position(x: w*0.72, y: h*0.25); Circle().fill(Color.green.opacity(0.8)).frame(width: w*0.1, height: w*0.1).position(x: w*0.25, y: h*0.6); Circle().fill(Color.green.opacity(0.8)).frame(width: w*0.1, height: w*0.1).position(x: w*0.75, y: h*0.6); Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.7)); p.addCurve(to: CGPoint(x: w*0.7, y: h*0.7), control1: CGPoint(x: w*0.4, y: h*0.85), control2: CGPoint(x: w*0.6, y: h*0.85)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 4, lineCap: .round)) } } } }
struct RabbitVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.7, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.6, y: h*0.95)); p.addLine(to: CGPoint(x: w*0.4, y: h*0.95)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.65)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.4, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.2, y: h*0.0)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.45)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: -2, y: 2); Path { p in p.move(to: CGPoint(x: w*0.6, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.8, y: h*0.0)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.45)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: 2, y: 2); Circle().fill(Color.black).frame(width: w*0.08, height: w*0.08).position(x: w*0.35, y: h*0.65); Circle().fill(Color.black).frame(width: w*0.08, height: w*0.08).position(x: w*0.65, y: h*0.65); Circle().fill(Color.red).frame(width: w*0.06, height: w*0.06).position(x: w*0.5, y: h*0.75); Group { Path { p in p.move(to: CGPoint(x: w*0.4, y: h*0.72)); p.addLine(to: CGPoint(x: w*0.2, y: h*0.68)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.4, y: h*0.75)); p.addLine(to: CGPoint(x: w*0.18, y: h*0.75)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.4, y: h*0.78)); p.addLine(to: CGPoint(x: w*0.2, y: h*0.82)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.6, y: h*0.72)); p.addLine(to: CGPoint(x: w*0.8, y: h*0.68)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.6, y: h*0.75)); p.addLine(to: CGPoint(x: w*0.82, y: h*0.75)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.6, y: h*0.78)); p.addLine(to: CGPoint(x: w*0.8, y: h*0.82)) }.stroke(Color.black, lineWidth: 2) } } } } }
struct WhaleVictoryGraphic: View { var color: Color; var body: some View { WhaleFoldGraphic(color: color) } }
struct DogVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.15, y: h*0.25)); p.addLine(to: CGPoint(x: w*0.85, y: h*0.25)); p.addLine(to: CGPoint(x: w*0.65, y: h*0.85)); p.addLine(to: CGPoint(x: w*0.35, y: h*0.85)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.45, y: h*0.25)); p.addLine(to: CGPoint(x: w*0.0, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.9)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: 2, y: 2); Path { p in p.move(to: CGPoint(x: w*0.55, y: h*0.25)); p.addLine(to: CGPoint(x: w*1.0, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.9)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: -2, y: 2); Path { p in p.move(to: CGPoint(x: w*0.35, y: h*0.85)); p.addLine(to: CGPoint(x: w*0.65, y: h*0.85)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.6)) }.fill(Color.white).shadow(color: .black.opacity(0.1), radius: 2, y: -2); ZStack { Circle().fill(Color.black).frame(width: w*0.12, height: w*0.12).position(x: w*0.38, y: h*0.45); Circle().fill(Color.white).frame(width: w*0.03, height: w*0.03).position(x: w*0.39, y: h*0.43); Circle().fill(Color.black).frame(width: w*0.12, height: w*0.12).position(x: w*0.62, y: h*0.45); Circle().fill(Color.white).frame(width: w*0.03, height: w*0.03).position(x: w*0.63, y: h*0.43) }; Path { p in p.move(to: CGPoint(x: w*0.45, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.55, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.53, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.47, y: h*0.65)) }.fill(Color.black); Path { p in p.move(to: CGPoint(x: w*0.5, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.7)); p.addCurve(to: CGPoint(x: w*0.42, y: h*0.68), control1: CGPoint(x: w*0.5, y: h*0.75), control2: CGPoint(x: w*0.42, y: h*0.75)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 3, lineCap: .round)); Path { p in p.move(to: CGPoint(x: w*0.5, y: h*0.7)); p.addCurve(to: CGPoint(x: w*0.58, y: h*0.68), control1: CGPoint(x: w*0.5, y: h*0.75), control2: CGPoint(x: w*0.58, y: h*0.75)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 3, lineCap: .round)) } } } }
struct CatVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.1, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.9)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.1, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.0, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.35, y: h*0.3)) }.fill(color.opacity(0.85)); Path { p in p.move(to: CGPoint(x: w*0.9, y: h*0.3)); p.addLine(to: CGPoint(x: w*1.0, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.65, y: h*0.3)) }.fill(color.opacity(0.85)); Path { p in p.move(to: CGPoint(x: w*0.45, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.55, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.65)) }.fill(Color.pink); ZStack { Circle().stroke(Color.black, lineWidth: 3).frame(width: w*0.15, height: w*0.15).position(x: w*0.35, y: h*0.45); Circle().fill(Color.black).frame(width: w*0.06, height: w*0.06).position(x: w*0.35, y: h*0.45); Circle().stroke(Color.black, lineWidth: 3).frame(width: w*0.15, height: w*0.15).position(x: w*0.65, y: h*0.45); Circle().fill(Color.black).frame(width: w*0.06, height: w*0.06).position(x: w*0.65, y: h*0.45) }; Group { Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.55)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.5)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.08, y: h*0.6)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.7)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.7, y: h*0.55)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.5)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.7, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.92, y: h*0.6)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.7, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.7)) }.stroke(Color.black, lineWidth: 2) } } } } }
struct FoxVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.15, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.85, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.9)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.15, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.45, y: h*0.5)) }.fill(color.opacity(0.85)); Path { p in p.move(to: CGPoint(x: w*0.85, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.55, y: h*0.5)) }.fill(color.opacity(0.85)); Circle().fill(Color.black).frame(width: w*0.12, height: w*0.12).position(x: w*0.5, y: h*0.85); Path { p in p.move(to: CGPoint(x: w*0.35, y: h*0.6)); p.addCurve(to: CGPoint(x: w*0.42, y: h*0.65), control1: CGPoint(x: w*0.35, y: h*0.6), control2: CGPoint(x: w*0.38, y: h*0.65)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 4, lineCap: .round)); Path { p in p.move(to: CGPoint(x: w*0.65, y: h*0.6)); p.addCurve(to: CGPoint(x: w*0.58, y: h*0.65), control1: CGPoint(x: w*0.65, y: h*0.6), control2: CGPoint(x: w*0.62, y: h*0.65)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 4, lineCap: .round)) } } } }
struct HeartVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; Path { p in p.move(to: CGPoint(x: w*0.5, y: h*0.3)); p.addCurve(to: CGPoint(x: w, y: h*0.35), control1: CGPoint(x: w*0.6, y: h*0.0), control2: CGPoint(x: w*1.0, y: h*0.0)); p.addCurve(to: CGPoint(x: w*0.5, y: h*0.9), control1: CGPoint(x: w, y: h*0.6), control2: CGPoint(x: w*0.5, y: h*0.8)); p.addCurve(to: CGPoint(x: 0, y: h*0.35), control1: CGPoint(x: w*0.5, y: h*0.8), control2: CGPoint(x: 0, y: h*0.6)); p.addCurve(to: CGPoint(x: w*0.5, y: h*0.3), control1: CGPoint(x: 0, y: h*0.0), control2: CGPoint(x: w*0.4, y: h*0.0)) }.fill(color) } } }

// MARK: - Certified Origami Victory Card

struct OrigamiVictoryCertificate: View {
    let project: OrigamiProject
    let elapsedTime: String
    let dismissAction: DismissAction
    let foldAgainAction: () -> Void
    
    @Environment(OrigameProgressStore.self) private var progressStore
    @State private var isPlayingAnimalAnim = false
    @State private var animalOffsetX: CGFloat = 0
    @State private var animalOffsetY: CGFloat = 0
    @State private var animalRotation: Double = 0
    @State private var animalScale: CGFloat = 1.0
    @State private var starsRevealed: Int = 0
    @State private var savedToScrapbook = false
    
    private var shortName: String {
        project.title.components(separatedBy: " ").last ?? project.title
    }
    
    var body: some View {
        VStack(spacing: 14) {
            Text("ORIGAPALS\nCERTIFIED")
                .font(OrigameTheme.font(size: 12, weight: .heavy))
                .multilineTextAlignment(.center)
                .foregroundColor(OrigameTheme.inkSecondary.opacity(0.65))
                .tracking(1.0)
            
            VStack(spacing: 14) {
                // Top completion banner
                Text("🎉 TA-DA! STEP \(project.steps.count) OF \(project.steps.count) DONE")
                    .font(OrigameTheme.font(size: 12, weight: .heavy))
                    .foregroundColor(Color(hex: 0x9A6B13))
                    .tracking(0.5)
                
                VStack(spacing: 4) {
                    Text(project.victoryExclamation)
                        .font(OrigameTheme.font(size: 14, weight: .bold))
                        .foregroundColor(OrigameTheme.inkSecondary)
                    
                    Text(project.victoryHeadline)
                        .font(OrigameTheme.font(size: 20, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                        .multilineTextAlignment(.center)
                }
                
                // Interactive Origami Showcase Box
                Button {
                    triggerAnimalPlayAnimation()
                } label: {
                    VStack(spacing: 10) {
                        ZStack {
                            RoundedRectangle(cornerRadius: 18, style: .continuous)
                                .fill(OrigameTheme.creamCanvas.opacity(0.55))
                                .overlay(
                                    RoundedRectangle(cornerRadius: 18, style: .continuous)
                                        .stroke(OrigameTheme.border.opacity(0.75), lineWidth: 1)
                                )
                            
                            OrigamiAnimalArtwork(projectTitle: project.title, accentColor: project.accentColor)
                                .frame(width: 112, height: 112)
                                .scaleEffect(animalScale)
                                .rotationEffect(.degrees(animalRotation))
                                .offset(x: animalOffsetX, y: animalOffsetY)
                                .shadow(color: project.accentColor.opacity(0.28), radius: 10, y: 6)
                        }
                        .frame(width: 210, height: 132)
                        
                        HStack(spacing: 5) {
                            Image(systemName: "sparkles")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(OrigameTheme.tertiary)
                            Text("Tap \(shortName) to \(project.tapActionVerb)!")
                                .font(OrigameTheme.font(size: 13, weight: .heavy))
                                .foregroundColor(OrigameTheme.ink)
                        }
                        .padding(.horizontal, 14)
                        .padding(.vertical, 6)
                        .background(OrigameTheme.surfaceGold.opacity(0.7), in: Capsule())
                    }
                }
                .buttonStyle(BouncyPillButtonStyle())
                
                // 3 Gold Stars Row
                HStack(spacing: 10) {
                    ForEach(0..<3, id: \.self) { index in
                        let isLit = index < starsRevealed
                        RoundedRectangle(cornerRadius: 12, style: .continuous)
                            .fill(OrigameTheme.surface)
                            .frame(width: 44, height: 42)
                            .overlay(
                                Image(systemName: "star.fill")
                                    .font(.system(size: 20, weight: .bold))
                                    .foregroundColor(isLit ? OrigameTheme.tertiary : OrigameTheme.border)
                                    .scaleEffect(isLit ? 1.0 : 0.7)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 12, style: .continuous)
                                    .stroke(OrigameTheme.border, lineWidth: 1)
                            )
                            .shadow(color: Color.black.opacity(0.05), radius: 5, y: 2)
                            .scaleEffect(index == 1 ? 1.08 : 1.0)
                    }
                }
                
                // Badge & Time Row
                HStack(spacing: 12) {
                    HStack(spacing: 5) {
                        Text("🎖️")
                        Text("Badge Unlocked:")
                            .foregroundColor(OrigameTheme.inkSecondary)
                        Text(project.badgeName)
                            .foregroundColor(OrigameTheme.ink)
                            .fontWeight(.heavy)
                    }
                    .font(OrigameTheme.font(size: 12, weight: .bold))
                    .lineLimit(1)
                    
                    HStack(spacing: 4) {
                        Image(systemName: "clock")
                            .font(.system(size: 11, weight: .bold))
                            .foregroundColor(OrigameTheme.inkSecondary)
                        Text("Time:")
                            .foregroundColor(OrigameTheme.inkSecondary)
                        Text(elapsedTime)
                            .foregroundColor(OrigameTheme.ink)
                            .fontWeight(.heavy)
                    }
                    .font(OrigameTheme.font(size: 12, weight: .bold))
                }
                .padding(.horizontal, 10)
                
                // Sound Effect Pill Button
                Button {
                    SoundManager.shared.playCelebrationSound()
                    SoundManager.shared.speak("\(project.victoryExclamation) \(project.victoryHeadline)")
                } label: {
                    HStack(spacing: 6) {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.system(size: 12, weight: .bold))
                            .foregroundColor(OrigameTheme.ink)
                        Text(project.soundButtonLabel)
                            .font(OrigameTheme.font(size: 12, weight: .bold))
                            .foregroundColor(OrigameTheme.ink)
                    }
                    .padding(.horizontal, 16)
                    .padding(.vertical, 8)
                    .background(OrigameTheme.surfaceMuted, in: Capsule())
                    .overlay(Capsule().stroke(OrigameTheme.border, lineWidth: 1))
                }
                .buttonStyle(BouncyPillButtonStyle())
                
                // Primary Action Buttons
                HStack(spacing: 12) {
                    Button {
                        if !savedToScrapbook {
                            progressStore.saveToScrapbook(
                                projectTitle: project.title,
                                badgeName: project.badgeName,
                                timeFormatted: elapsedTime
                            )
                            SoundManager.shared.playPopSound()
                            withAnimation(.spring(response: 0.35, dampingFraction: 0.7)) {
                                savedToScrapbook = true
                            }
                        }
                    } label: {
                        HStack(spacing: 6) {
                            Image(systemName: savedToScrapbook ? "checkmark.circle.fill" : "camera.fill")
                                .font(.system(size: 13, weight: .bold))
                                .foregroundColor(savedToScrapbook ? OrigameTheme.easyGreen : OrigameTheme.ink)
                            Text(savedToScrapbook ? "Saved!" : "Save Scrapbook")
                                .font(OrigameTheme.font(size: 13, weight: .heavy))
                                .foregroundColor(savedToScrapbook ? OrigameTheme.easyGreen : OrigameTheme.ink)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 11)
                        .background(
                            savedToScrapbook ? OrigameTheme.surfaceMint : OrigameTheme.surface,
                            in: RoundedRectangle(cornerRadius: 12, style: .continuous)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(savedToScrapbook ? OrigameTheme.easyGreen.opacity(0.4) : OrigameTheme.border, lineWidth: 1)
                        )
                        .shadow(color: Color.black.opacity(0.05), radius: 5, y: 2)
                    }
                    .buttonStyle(BouncyPillButtonStyle())
                    
                    Button {
                        SoundManager.shared.stopSpeaking()
                        dismissAction()
                    } label: {
                        HStack(spacing: 6) {
                            Text("Back to Gallery")
                                .font(OrigameTheme.font(size: 13, weight: .heavy))
                                .foregroundColor(OrigameTheme.ink)
                            Image(systemName: "house.fill")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(OrigameTheme.primary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding(.vertical, 11)
                        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                        .overlay(
                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                .stroke(OrigameTheme.border, lineWidth: 1)
                        )
                        .shadow(color: Color.black.opacity(0.05), radius: 5, y: 2)
                    }
                    .buttonStyle(BouncyPillButtonStyle())
                }
                
                // Fold again subtle link
                Button {
                    foldAgainAction()
                } label: {
                    HStack(spacing: 5) {
                        Image(systemName: "arrow.counterclockwise")
                            .font(.system(size: 11, weight: .bold))
                        Text("Fold this animal again")
                            .font(OrigameTheme.font(size: 12, weight: .bold))
                    }
                    .foregroundColor(OrigameTheme.inkSecondary)
                    .padding(.top, 2)
                }
                .buttonStyle(.plain)
            }
            .padding(.horizontal, 26)
            .padding(.vertical, 22)
            .frame(maxWidth: 440)
            .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 28, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 28, style: .continuous)
                    .stroke(OrigameTheme.border, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.08), radius: 24, y: 12)
        }
        .padding(.horizontal, 18)
        .onAppear {
            SoundManager.shared.playCelebrationSound()
            progressStore.recordCompletion(for: project.title, stars: 3)
            animateStarsSequentially()
        }
    }
    
    private func animateStarsSequentially() {
        starsRevealed = 0
        Task { @MainActor in
            for i in 1...3 {
                try? await Task.sleep(for: .milliseconds(160))
                withAnimation(.spring(response: 0.35, dampingFraction: 0.6)) {
                    starsRevealed = i
                }
            }
        }
    }
    
    private func triggerAnimalPlayAnimation() {
        guard !isPlayingAnimalAnim else { return }
        isPlayingAnimalAnim = true
        SoundManager.shared.playPopSound()
        UISelectionFeedbackGenerator().selectionChanged()

        let glides = project.title == "Paper Glider"
        let swims = project.title == "Little Goldfish"

        withAnimation(.spring(response: 0.22, dampingFraction: 0.45)) {
            animalOffsetX = glides || swims ? 34 : 0
            animalOffsetY = swims ? -3 : -16
            animalRotation = glides ? 25 : -8
            animalScale = glides || swims ? 0.96 : 1.12
        }
        Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(180))
            withAnimation(.spring(response: 0.25, dampingFraction: 0.5)) {
                animalOffsetX = glides || swims ? -34 : 0
                animalOffsetY = glides ? -8 : 2
                animalRotation = glides ? -25 : 8
                animalScale = 1.04
            }
            try? await Task.sleep(for: .milliseconds(180))
            withAnimation(.spring(response: 0.3, dampingFraction: 0.6)) {
                animalOffsetX = 0
                animalOffsetY = 0
                animalRotation = 0
                animalScale = 1.0
            }
            isPlayingAnimalAnim = false
        }
    }
}

// MARK: - Legacy Wrapper Views (Preserved for compatibility)

struct FrogVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }
struct RabbitVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }
struct WhaleVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }
struct DogVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }
struct CatVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }
struct FoxVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }
struct HeartVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }
struct SailboatVictory: View { let project: OrigamiProject; var elapsedTime: String = "1m 20s"; var dismissAction: DismissAction; var foldAgainAction: () -> Void = {}; var body: some View { OrigamiVictoryCertificate(project: project, elapsedTime: elapsedTime, dismissAction: dismissAction, foldAgainAction: foldAgainAction) } }

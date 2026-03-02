import SwiftUI

// MARK: - Face Overlays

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
struct WhaleVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.1, y: h*0.4)); p.addLine(to: CGPoint(x: w*0.8, y: h*0.4)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.95, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.85, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.8)); p.addLine(to: CGPoint(x: w*0.15, y: h*0.8)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.4)) }.fill(color); Circle().fill(Color.white).frame(width: w*0.22, height: w*0.22).position(x: w*0.28, y: h*0.55); Circle().fill(Color.black).frame(width: w*0.14, height: w*0.14).position(x: w*0.26, y: h*0.55); Circle().fill(Color.white).frame(width: w*0.04, height: w*0.04).position(x: w*0.24, y: h*0.53) } } } }
struct DogVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.15, y: h*0.25)); p.addLine(to: CGPoint(x: w*0.85, y: h*0.25)); p.addLine(to: CGPoint(x: w*0.65, y: h*0.85)); p.addLine(to: CGPoint(x: w*0.35, y: h*0.85)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.45, y: h*0.25)); p.addLine(to: CGPoint(x: w*0.0, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.9)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: 2, y: 2); Path { p in p.move(to: CGPoint(x: w*0.55, y: h*0.25)); p.addLine(to: CGPoint(x: w*1.0, y: h*0.45)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.9)) }.fill(color).shadow(color: .black.opacity(0.15), radius: 2, x: -2, y: 2); Path { p in p.move(to: CGPoint(x: w*0.35, y: h*0.85)); p.addLine(to: CGPoint(x: w*0.65, y: h*0.85)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.6)) }.fill(Color.white).shadow(color: .black.opacity(0.1), radius: 2, y: -2); ZStack { Circle().fill(Color.black).frame(width: w*0.12, height: w*0.12).position(x: w*0.38, y: h*0.45); Circle().fill(Color.white).frame(width: w*0.03, height: w*0.03).position(x: w*0.39, y: h*0.43); Circle().fill(Color.black).frame(width: w*0.12, height: w*0.12).position(x: w*0.62, y: h*0.45); Circle().fill(Color.white).frame(width: w*0.03, height: w*0.03).position(x: w*0.63, y: h*0.43) }; Path { p in p.move(to: CGPoint(x: w*0.45, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.55, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.53, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.47, y: h*0.65)) }.fill(Color.black); Path { p in p.move(to: CGPoint(x: w*0.5, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.7)); p.addCurve(to: CGPoint(x: w*0.42, y: h*0.68), control1: CGPoint(x: w*0.5, y: h*0.75), control2: CGPoint(x: w*0.42, y: h*0.75)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 3, lineCap: .round)); Path { p in p.move(to: CGPoint(x: w*0.5, y: h*0.7)); p.addCurve(to: CGPoint(x: w*0.58, y: h*0.68), control1: CGPoint(x: w*0.5, y: h*0.75), control2: CGPoint(x: w*0.58, y: h*0.75)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 3, lineCap: .round)) } } } }
struct CatVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.1, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.9)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.1, y: h*0.3)); p.addLine(to: CGPoint(x: w*0.0, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.35, y: h*0.3)) }.fill(color.opacity(0.85)); Path { p in p.move(to: CGPoint(x: w*0.9, y: h*0.3)); p.addLine(to: CGPoint(x: w*1.0, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.65, y: h*0.3)) }.fill(color.opacity(0.85)); Path { p in p.move(to: CGPoint(x: w*0.45, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.55, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.65)) }.fill(Color.pink); ZStack { Circle().stroke(Color.black, lineWidth: 3).frame(width: w*0.15, height: w*0.15).position(x: w*0.35, y: h*0.45); Circle().fill(Color.black).frame(width: w*0.06, height: w*0.06).position(x: w*0.35, y: h*0.45); Circle().stroke(Color.black, lineWidth: 3).frame(width: w*0.15, height: w*0.15).position(x: w*0.65, y: h*0.45); Circle().fill(Color.black).frame(width: w*0.06, height: w*0.06).position(x: w*0.65, y: h*0.45) }; Group { Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.55)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.5)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.08, y: h*0.6)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.3, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.7)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.7, y: h*0.55)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.5)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.7, y: h*0.6)); p.addLine(to: CGPoint(x: w*0.92, y: h*0.6)) }.stroke(Color.black, lineWidth: 2); Path { p in p.move(to: CGPoint(x: w*0.7, y: h*0.65)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.7)) }.stroke(Color.black, lineWidth: 2) } } } } }
struct FoxVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; ZStack { Path { p in p.move(to: CGPoint(x: w*0.15, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.85, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.5, y: h*0.9)) }.fill(color); Path { p in p.move(to: CGPoint(x: w*0.15, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.1, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.45, y: h*0.5)) }.fill(color.opacity(0.85)); Path { p in p.move(to: CGPoint(x: w*0.85, y: h*0.5)); p.addLine(to: CGPoint(x: w*0.9, y: h*0.1)); p.addLine(to: CGPoint(x: w*0.55, y: h*0.5)) }.fill(color.opacity(0.85)); Circle().fill(Color.black).frame(width: w*0.12, height: w*0.12).position(x: w*0.5, y: h*0.85); Path { p in p.move(to: CGPoint(x: w*0.35, y: h*0.6)); p.addCurve(to: CGPoint(x: w*0.42, y: h*0.65), control1: CGPoint(x: w*0.35, y: h*0.6), control2: CGPoint(x: w*0.38, y: h*0.65)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 4, lineCap: .round)); Path { p in p.move(to: CGPoint(x: w*0.65, y: h*0.6)); p.addCurve(to: CGPoint(x: w*0.58, y: h*0.65), control1: CGPoint(x: w*0.65, y: h*0.6), control2: CGPoint(x: w*0.62, y: h*0.65)) }.stroke(Color.black, style: StrokeStyle(lineWidth: 4, lineCap: .round)) } } } }
struct HeartVictoryGraphic: View { var color: Color; var body: some View { GeometryReader { geo in let w = geo.size.width; let h = geo.size.height; Path { p in p.move(to: CGPoint(x: w*0.5, y: h*0.3)); p.addCurve(to: CGPoint(x: w, y: h*0.35), control1: CGPoint(x: w*0.6, y: h*0.0), control2: CGPoint(x: w*1.0, y: h*0.0)); p.addCurve(to: CGPoint(x: w*0.5, y: h*0.9), control1: CGPoint(x: w, y: h*0.6), control2: CGPoint(x: w*0.5, y: h*0.8)); p.addCurve(to: CGPoint(x: 0, y: h*0.35), control1: CGPoint(x: w*0.5, y: h*0.8), control2: CGPoint(x: 0, y: h*0.6)); p.addCurve(to: CGPoint(x: w*0.5, y: h*0.3), control1: CGPoint(x: 0, y: h*0.0), control2: CGPoint(x: w*0.4, y: h*0.0)) }.fill(color) } } }

// MARK: - Victory Screens

struct FrogVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { FrogVictoryGraphic(color: project.accentColor).frame(width: 180, height: 180).shadow(color: project.accentColor.opacity(0.4), radius: 25, y: 20).padding(.vertical, 20); VStack(spacing: 12) { Text("Ribbit!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You made a Frog!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }
struct RabbitVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { RabbitVictoryGraphic(color: project.accentColor).frame(width: 180, height: 180).shadow(color: project.accentColor.opacity(0.4), radius: 25, y: 20).padding(.vertical, 20); VStack(spacing: 12) { Text("Hop Hop!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You made a Bunny!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }
struct WhaleVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { WhaleVictoryGraphic(color: project.accentColor).frame(width: 180, height: 180).shadow(color: project.accentColor.opacity(0.4), radius: 25, y: 20).padding(.vertical, 20); VStack(spacing: 12) { Text("Splash!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You made a Whale!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }
struct DogVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { DogVictoryGraphic(color: project.accentColor).frame(width: 180, height: 180).shadow(color: project.accentColor.opacity(0.4), radius: 25, y: 20).padding(.vertical, 20); VStack(spacing: 12) { Text("Woof! Woof!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You made a Puppy!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }
struct CatVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { CatVictoryGraphic(color: project.accentColor).frame(width: 180, height: 180).shadow(color: project.accentColor.opacity(0.4), radius: 25, y: 20).padding(.vertical, 20); VStack(spacing: 12) { Text("Meow!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You made a Kitty!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }
struct FoxVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { FoxVictoryGraphic(color: project.accentColor).frame(width: 180, height: 180).shadow(color: project.accentColor.opacity(0.4), radius: 25, y: 20).padding(.vertical, 20); VStack(spacing: 12) { Text("Yip Yip!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You made a Fox!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }
struct HeartVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { HeartVictoryGraphic(color: project.accentColor).frame(width: 180, height: 180).shadow(color: project.accentColor.opacity(0.4), radius: 25, y: 20).padding(.vertical, 20); VStack(spacing: 12) { Text("Lovely!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You made a Heart!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }
struct SailboatVictory: View { let project: OrigamiProject; var dismissAction: DismissAction; var body: some View { VStack(spacing: 40) { ZStack(alignment: .bottom) { Triangle().fill(Color.white).frame(width: 120, height: 160).offset(x: -20, y: -40); BoatHullShape().fill(project.accentColor).frame(width: 260, height: 80) }.shadow(color: project.accentColor.opacity(0.4), radius: 20, y: 15); VStack(spacing: 12) { Text("Smooth Sailing!").font(.system(size: 38, weight: .heavy, design: .rounded)).foregroundColor(.primary); Text("You did it!").font(.system(.title3, design: .rounded).weight(.bold)).foregroundColor(project.accentColor) }; Button(action: { dismissAction() }) { Text("Back to Gallery").font(.system(.headline, design: .rounded)).fontWeight(.heavy).foregroundColor(.white).padding(.vertical, 16).padding(.horizontal, 32).background(project.accentColor, in: Capsule()).shadow(color: project.accentColor.opacity(0.4), radius: 10, y: 5) } }.padding(60).background(.thickMaterial, in: RoundedRectangle(cornerRadius: 40, style: .continuous)).shadow(color: .black.opacity(0.1), radius: 30, y: 15).overlay(RoundedRectangle(cornerRadius: 40, style: .continuous).stroke(project.accentColor.opacity(0.3), lineWidth: 5)) } }

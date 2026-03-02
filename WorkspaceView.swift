import SwiftUI

struct WorkspaceView: View {
    let project: OrigamiProject
    @Environment(OrigamiEngine.self) private var engine
    @Environment(\.dismiss) private var dismiss
    
    @State private var foldAngle: Double = 0.0
    @State private var isFolded: Bool = false
    @State private var canvasScale: CGFloat = 1.0
    @State private var isFlipped: Bool = false
    @State private var globalFlipAngle: Double = 0.0
    @State private var showResetAlert: Bool = false
    
    let paperDisplaySize: CGFloat = 340
    let paperUndersideColor = Color.white
    
    // MARK: - Color Logic
    
    func frontColor(for step: OrigamiStep?) -> Color {
        let baseColor = step?.colorOverride ?? project.accentColor
        return isFlipped ? paperUndersideColor : baseColor
    }
    
    func backColor(for step: OrigamiStep?) -> Color {
        let baseColor = step?.colorOverride ?? project.accentColor
        return isFlipped ? baseColor : paperUndersideColor
    }
    
    private var part1FinalStep: OrigamiStep? {
        if let idx = project.steps.firstIndex(where: { $0.isNextPartStep }), engine.currentStepIndex >= idx || engine.isWaitingForDone {
            return project.steps[idx - 1]
        }
        return nil
    }
    
    // MARK: - Body
    
    var body: some View {
        ZStack {
            CuttingMatBackground()
            CoordinateGridView()
            
            ZStack {
                if engine.isProjectComplete {
                    victoryScreen
                        .transition(.scale.combined(with: .opacity))
                        .zIndex(1)
                    
                } else if let step = engine.activeStep {
                    paperCanvas(step: step)
                }
            }
            .scaleEffect(canvasScale)
            .gesture(MagnificationGesture().onChanged { canvasScale = $0 })
            
            controlsOverlay
        }
        .navigationBarHidden(true)
        .onAppear {
            isFlipped = false
            globalFlipAngle = 0.0
            engine.startProject(project)
        }
    }
    
    // MARK: - Victory Screen
    
    @ViewBuilder
    private var victoryScreen: some View {
        if project.title == "Jumpy Frog" { FrogVictory(project: project, dismissAction: dismiss) }
        else if project.title == "Cute Bunny" { RabbitVictory(project: project, dismissAction: dismiss) }
        else if project.title == "Blue Whale" { WhaleVictory(project: project, dismissAction: dismiss) }
        else if project.title == "Puppy Dog" { DogVictory(project: project, dismissAction: dismiss) }
        else if project.title == "Cute Cat" { CatVictory(project: project, dismissAction: dismiss) }
        else if project.title == "Origami Fox" { FoxVictory(project: project, dismissAction: dismiss) }
        else if project.title == "Origami Heart" { HeartVictory(project: project, dismissAction: dismiss) }
        else { SailboatVictory(project: project, dismissAction: dismiss) }
    }
    
    // MARK: - Paper Canvas
    
    @ViewBuilder
    private func paperCanvas(step: OrigamiStep) -> some View {
        ZStack {
            ZStack {
                ForEach(0..<step.staticBase.count, id: \.self) { i in
                    PaperShape(points: step.staticBase[i]).fill(frontColor(for: step))
                }
                ForEach(0..<step.whiteBase.count, id: \.self) { i in
                    PaperShape(points: step.whiteBase[i]).fill(backColor(for: step))
                }
            }
            .shadow(color: .black.opacity(0.2), radius: 10, y: 15)
            
            if !step.isFlipStep {
                VectorCreaseLine(points: step.creasePoints)
                    .stroke(Color.white.opacity(0.8), style: StrokeStyle(lineWidth: 4, lineCap: .round, dash: [10, 10]))
                    .opacity(isFolded ? 0 : 1)
            }
            
            ZStack {
                ForEach(0..<step.staticMoving.count, id: \.self) { i in
                    PaperShape(points: step.staticMoving[i])
                        .fill(abs(foldAngle) > 90 ? backColor(for: step) : frontColor(for: step))
                }
                ForEach(0..<step.whiteMoving.count, id: \.self) { i in
                    PaperShape(points: step.whiteMoving[i])
                        .fill(abs(foldAngle) > 90 ? frontColor(for: step) : backColor(for: step))
                }
            }
            .shadow(color: .black.opacity(shadowOpacity(for: foldAngle)), radius: shadowRadius(for: foldAngle), y: shadowRadius(for: foldAngle) / 2)
            .rotation3DEffect(
                .degrees(foldAngle),
                axis: (x: step.rotationAxis.x, y: step.rotationAxis.y, z: step.rotationAxis.z),
                anchor: step.anchor,
                perspective: 0.15
            )
            
            faceOverlay
            
            if let p1 = part1FinalStep {
                ZStack {
                    ForEach(0..<p1.staticBase.count, id: \.self) { i in
                        PaperShape(points: p1.staticBase[i]).fill(project.accentColor)
                    }
                    ForEach(0..<p1.whiteBase.count, id: \.self) { i in
                        PaperShape(points: p1.whiteBase[i]).fill(paperUndersideColor)
                    }
                }
                .scaleEffect(0.65)
                .offset(y: -paperDisplaySize * 0.38)
                .zIndex(10)
            }
        }
        .frame(width: paperDisplaySize, height: paperDisplaySize)
        .rotation3DEffect(.degrees(globalFlipAngle), axis: (x: 0, y: 1, z: 0))
        .contentShape(Rectangle())
        .id(step.id)
        .transition(.asymmetric(insertion: .opacity, removal: .opacity.combined(with: .scale(scale: 0.98))))
        .gesture(
            DragGesture()
                .onChanged { value in
                    if !isFolded && !step.isFlipStep {
                        let dragDistance = hypot(value.translation.width, value.translation.height)
                        let progress = min(1.0, dragDistance / 150.0)
                        withAnimation(.interactiveSpring()) {
                            foldAngle = progress * step.targetAngle
                        }
                    }
                }
                .onEnded { _ in
                    if !isFolded && !step.isFlipStep { processFoldCompletion(step: step) }
                }
        )
    }
    
    // MARK: - Face Overlays
    
    @ViewBuilder
    private var faceOverlay: some View {
        if project.title == "Jumpy Frog" && engine.isWaitingForDone && isFlipped {
            FrogFaceDrawnOverlay()
                .frame(width: paperDisplaySize, height: paperDisplaySize)
        } else if project.title == "Blue Whale" && engine.isWaitingForDone && !isFlipped {
            WhaleEyeDrawnOverlay()
                .frame(width: paperDisplaySize, height: paperDisplaySize)
        } else if project.title == "Cute Bunny" && engine.isWaitingForDone && isFlipped {
            BunnyFaceDrawnOverlay()
                .frame(width: paperDisplaySize, height: paperDisplaySize)
        } else if project.title == "Puppy Dog" && engine.isWaitingForDone && !isFlipped {
            DogFaceDrawnOverlay()
                .frame(width: paperDisplaySize, height: paperDisplaySize)
        } else if project.title == "Cute Cat" && engine.isWaitingForDone && isFlipped {
            CatFaceDrawnOverlay()
                .frame(width: paperDisplaySize, height: paperDisplaySize)
        } else if project.title == "Origami Fox" && engine.isWaitingForDone && isFlipped {
            FoxFaceDrawnOverlay()
                .frame(width: paperDisplaySize, height: paperDisplaySize)
        }
    }
    
    // MARK: - Controls Overlay
    
    private var controlsOverlay: some View {
        VStack {
            HStack {
                Button(action: { dismiss() }) {
                    Label("Back", systemImage: "chevron.left")
                        .font(.headline.bold())
                        .padding(.vertical, 14)
                        .padding(.horizontal, 24)
                        .background(.thickMaterial, in: Capsule())
                        .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
                }
                Spacer()
                VStack(spacing: 4) {
                    Text(engine.progressText).font(.caption.bold()).foregroundColor(.secondary)
                    Text(project.title).font(.system(.subheadline, design: .rounded).weight(.heavy)).foregroundColor(.primary)
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 30)
                .background(.thickMaterial, in: Capsule())
                .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
                Spacer()
                Button(action: { showResetAlert = true }) {
                    Label("Reset", systemImage: "arrow.counterclockwise")
                        .font(.headline.bold())
                        .padding(.vertical, 14)
                        .padding(.horizontal, 24)
                        .background(.thickMaterial, in: Capsule())
                        .shadow(color: .black.opacity(0.15), radius: 8, y: 4)
                }
                .alert("Are you sure you want to start over?", isPresented: $showResetAlert) {
                    Button("Start Over", role: .destructive) {
                        withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                            engine.startProject(project)
                            canvasScale = 1.0
                            isFlipped = false
                            globalFlipAngle = 0
                            foldAngle = 0
                            isFolded = false
                        }
                    }
                    Button("Cancel", role: .cancel) { }
                }
            }
            .foregroundColor(.primary)
            .padding(.horizontal, 30)
            .padding(.top, 50)
            
            Spacer()
            
            bottomControls
        }
    }
    
    // MARK: - Bottom Controls
    
    @ViewBuilder
    private var bottomControls: some View {
        if engine.isWaitingForDone {
            Button(action: {
                withAnimation(.spring(response: 0.4, dampingFraction: 0.7)) {
                    engine.finishProject()
                }
            }) {
                Text("Done!")
                    .font(.system(.title2, design: .rounded).weight(.heavy))
                    .foregroundColor(.white)
                    .padding(.vertical, 18)
                    .padding(.horizontal, 60)
                    .background(Color.green, in: Capsule())
                    .shadow(color: .green.opacity(0.4), radius: 15, y: 8)
            }
            .padding(.bottom, 60)
            
        } else if let step = engine.activeStep {
            if step.isNextPartStep {
                VStack(spacing: 20) {
                    instructionBubble(step.instruction)
                    
                    Button(action: {
                        SoundManager.shared.playFoldSound()
                        withAnimation(.easeInOut(duration: 0.6)) {
                            isFlipped = false
                            globalFlipAngle = 0.0
                            engine.completeCurrentStep()
                        }
                    }) {
                        Label("Start Next Part", systemImage: "sparkles")
                            .font(.system(.title3, design: .rounded).weight(.bold))
                            .foregroundColor(.white)
                            .padding(.vertical, 16)
                            .padding(.horizontal, 30)
                            .background(step.colorOverride ?? project.accentColor, in: Capsule())
                            .shadow(color: (step.colorOverride ?? project.accentColor).opacity(0.4), radius: 10, y: 5)
                    }
                }
                .padding(.bottom, 60)
                
            } else if step.isFlipStep {
                VStack(spacing: 20) {
                    instructionBubble(step.instruction)
                    
                    Button(action: {
                        SoundManager.shared.playFoldSound()
                        withAnimation(.easeInOut(duration: 0.6)) {
                            globalFlipAngle += 180.0
                            isFlipped.toggle()
                        }
                        DispatchQueue.main.asyncAfter(deadline: .now() + 0.6) {
                            engine.completeCurrentStep()
                        }
                    }) {
                        Label("Flip Paper", systemImage: "arrow.triangle.2.circlepath")
                            .font(.system(.title3, design: .rounded).weight(.bold))
                            .foregroundColor(.white)
                            .padding(.vertical, 16)
                            .padding(.horizontal, 30)
                            .background(Color.blue, in: Capsule())
                            .shadow(color: .blue.opacity(0.4), radius: 10, y: 5)
                    }
                }
                .padding(.bottom, 60)
                
            } else {
                VStack(spacing: 12) {
                    instructionBubble(step.instruction)
                    Text("Swipe anywhere to fold")
                        .font(.caption.bold())
                        .foregroundColor(Color.white.opacity(0.8))
                }
                .padding(.bottom, 60)
            }
        }
    }
    
    private func instructionBubble(_ text: String) -> some View {
        Text(text)
            .font(.system(.title3, design: .rounded).weight(.heavy))
            .foregroundColor(.primary)
            .multilineTextAlignment(.center)
            .padding(.vertical, 20)
            .padding(.horizontal, 40)
            .background(.thickMaterial, in: Capsule())
            .shadow(color: .black.opacity(0.15), radius: 15, y: 8)
    }
    
    // MARK: - Physics
    
    private func processFoldCompletion(step: OrigamiStep) {
        let completionPercentage = abs(foldAngle) / abs(step.targetAngle)
        if completionPercentage > 0.5 {
            isFolded = true
            SoundManager.shared.playFoldSound()
            withAnimation(.spring(response: 0.35, dampingFraction: 0.65)) { foldAngle = step.targetAngle }
            DispatchQueue.main.asyncAfter(deadline: .now() + 0.4) {
                withAnimation(.easeInOut(duration: 0.35)) {
                    engine.completeCurrentStep()
                    if !engine.isWaitingForDone {
                        foldAngle = 0
                        isFolded = false
                    }
                }
            }
        } else {
            withAnimation(.interactiveSpring(response: 0.4, dampingFraction: 0.6)) { foldAngle = 0 }
        }
    }
    
    private func shadowOpacity(for angle: Double) -> Double {
        let normalized = abs(angle)
        if normalized < 5 || normalized > 175 { return 0.0 }
        return 0.3 * (1.0 - abs(normalized - 90) / 90.0)
    }
    
    private func shadowRadius(for angle: Double) -> CGFloat {
        let normalized = abs(angle)
        if normalized < 5 || normalized > 175 { return 0 }
        return 20 * CGFloat(1.0 - abs(normalized - 90) / 90.0)
    }
}

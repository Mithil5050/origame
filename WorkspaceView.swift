import SwiftUI

struct WorkspaceView: View {
    let project: OrigamiProject
    @Environment(OrigamiEngine.self) private var engine
    @Environment(OrigameProgressStore.self) private var progressStore
    @Environment(\.dismiss) private var dismiss
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    @State private var foldAngle: Double = 0.0
    @State private var isFolded: Bool = false
    @State private var canvasScale: CGFloat = 1.0
    @State private var isFlipped: Bool = false
    @State private var globalFlipAngle: Double = 0.0
    @State private var showResetAlert: Bool = false
    @State private var showDonePeek: Bool = false
    @State private var pulseHandle: Bool = false
    @State private var foldTask: Task<Void, Never>?
    
    // MARK: - Responsive Paper Display Size
    
    private func effectivePaperSize(for containerSize: CGSize) -> CGFloat {
        let preferred = progressStore.paperSize.baseDisplaySize
        let maxAllowed = min(containerSize.width - 48, containerSize.height - 290)
        return max(min(preferred, maxAllowed), 210)
    }
    
    private var part1FinalStep: OrigamiStep? {
        if let idx = project.steps.firstIndex(where: { $0.isNextPartStep }),
           engine.currentStepIndex >= idx || engine.isWaitingForDone {
            return project.steps[idx - 1]
        }
        return nil
    }
    
    // MARK: - Body
    
    var body: some View {
        GeometryReader { geo in
            let paperSize = effectivePaperSize(for: geo.size)
            
            ZStack {
                CraftWorkspaceBackground(
                    difficultyLabel: project.difficultyTierLabel,
                    showCornerProps: horizontalSizeClass == .regular && !engine.isProjectComplete
                )
                
                VStack(spacing: 0) {
                    topBar
                        .padding(.horizontal, horizontalSizeClass == .regular ? 24 : 12)
                        .padding(.top, 12)
                    
                    Spacer(minLength: 8)
                    
                    if engine.isProjectComplete {
                        OrigamiVictoryCertificate(
                            project: project,
                            elapsedTime: engine.elapsedTimeFormatted,
                            dismissAction: dismiss,
                            foldAgainAction: resetWorkspace
                        )
                        .transition(.scale(scale: 0.94).combined(with: .opacity))
                    } else if let step = engine.activeStep {
                        ZStack {
                            paperCanvas(step: step, paperSize: paperSize)
                                .scaleEffect(canvasScale)
                                .gesture(
                                    MagnificationGesture()
                                        .onChanged { value in
                                            canvasScale = min(max(value, 0.75), 1.45)
                                        }
                                )
                        }
                    }
                    
                    Spacer(minLength: 8)
                    
                    if !engine.isProjectComplete {
                        bottomInstructionDock
                            .padding(.horizontal, horizontalSizeClass == .regular ? 28 : 12)
                            .padding(.bottom, 38)
                    } else {
                        bottomInstructionDock
                            .padding(.horizontal, horizontalSizeClass == .regular ? 28 : 12)
                            .padding(.bottom, 38)
                            .opacity(0.65)
                            .allowsHitTesting(false)
                    }
                }
                
                if showDonePeek && !engine.isProjectComplete {
                    donePeekOverlay
                        .transition(.scale(scale: 0.92).combined(with: .opacity))
                        .zIndex(20)
                }
            }
        }
        .navigationBarHidden(true)
        .onAppear {
            resetWorkspace()
            withAnimation(.easeInOut(duration: 1.0).repeatForever(autoreverses: true)) {
                pulseHandle = true
            }
        }
        .onDisappear {
            foldTask?.cancel()
            SoundManager.shared.stopSpeaking()
        }
    }
    
    // MARK: - Top Navigation & Action Bar
    
    private var topBar: some View {
        ViewThatFits(in: .horizontal) {
            HStack(spacing: 12) {
                leftTopGroup
                Spacer(minLength: 8)
                stepProgressPill
                Spacer(minLength: 8)
                rightActionGroup
            }
            
            VStack(spacing: 10) {
                HStack(spacing: 8) {
                    leftTopGroup
                    Spacer()
                    stepProgressPill
                }
                HStack(spacing: 8) {
                    Spacer()
                    rightActionGroup
                    Spacer()
                }
            }
        }
    }
    
    private var leftTopGroup: some View {
        HStack(spacing: 10) {
            Button {
                SoundManager.shared.stopSpeaking()
                dismiss()
            } label: {
                HStack(spacing: 8) {
                    Circle()
                        .fill(OrigameTheme.surfaceBlush)
                        .frame(width: 26, height: 26)
                        .overlay(
                            Image(systemName: "arrow.left")
                                .font(.system(size: 12, weight: .heavy))
                                .foregroundColor(OrigameTheme.primary)
                        )
                    Text("Gallery")
                        .font(OrigameTheme.font(size: 14, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                }
                .padding(.leading, 8)
                .padding(.trailing, 14)
                .padding(.vertical, 8)
                .background(OrigameTheme.surface, in: Capsule())
                .overlay(Capsule().stroke(OrigameTheme.border, lineWidth: 1))
                .shadow(color: Color.black.opacity(0.05), radius: 8, y: 3)
            }
            .buttonStyle(BouncyPillButtonStyle())
            
            HStack(spacing: 6) {
                Text(project.emoji)
                    .font(.system(size: 15))
                Text("\(project.title) Origami")
                    .font(OrigameTheme.font(size: 13, weight: .heavy))
                    .foregroundColor(OrigameTheme.ink)
                    .lineLimit(1)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 9)
            .background(OrigameTheme.surfaceGold.opacity(0.65), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .stroke(OrigameTheme.tertiary.opacity(0.25), lineWidth: 1)
            )
            .rotationEffect(.degrees(-1.8))
            .shadow(color: Color.black.opacity(0.04), radius: 6, y: 2)
        }
    }
    
    private var stepProgressPill: some View {
        let totalSteps = max(project.steps.count, 1)
        let activeIndex = engine.isProjectComplete || engine.isWaitingForDone
            ? totalSteps - 1
            : engine.currentStepIndex
        
        return HStack(spacing: 14) {
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: 5) {
                    Circle()
                        .fill(OrigameTheme.easyGreen)
                        .frame(width: 6, height: 6)
                    Text("STEP PROGRESS")
                        .font(OrigameTheme.font(size: 9, weight: .heavy))
                        .foregroundColor(OrigameTheme.inkSecondary)
                }
                
                HStack(spacing: 3) {
                    Text("Step \(activeIndex + 1)")
                        .font(OrigameTheme.font(size: 15, weight: .heavy))
                        .foregroundColor(OrigameTheme.secondary)
                    Text("/ \(totalSteps)")
                        .font(OrigameTheme.font(size: 14, weight: .bold))
                        .foregroundColor(OrigameTheme.inkSecondary)
                }
            }
            
            HStack(spacing: 6) {
                ForEach(0..<totalSteps, id: \.self) { index in
                    if index == activeIndex {
                        Circle()
                            .fill(OrigameTheme.secondary)
                            .frame(width: 22, height: 22)
                            .overlay(
                                Text("\(index + 1)")
                                    .font(OrigameTheme.font(size: 11, weight: .heavy))
                                    .foregroundColor(.white)
                            )
                            .shadow(color: OrigameTheme.secondary.opacity(0.35), radius: 4, y: 2)
                    } else if index < activeIndex || engine.isProjectComplete || engine.isWaitingForDone {
                        Circle()
                            .fill(OrigameTheme.easyGreen)
                            .frame(width: 10, height: 10)
                    } else {
                        Circle()
                            .fill(OrigameTheme.tertiary.opacity(0.38))
                            .frame(width: 10, height: 10)
                    }
                }
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 8)
        .background(OrigameTheme.surface, in: Capsule())
        .overlay(Capsule().stroke(OrigameTheme.border, lineWidth: 1))
        .shadow(color: Color.black.opacity(0.05), radius: 8, y: 3)
    }
    
    private var rightActionGroup: some View {
        HStack(spacing: 8) {
            Button {
                speakCurrentInstruction()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "megaphone.fill")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(OrigameTheme.ink)
                    Text("Read to Me")
                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(OrigameTheme.surfaceBlush, in: Capsule())
                .overlay(Capsule().stroke(OrigameTheme.primary.opacity(0.25), lineWidth: 1))
                .shadow(color: Color.black.opacity(0.04), radius: 6, y: 2)
            }
            .buttonStyle(BouncyPillButtonStyle())
            
            Button {
                withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
                    showDonePeek.toggle()
                }
                SoundManager.shared.playPopSound()
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "sparkles")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(OrigameTheme.tertiary)
                    Text("Show Done")
                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                }
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(OrigameTheme.surfaceGold, in: Capsule())
                .overlay(Capsule().stroke(OrigameTheme.tertiary.opacity(0.3), lineWidth: 1))
                .shadow(color: Color.black.opacity(0.04), radius: 6, y: 2)
            }
            .buttonStyle(BouncyPillButtonStyle())
            
            Button {
                showResetAlert = true
            } label: {
                HStack(spacing: 6) {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.system(size: 12, weight: .bold))
                    Text("Start Over")
                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                }
                .foregroundColor(OrigameTheme.ink)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(OrigameTheme.surface, in: Capsule())
                .overlay(Capsule().stroke(OrigameTheme.border, lineWidth: 1))
                .shadow(color: Color.black.opacity(0.04), radius: 6, y: 2)
            }
            .buttonStyle(BouncyPillButtonStyle())
            .alert("Are you sure you want to start over?", isPresented: $showResetAlert) {
                Button("Start Over", role: .destructive) {
                    resetWorkspace()
                }
                Button("Cancel", role: .cancel) { }
            }
        }
    }
    
    // MARK: - Paper Canvas
    
    @ViewBuilder
    private func paperCanvas(step: OrigamiStep, paperSize: CGFloat) -> some View {
        VStack(spacing: 12) {
            creaseCanvas(step: step, paperSize: paperSize)

            // Helper pill below paper
            HStack(spacing: 6) {
                Image(systemName: "sparkles")
                    .font(.system(size: 12, weight: .bold))
                    .foregroundColor(OrigameTheme.tertiary)
                Text(canvasHelperText(for: step))
                    .font(OrigameTheme.font(size: 12, weight: .bold))
                    .foregroundColor(OrigameTheme.inkSecondary)
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 7)
            .background(OrigameTheme.surface.opacity(0.95), in: Capsule())
            .overlay(Capsule().stroke(OrigameTheme.border, lineWidth: 1))
            .shadow(color: Color.black.opacity(0.04), radius: 5, y: 2)
        }
    }

    private func creaseCanvas(step: OrigamiStep, paperSize: CGFloat) -> some View {
        PaperRotation(angle: globalFlipAngle, axis: (0, 1, 0), anchor: .center) { reverse in
            ZStack {
                paperLayers(step.baseLayers, step: step, reverse: reverse)
                    .shadow(color: Color.black.opacity(0.14), radius: 14, y: 12)

                if !step.movingLayers.isEmpty {
                    PaperRotation(angle: foldAngle, axis: step.rotationAxis, anchor: step.anchor) { flapReverse in
                        paperLayers(step.movingLayers, step: step, reverse: reverse != flapReverse)
                            .shadow(color: Color.black.opacity(shadowOpacity(for: foldAngle)),
                                    radius: shadowRadius(for: foldAngle), y: shadowRadius(for: foldAngle) / 2)
                    }
                    .zIndex(step.targetAngle < 0 ? -1 : 0)
                }

                if step.isCreaseFold && !engine.isWaitingForDone {
                    VectorCreaseLine(points: step.creasePoints)
                        .stroke(Color.white.opacity(0.92), style: StrokeStyle(lineWidth: 4.5, lineCap: .round, dash: [10, 10]))
                        .opacity(isFolded ? 0 : 1)
                }

                faceOverlay(paperSize: paperSize)

                if let p1 = part1FinalStep {
                    paperLayers(p1.baseLayers, step: p1, reverse: false)
                        .scaleEffect(0.65)
                        .offset(y: -paperSize * 0.38)
                        .zIndex(10)
                }

                // Interactive Pinch & Fold Guides
                if step.isCreaseFold && !engine.isWaitingForDone && !isFolded && abs(foldAngle) < 8 {
                    foldGuideBadges(step: step, paperSize: paperSize)
                }

                // Corner Landmark Badges on Step 1
                if engine.currentStepIndex == 0 && !step.isFlipStep && !isFolded && abs(foldAngle) < 8 {
                    cornerLandmarkBadges(paperSize: paperSize)
                }
            }
            .frame(width: paperSize, height: paperSize)
        }
        .contentShape(Rectangle())
        .id(step.id)
        .transition(.asymmetric(insertion: .opacity, removal: .opacity.combined(with: .scale(scale: 0.98))))
        .onTapGesture {
            handleCanvasTap()
        }
        .gesture(
            DragGesture()
                .onChanged { value in
                    if !isFolded && step.isCreaseFold && !engine.isWaitingForDone {
                        if project.requiresFoldGesture {
                            foldAngle = manualFoldProgress(step: step, drag: value, paperSize: paperSize) * step.targetAngle
                        } else {
                            let dragDistance = hypot(value.translation.width, value.translation.height)
                            let progress = min(1.0, dragDistance / 145.0)
                            withAnimation(.interactiveSpring()) {
                                foldAngle = progress * step.targetAngle
                            }
                        }
                    }
                }
                .onEnded { value in
                    if !isFolded && step.isCreaseFold && !engine.isWaitingForDone {
                        if project.requiresFoldGesture {
                            foldAngle = manualFoldProgress(step: step, drag: value, paperSize: paperSize) * step.targetAngle
                        }
                        processFoldCompletion(step: step)
                    }
                }
        )

    }

    private func paperLayers(_ layers: [[CGPoint]], step: OrigamiStep, reverse: Bool) -> some View {
        let visibleOrder = reverse ? Array(layers.reversed()) : layers
        let accent = step.colorOverride ?? project.accentColor
        return ZStack {
            ForEach(visibleOrder.indices, id: \.self) { index in
                let shape = PaperShape(points: visibleOrder[index])
                shape.fill(accent)
                    .overlay(shape.stroke(.black.opacity(0.14), lineWidth: 1))
            }
        }
    }

    @ViewBuilder
    private func foldGuideBadges(step: OrigamiStep, paperSize: CGFloat) -> some View {
        let movingCentroid = normalizedCentroid(of: step.movingLayers) ?? CGPoint(x: 0.72, y: 0.45)
        let creaseTarget = CGPoint(
            x: (step.creaseStart.x + step.creaseEnd.x) / 2.0,
            y: (step.creaseStart.y + step.creaseEnd.y) / 2.0
        )
        let clampedHandle = CGPoint(
            x: min(max(movingCentroid.x, 0.22), 0.84),
            y: min(max(movingCentroid.y, 0.20), 0.80)
        )
        let badgeOffset = CGPoint(
            x: min(max(clampedHandle.x + 0.02, 0.24), 0.82),
            y: max(clampedHandle.y - 0.17, 0.14)
        )
        
        ZStack {
            // Target dot along crease
            Circle()
                .fill(Color.white)
                .frame(width: 24, height: 24)
                .overlay(
                    Circle()
                        .fill(OrigameTheme.primary)
                        .frame(width: 10, height: 10)
                )
                .shadow(color: Color.black.opacity(0.18), radius: 4, y: 2)
                .position(x: creaseTarget.x * paperSize, y: creaseTarget.y * paperSize)
            
            // Coral PINCH & FOLD badge
            Circle()
                .fill(OrigameTheme.primary)
                .frame(width: 52, height: 52)
                .overlay(
                    Text(project.requiresFoldGesture ? "DRAG\n&\nFOLD" : "PINCH\n&\nFOLD")
                        .font(OrigameTheme.font(size: 9, weight: .heavy))
                        .foregroundColor(.white)
                        .multilineTextAlignment(.center)
                        .lineSpacing(-2)
                )
                .shadow(color: OrigameTheme.primary.opacity(0.35), radius: 8, y: 4)
                .scaleEffect(pulseHandle ? 1.07 : 0.97)
                .position(x: badgeOffset.x * paperSize, y: badgeOffset.y * paperSize)
            
            // Fold Here! pill
            HStack(spacing: 4) {
                Image(systemName: "mappin.and.ellipse")
                    .font(.system(size: 10, weight: .bold))
                Text("Fold Here!")
                    .font(OrigameTheme.font(size: 11, weight: .heavy))
            }
            .foregroundColor(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 5)
            .background(OrigameTheme.primary, in: Capsule())
            .shadow(color: OrigameTheme.primary.opacity(0.32), radius: 6, y: 3)
            .position(x: clampedHandle.x * paperSize, y: clampedHandle.y * paperSize)
        }
        .allowsHitTesting(false)
    }
    
    @ViewBuilder
    private func cornerLandmarkBadges(paperSize: CGFloat) -> some View {
        ZStack {
            HStack(spacing: 4) {
                Image(systemName: "star.fill")
                    .font(.system(size: 9, weight: .bold))
                Text("Top Corner")
                    .font(OrigameTheme.font(size: 10, weight: .heavy))
            }
            .foregroundColor(OrigameTheme.ink)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(OrigameTheme.tertiary, in: Capsule())
            .shadow(color: Color.black.opacity(0.1), radius: 4, y: 2)
            .position(x: paperSize * 0.5, y: 8)
            
            Text(project.title == "Blue Whale" ? "Head Corner" : "Left Corner")
                .font(OrigameTheme.font(size: 10, weight: .heavy))
                .foregroundColor(OrigameTheme.ink)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(OrigameTheme.mint, in: Capsule())
                .shadow(color: Color.black.opacity(0.1), radius: 4, y: 2)
                .position(x: paperSize * 0.1, y: paperSize * 0.5)
            
            Text(project.title == "Blue Whale" ? "Tail Corner" : "Bottom Corner")
                .font(OrigameTheme.font(size: 10, weight: .heavy))
                .foregroundColor(OrigameTheme.ink)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(OrigameTheme.washiBlue, in: Capsule())
                .shadow(color: Color.black.opacity(0.1), radius: 4, y: 2)
                .position(x: paperSize * 0.5, y: paperSize - 6)
        }
        .allowsHitTesting(false)
    }
    
    // MARK: - Face Overlays
    
    @ViewBuilder
    private func faceOverlay(paperSize: CGFloat) -> some View {
        if project.title == "Jumpy Frog" && engine.isWaitingForDone && isFlipped {
            FrogFaceDrawnOverlay().frame(width: paperSize, height: paperSize)
        } else if project.title == "Blue Whale" && engine.isWaitingForDone && !isFlipped {
            WhaleEyeDrawnOverlay().frame(width: paperSize, height: paperSize)
        } else if project.title == "Cute Bunny" && engine.isWaitingForDone && isFlipped {
            BunnyFaceDrawnOverlay().frame(width: paperSize, height: paperSize)
        } else if project.title == "Puppy Dog" && engine.isWaitingForDone && !isFlipped {
            DogFaceDrawnOverlay().frame(width: paperSize, height: paperSize)
        } else if project.title == "Cute Kitty" && engine.isWaitingForDone && isFlipped {
            CatFaceDrawnOverlay().frame(width: paperSize, height: paperSize)
        } else if project.title == "Origami Fox" && engine.isWaitingForDone && isFlipped {
            FoxFaceDrawnOverlay().frame(width: paperSize, height: paperSize)
        } else if project.title == "Little Penguin" && engine.isWaitingForDone {
            PenguinFaceDrawnOverlay().frame(width: paperSize, height: paperSize)
        } else if project.title == "Little Goldfish" && engine.isWaitingForDone {
            Circle()
                .fill(OrigameTheme.ink)
                .frame(width: paperSize * 0.058, height: paperSize * 0.058)
                .position(x: paperSize * 0.31, y: paperSize * 0.39)
                .allowsHitTesting(false)
        }
    }
    
    // MARK: - Bottom Instruction Dock
    
    private var bottomInstructionDock: some View {
        let activeStep = engine.activeStep
        let stepNum = engine.currentStepIndex + 1
        let instructionText = engine.isWaitingForDone
            ? "Awesome! Your \(project.title) is ready — tap Finish to celebrate!"
            : (activeStep?.instruction ?? "")
        let foldBadgeTitle: String = {
            if engine.isWaitingForDone { return "All Folded!" }
            if activeStep?.isFlipStep == true { return "Turn Over" }
            if activeStep?.isNextPartStep == true { return "New Part" }
            return "Easy Fold"
        }()
        
        return ViewThatFits(in: .horizontal) {
            // Wide iPad / Landscape Dock
            HStack(spacing: 16) {
                dockThumbnail
                
                VStack(alignment: .leading, spacing: 4) {
                    HStack(spacing: 8) {
                        Text("STEP \(stepNum) INSTRUCTION")
                            .font(OrigameTheme.font(size: 11, weight: .heavy))
                            .foregroundColor(OrigameTheme.secondary)
                        
                        Text(foldBadgeTitle)
                            .font(OrigameTheme.font(size: 10, weight: .heavy))
                            .foregroundColor(OrigameTheme.ink)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 3)
                            .background(OrigameTheme.surfaceGold, in: Capsule())
                    }
                    
                    Text(instructionText)
                        .font(OrigameTheme.font(size: 15, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                        .lineLimit(2)
                        .fixedSize(horizontal: false, vertical: true)
                }
                
                Spacer(minLength: 8)
                
                dockActionButtons
            }
            .padding(.horizontal, 18)
            .padding(.vertical, 14)
            .frame(maxWidth: 760)
            .background(dockBackground)
            
            // Compact iPhone Dock
            VStack(alignment: .leading, spacing: 12) {
                HStack(spacing: 12) {
                    dockThumbnail
                    
                    VStack(alignment: .leading, spacing: 3) {
                        HStack(spacing: 6) {
                            Text("STEP \(stepNum) INSTRUCTION")
                                .font(OrigameTheme.font(size: 10, weight: .heavy))
                                .foregroundColor(OrigameTheme.secondary)
                            
                            Text(foldBadgeTitle)
                                .font(OrigameTheme.font(size: 10, weight: .heavy))
                                .foregroundColor(OrigameTheme.ink)
                                .padding(.horizontal, 7)
                                .padding(.vertical, 2)
                                .background(OrigameTheme.surfaceGold, in: Capsule())
                        }
                        
                        Text(instructionText)
                            .font(OrigameTheme.font(size: 14, weight: .heavy))
                            .foregroundColor(OrigameTheme.ink)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                }
                
                HStack {
                    Spacer()
                    dockActionButtons
                }
            }
            .padding(14)
            .background(dockBackground)
        }
    }
    
    private var dockBackground: some View {
        RoundedRectangle(cornerRadius: 22, style: .continuous)
            .fill(OrigameTheme.surface)
            .overlay(
                RoundedRectangle(cornerRadius: 22, style: .continuous)
                    .stroke(OrigameTheme.border, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.08), radius: 16, y: 6)
    }
    
    private var dockThumbnail: some View {
        ZStack(alignment: .bottomTrailing) {
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .fill(project.cardTint)
                .frame(width: 52, height: 52)
                .overlay(
                    OrigamiAnimalArtwork(projectTitle: project.title, accentColor: project.accentColor)
                        .frame(width: 38, height: 38)
                )
            
            Circle()
                .fill(OrigameTheme.tertiary)
                .frame(width: 16, height: 16)
                .overlay(
                    Image(systemName: "star.fill")
                        .font(.system(size: 8, weight: .bold))
                        .foregroundColor(.white)
                )
                .overlay(Circle().stroke(Color.white, lineWidth: 1.5))
                .offset(x: 4, y: 4)
        }
    }
    
    private var dockActionButtons: some View {
        let canGoBack = engine.currentStepIndex > 0 || engine.isWaitingForDone
        
        return HStack(spacing: 10) {
            Button {
                performStepBack()
            } label: {
                HStack(spacing: 4) {
                    Image(systemName: "arrowtriangle.left.fill")
                        .font(.system(size: 9, weight: .bold))
                    Text("Back")
                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                }
                .foregroundColor(canGoBack ? OrigameTheme.ink : OrigameTheme.inkMuted)
                .padding(.horizontal, 14)
                .padding(.vertical, 12)
                .background(OrigameTheme.surfaceMuted, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            }
            .buttonStyle(BouncyPillButtonStyle())
            .disabled(!canGoBack)
            
            Button {
                speakCurrentInstruction()
            } label: {
                RoundedRectangle(cornerRadius: 12, style: .continuous)
                    .fill(OrigameTheme.surfaceGold)
                    .frame(width: 40, height: 40)
                    .overlay(
                        Image(systemName: "megaphone.fill")
                            .font(.system(size: 14, weight: .bold))
                            .foregroundColor(OrigameTheme.inkSecondary)
                    )
            }
            .buttonStyle(BouncyPillButtonStyle())
            .accessibilityLabel("Read instruction aloud")
            
            if !project.requiresFoldGesture || engine.isWaitingForDone {
                Button {
                    performNextAction()
                } label: {
                    HStack(spacing: 8) {
                        Text(primaryActionLabel)
                            .font(OrigameTheme.font(size: 14, weight: .heavy))
                            .multilineTextAlignment(.leading)
                        Image(systemName: "play.fill")
                            .font(.system(size: 11, weight: .bold))
                    }
                    .foregroundColor(.white)
                    .padding(.horizontal, 18)
                    .padding(.vertical, 12)
                    .background(
                        engine.isWaitingForDone ? OrigameTheme.easyGreen : OrigameTheme.primary,
                        in: RoundedRectangle(cornerRadius: 16, style: .continuous)
                    )
                    .shadow(
                        color: (engine.isWaitingForDone ? OrigameTheme.easyGreen : OrigameTheme.primary).opacity(0.32),
                        radius: 8,
                        y: 4
                    )
                }
                .buttonStyle(BouncyPillButtonStyle())
            }
        }
    }
    
    private var primaryActionLabel: String {
        if engine.isWaitingForDone { return "Finish!" }
        if engine.activeStep?.isFlipStep == true { return "Flip Paper" }
        if engine.activeStep?.isNextPartStep == true { return "Next Part" }
        return "Next Step"
    }
    
    // MARK: - Show Done Peek Overlay
    
    private var donePeekOverlay: some View {
        ZStack {
            Color.black.opacity(0.22)
                .ignoresSafeArea()
                .onTapGesture {
                    withAnimation(.spring(response: 0.3, dampingFraction: 0.78)) {
                        showDonePeek = false
                    }
                }
            
            VStack(spacing: 14) {
                HStack {
                    Text("Finished \(project.title)")
                        .font(OrigameTheme.font(size: 18, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                    Spacer()
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.78)) {
                            showDonePeek = false
                        }
                    } label: {
                        Circle()
                            .fill(OrigameTheme.surfaceMuted)
                            .frame(width: 30, height: 30)
                            .overlay(
                                Image(systemName: "xmark")
                                    .font(.system(size: 12, weight: .heavy))
                                    .foregroundColor(OrigameTheme.ink)
                            )
                    }
                }
                
                ZStack {
                    RoundedRectangle(cornerRadius: 20, style: .continuous)
                        .fill(project.cardTint.opacity(0.7))
                        .frame(height: 170)
                    
                    OrigamiAnimalArtwork(projectTitle: project.title, accentColor: project.accentColor)
                        .frame(width: 126, height: 126)
                        .shadow(color: project.accentColor.opacity(0.3), radius: 10, y: 6)
                }
                
                Text("Follow the steps to make this model.")
                    .font(OrigameTheme.font(size: 13, weight: .semibold))
                    .foregroundColor(OrigameTheme.inkSecondary)
                    .multilineTextAlignment(.center)
            }
            .padding(22)
            .frame(maxWidth: 340)
            .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 26, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 26, style: .continuous)
                    .stroke(OrigameTheme.border, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.15), radius: 24, y: 12)
            .padding(24)
        }
    }
    
    // MARK: - Actions & Physics
    
    private func canvasHelperText(for step: OrigamiStep) -> String {
        if engine.isWaitingForDone {
            return "All steps done! Tap Finish! below to celebrate"
        } else if step.isFlipStep {
            return "Tap paper or Flip Paper button to turn it over"
        } else if step.isNextPartStep {
            return "Tap Next Part to start folding the next piece"
        } else if project.requiresFoldGesture {
            return "Drag the marked flap across the dotted crease"
        } else {
            return "Tap paper or drag corner along the white line"
        }
    }
    
    private func handleCanvasTap() {
        guard !project.requiresFoldGesture || engine.isWaitingForDone else { return }
        performNextAction()
    }

    private func performNextAction() {
        if engine.isWaitingForDone {
            withAnimation(.spring(response: 0.4, dampingFraction: 0.72)) {
                engine.finishProject()
            }
            return
        }
        guard !project.requiresFoldGesture, let step = engine.activeStep, !isFolded else { return }
        
        if step.isNextPartStep {
            SoundManager.shared.playFoldSound()
            withAnimation(.easeInOut(duration: 0.45)) {
                isFlipped = false
                globalFlipAngle = 0.0
                engine.completeCurrentStep()
            }
        } else if step.isFlipStep {
            isFolded = true
            SoundManager.shared.playFoldSound()
            withAnimation(.easeInOut(duration: 0.55)) {
                globalFlipAngle += 180.0
                isFlipped.toggle()
            }
            foldTask = Task { @MainActor in
                try? await Task.sleep(for: .milliseconds(550))
                guard !Task.isCancelled else { return }
                engine.completeCurrentStep()
                isFolded = false
            }
        } else {
            completeFold(step)
        }
    }
    
    private func performStepBack() {
        guard engine.currentStepIndex > 0 || engine.isWaitingForDone else { return }
        foldTask?.cancel()
        SoundManager.shared.playPopSound()
        withAnimation(.spring(response: 0.35, dampingFraction: 0.75)) {
            engine.previousStep()
            let flipped = engine.expectedFlippedState(forStepIndex: engine.currentStepIndex)
            isFlipped = flipped
            globalFlipAngle = flipped ? 180.0 : 0.0
            foldAngle = 0.0
            isFolded = false
        }
    }
    
    private func resetWorkspace() {
        foldTask?.cancel()
        withAnimation(.spring(response: 0.4, dampingFraction: 0.75)) {
            engine.startProject(project)
            canvasScale = 1.0
            isFlipped = false
            globalFlipAngle = 0.0
            foldAngle = 0.0
            isFolded = false
            showDonePeek = false
        }
    }
    
    private func speakCurrentInstruction() {
        if engine.isProjectComplete {
            SoundManager.shared.speak("\(project.victoryExclamation) \(project.victoryHeadline)")
        } else if engine.isWaitingForDone {
            SoundManager.shared.speak("Awesome job! Your \(project.title) is ready. Tap Finish to celebrate!")
        } else if let step = engine.activeStep {
            SoundManager.shared.speak("Step \(engine.currentStepIndex + 1). \(step.instruction)")
        }
    }
    
    private func processFoldCompletion(step: OrigamiStep) {
        let completionPercentage = abs(foldAngle) / max(abs(step.targetAngle), 1.0)
        if completionPercentage >= (project.requiresFoldGesture ? 0.78 : 0.5) {
            completeFold(step)
        } else {
            withAnimation(.interactiveSpring(response: 0.4, dampingFraction: 0.6)) {
                foldAngle = 0
            }
        }
    }

    private func completeFold(_ step: OrigamiStep) {
        isFolded = true
        SoundManager.shared.playFoldSound()
        withAnimation(.easeInOut(duration: 0.30)) {
            foldAngle = step.targetAngle
        }
        foldTask = Task { @MainActor in
            try? await Task.sleep(for: .milliseconds(300))
            guard !Task.isCancelled else { return }
            engine.completeCurrentStep()
            if !engine.isWaitingForDone {
                foldAngle = 0
                isFolded = false
            }
        }
    }

    private func manualFoldProgress(step: OrigamiStep, drag: DragGesture.Value, paperSize: CGFloat) -> Double {
        let origin = CGPoint(x: drag.startLocation.x / paperSize, y: drag.startLocation.y / paperSize)
        let grabbedFlap = step.movingLayers.contains { polygon in
            let path = PaperShape(points: polygon).path(in: CGRect(x: 0, y: 0, width: 1, height: 1))
            return path.contains(origin) || path.strokedPath(StrokeStyle(lineWidth: 0.08)).contains(origin)
        }
        guard grabbedFlap else { return 0 }

        return OrigamiMath.dragFoldProgress(
            origin: origin,
            translation: CGSize(width: drag.translation.width / paperSize, height: drag.translation.height / paperSize),
            start: step.creaseStart,
            end: step.creaseEnd
        )
    }
    
    private func normalizedCentroid(of polygons: [[CGPoint]]) -> CGPoint? {
        let pts = polygons.flatMap { $0 }
        guard !pts.isEmpty else { return nil }
        let sum = pts.reduce(CGPoint.zero) { CGPoint(x: $0.x + $1.x, y: $0.y + $1.y) }
        return CGPoint(x: sum.x / CGFloat(pts.count), y: sum.y / CGFloat(pts.count))
    }
    
    private func shadowOpacity(for angle: Double) -> Double {
        let normalized = abs(angle)
        if normalized < 5 || normalized > 175 { return 0.0 }
        return 0.25 * (1.0 - abs(normalized - 90) / 90.0)
    }
    
    private func shadowRadius(for angle: Double) -> CGFloat {
        let normalized = abs(angle)
        if normalized < 5 || normalized > 175 { return 0 }
        return 18 * CGFloat(1.0 - abs(normalized - 90) / 90.0)
    }
}

/// Chooses the visible face using the angle SwiftUI is currently drawing.
private struct PaperRotation<Content: View>: View, Animatable {
    nonisolated var angle: Double
    let axis: (x: CGFloat, y: CGFloat, z: CGFloat)
    let anchor: UnitPoint
    @ViewBuilder let content: (Bool) -> Content

    nonisolated var animatableData: Double {
        get { angle }
        set { angle = newValue }
    }

    var body: some View {
        content(cos(angle * .pi / 180) < 0)
            .rotation3DEffect(.degrees(angle), axis: axis, anchor: anchor, perspective: 0.15)
    }
}

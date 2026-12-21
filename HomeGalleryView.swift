import SwiftUI

enum DifficultyTab: String, CaseIterable, Identifiable {
    case easy
    case medium
    case champion
    
    var id: String { rawValue }
    
    var title: String {
        switch self {
        case .easy: return "Easy Peasy"
        case .medium: return "Fun & Tricky"
        case .champion: return "Paper Champion"
        }
    }
    
    var sectionTitle: String {
        switch self {
        case .easy: return "Easy Peasy Models"
        case .medium: return "Fun & Tricky Models"
        case .champion: return "Paper Champion Boss"
        }
    }
    
    var tagline: String {
        switch self {
        case .easy: return "Perfect for first-time folders!"
        case .medium: return "Cool folds & cute animals!"
        case .champion: return "Master folder challenge!"
        }
    }
    
    var iconName: String {
        switch self {
        case .easy: return "leaf.fill"
        case .medium: return "star.fill"
        case .champion: return "flame.fill"
        }
    }
    
    var activeColor: Color {
        switch self {
        case .easy: return OrigameTheme.easyGreen
        case .medium: return OrigameTheme.tertiary
        case .champion: return OrigameTheme.primary
        }
    }
    
    var difficultyKey: String {
        switch self {
        case .easy: return "Beginner"
        case .medium: return "Intermediate"
        case .champion: return "Expert"
        }
    }
    
    func countBadgeText(count: Int) -> String {
        switch self {
        case .easy: return "\(count) Foldables"
        case .medium: return "\(count) Models"
        case .champion: return "\(count) Boss"
        }
    }
    
    var nextTier: DifficultyTab {
        switch self {
        case .easy: return .medium
        case .medium: return .champion
        case .champion: return .easy
        }
    }
}

struct HomeGalleryView: View {
    @Environment(OrigameProgressStore.self) private var progressStore
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    
    @State private var engine = OrigamiEngine()
    @State private var soundManager = SoundManager.shared
    @State private var selectedTab: DifficultyTab = .easy
    @State private var showAllModels: Bool = false
    @State private var showSettingsSheet: Bool = false
    @State private var tipIndex: Int = 0
    
    private let tips = [
        "Press on the paper with your thumb to make nice flat creases!",
        "Line up the corners carefully before smoothing down the fold.",
        "Tap 'Read to Me' in the workspace to hear each folding step aloud!",
        "Use 'Show Done' anytime if you want a peek at the finished animal!"
    ]
    
    private func projects(for tab: DifficultyTab) -> [OrigamiProject] {
        OrigamiEngine.mockProjects.filter { $0.difficulty == tab.difficultyKey }
    }
    
    private var featuredProjects: [OrigamiProject] {
        showAllModels ? OrigamiEngine.mockProjects : projects(for: selectedTab)
    }
    
    private var upNextTab: DifficultyTab {
        selectedTab.nextTier
    }
    
    private var upNextProjects: [OrigamiProject] {
        projects(for: upNextTab)
    }
    
    var body: some View {
        NavigationStack {
            ZStack {
                CraftDotGridBackground(showGridLines: false)
                
                VStack(spacing: 0) {
                    ScrollView(showsIndicators: false) {
                        GeometryReader { geo in
                            Color.clear.preference(key: WidthPreferenceKey.self, value: geo.size.width)
                        }
                        .frame(height: 0)
                        
                        VStack(alignment: .leading, spacing: 22) {
                            topHeaderCard
                                .padding(.top, 14)
                            
                            difficultyTabBar
                            
                            featuredSectionHeader
                            
                            featuredModelsGrid
                            
                            if !showAllModels {
                                upNextSection
                            }
                        }
                        .padding(.horizontal, horizontalSizeClass == .regular ? 28 : 16)
                        .padding(.bottom, 26)
                    }
                    
                    bottomCraftBar
                }
            }
            .toolbar(.hidden, for: .navigationBar)
            .navigationDestination(for: OrigamiProject.self) { project in
                WorkspaceView(project: project)
                    .environment(engine)
            }
            .sheet(isPresented: $showSettingsSheet) {
                KidLabProfileSheet()
                    .environment(progressStore)
            }
        }
    }
    
    // MARK: - Top Header Card
    
    private var topHeaderCard: some View {
        ViewThatFits(in: .horizontal) {
            // Wide iPad / Landscape layout
            HStack(spacing: 16) {
                brandCluster
                Spacer(minLength: 12)
                statsAndProfileCluster
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 14)
            .background(headerCardBackground)
            
            // Compact iPhone / Narrow layout
            VStack(alignment: .leading, spacing: 14) {
                HStack {
                    brandCluster
                    Spacer()
                    soundButton
                }
                HStack(spacing: 10) {
                    foldedStarsPill
                    rankPill
                    Spacer()
                    kidProfilePill
                }
            }
            .padding(16)
            .background(headerCardBackground)
        }
    }
    
    private var headerCardBackground: some View {
        RoundedRectangle(cornerRadius: 24, style: .continuous)
            .fill(OrigameTheme.surface)
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(OrigameTheme.border, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.05), radius: 14, y: 6)
    }
    
    private var brandCluster: some View {
        HStack(spacing: 14) {
            AppLogoTile(size: 52, showSparkleBadge: true)
            
            VStack(alignment: .leading, spacing: 3) {
                HStack(spacing: 8) {
                    Text("Origapals")
                        .font(OrigameTheme.font(size: 26, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                    
                    KidsLabBadge()
                }
                
                HStack(spacing: 5) {
                    Image(systemName: "scissors")
                        .font(.system(size: 12, weight: .bold))
                        .foregroundColor(OrigameTheme.primary)
                    Text("Pick a paper adventure & fold along!")
                        .font(OrigameTheme.font(size: 13, weight: .semibold))
                        .foregroundColor(OrigameTheme.inkSecondary)
                        .lineLimit(1)
                }
            }
        }
    }
    
    private var statsAndProfileCluster: some View {
        HStack(spacing: 10) {
            foldedStarsPill
            rankPill
            soundButton
            kidProfilePill
        }
    }
    
    private var foldedStarsPill: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(OrigameTheme.tertiary)
                .frame(width: 30, height: 30)
                .overlay(
                    Image(systemName: "star.fill")
                        .font(.system(size: 13, weight: .bold))
                        .foregroundColor(.white)
                )
            
            VStack(alignment: .leading, spacing: 1) {
                Text("FOLDED")
                    .font(OrigameTheme.font(size: 9, weight: .heavy))
                    .foregroundColor(OrigameTheme.inkMuted)
                Text("\(progressStore.totalStars) Stars")
                    .font(OrigameTheme.font(size: 13, weight: .heavy))
                    .foregroundColor(OrigameTheme.ink)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(OrigameTheme.surfaceGold.opacity(0.55), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(OrigameTheme.tertiary.opacity(0.25), lineWidth: 1)
        )
    }
    
    private var rankPill: some View {
        HStack(spacing: 8) {
            Image(systemName: "trophy.fill")
                .font(.system(size: 14, weight: .bold))
                .foregroundColor(Color(hex: 0x9F6722))
            
            VStack(alignment: .leading, spacing: 1) {
                Text("RANK")
                    .font(OrigameTheme.font(size: 9, weight: .heavy))
                    .foregroundColor(Color(hex: 0x8B7BB8))
                Text(progressStore.rankTitle)
                    .font(OrigameTheme.font(size: 13, weight: .heavy))
                    .foregroundColor(OrigameTheme.ink)
            }
        }
        .padding(.horizontal, 12)
        .padding(.vertical, 8)
        .background(OrigameTheme.surfaceLavender, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 14, style: .continuous)
                .stroke(Color(hex: 0xD8CEF4), lineWidth: 1)
        )
    }
    
    private var soundButton: some View {
        Button {
            soundManager.toggleMute()
            if !soundManager.isMuted {
                soundManager.playPopSound()
            }
        } label: {
            Circle()
                .fill(OrigameTheme.surfaceMuted)
                .frame(width: 42, height: 42)
                .overlay(
                    Image(systemName: soundManager.isMuted ? "speaker.slash.fill" : "speaker.wave.2.fill")
                        .font(.system(size: 15, weight: .bold))
                        .foregroundColor(soundManager.isMuted ? OrigameTheme.inkMuted : OrigameTheme.ink)
                )
                .overlay(Circle().stroke(OrigameTheme.border, lineWidth: 1))
        }
        .buttonStyle(BouncyPillButtonStyle())
        .accessibilityLabel(soundManager.isMuted ? "Unmute sound" : "Mute sound")
    }
    
    private var kidProfilePill: some View {
        Button {
            showSettingsSheet = true
        } label: {
            HStack(spacing: 8) {
                ZStack(alignment: .bottomTrailing) {
                    Circle()
                        .fill(OrigameTheme.surfaceGold)
                        .frame(width: 32, height: 32)
                        .overlay(
                            Text("🦊")
                                .font(.system(size: 17))
                        )
                    Circle()
                        .fill(OrigameTheme.easyGreen)
                        .frame(width: 9, height: 9)
                        .overlay(Circle().stroke(Color.white, lineWidth: 1.5))
                }
                
                VStack(alignment: .leading, spacing: 0) {
                    Text(progressStore.kidName)
                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                    Text("Age \(progressStore.kidAge)")
                        .font(OrigameTheme.font(size: 10, weight: .bold))
                        .foregroundColor(OrigameTheme.inkSecondary)
                }
            }
            .padding(.horizontal, 10)
            .padding(.vertical, 6)
            .background(OrigameTheme.surfaceMuted.opacity(0.65), in: RoundedRectangle(cornerRadius: 14, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 14, style: .continuous)
                    .stroke(OrigameTheme.border, lineWidth: 1)
            )
        }
        .buttonStyle(BouncyPillButtonStyle())
    }
    
    // MARK: - Difficulty Tabs
    
    private var difficultyTabBar: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 12) {
                ForEach(DifficultyTab.allCases) { tab in
                    let isSelected = !showAllModels && selectedTab == tab
                    let count = projects(for: tab).count
                    
                    Button {
                        withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                            selectedTab = tab
                            showAllModels = false
                        }
                        soundManager.playPopSound()
                    } label: {
                        HStack(spacing: 10) {
                            Image(systemName: tab.iconName)
                                .font(.system(size: 15, weight: .bold))
                                .foregroundColor(isSelected ? .white : tab.activeColor)
                            
                            Text(tab.title)
                                .font(OrigameTheme.font(size: 15, weight: .heavy))
                                .foregroundColor(isSelected ? .white : OrigameTheme.ink)
                            
                            Text(tab.countBadgeText(count: count))
                                .font(OrigameTheme.font(size: 11, weight: .heavy))
                                .foregroundColor(isSelected ? .white : (tab == .champion ? OrigameTheme.primary : OrigameTheme.inkSecondary))
                                .padding(.horizontal, 9)
                                .padding(.vertical, 4)
                                .background(
                                    isSelected
                                    ? Color.black.opacity(0.18)
                                    : (tab == .champion ? OrigameTheme.surfaceBlush : OrigameTheme.surfaceMuted),
                                    in: Capsule()
                                )
                        }
                        .padding(.horizontal, 18)
                        .padding(.vertical, 12)
                        .background(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .fill(isSelected ? tab.activeColor : OrigameTheme.surface)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .stroke(isSelected ? tab.activeColor : OrigameTheme.border, lineWidth: 1)
                        )
                        .shadow(
                            color: isSelected ? tab.activeColor.opacity(0.28) : Color.black.opacity(0.04),
                            radius: isSelected ? 10 : 6,
                            y: isSelected ? 5 : 3
                        )
                    }
                    .buttonStyle(BouncyPillButtonStyle())
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 4)
        }
    }
    
    // MARK: - Featured Section Header & Grid
    
    private var featuredSectionHeader: some View {
        HStack(spacing: 10) {
            Circle()
                .fill(showAllModels ? OrigameTheme.primary : selectedTab.activeColor)
                .frame(width: 9, height: 9)
            
            Text(showAllModels ? "All Paper Adventures (\(OrigamiEngine.mockProjects.count))" : "Level: \(selectedTab.sectionTitle)")
                .font(OrigameTheme.font(size: 20, weight: .heavy))
                .foregroundColor(OrigameTheme.ink)
            
            Text(showAllModels ? "Every animal & craft" : selectedTab.tagline)
                .font(OrigameTheme.font(size: 12, weight: .bold))
                .foregroundColor(OrigameTheme.inkSecondary)
                .padding(.horizontal, 10)
                .padding(.vertical, 4)
                .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                .overlay(
                    RoundedRectangle(cornerRadius: 8, style: .continuous)
                        .stroke(OrigameTheme.border, lineWidth: 1)
                )
            
            Spacer()
            
            if showAllModels {
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                        showAllModels = false
                    }
                } label: {
                    Text("Back to Levels")
                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                        .foregroundColor(OrigameTheme.primary)
                }
            } else {
                Text("Touch any model to start folding ↓")
                    .font(OrigameTheme.font(size: 12, weight: .semibold))
                    .foregroundColor(OrigameTheme.inkSecondary)
                    .hiddenOnCompact(horizontalSizeClass)
            }
        }
    }
    
    private var featuredModelsGrid: some View {
        let columns: [GridItem] = {
            if horizontalSizeClass == .regular {
                return [GridItem(.adaptive(minimum: 225, maximum: 300), spacing: 18)]
            } else {
                return [GridItem(.adaptive(minimum: 165, maximum: 240), spacing: 14)]
            }
        }()
        
        return LazyVGrid(columns: columns, spacing: 20) {
            ForEach(featuredProjects) { project in
                NavigationLink(value: project) {
                    KidProjectCard(
                        project: project,
                        earnedStars: progressStore.starsByProject[project.title] ?? 0
                    )
                }
                .buttonStyle(BouncyCardButtonStyle())
            }
        }
    }
    
    // MARK: - Coming Up Next Section
    
    private var upNextSection: some View {
        VStack(alignment: .leading, spacing: 14) {
            HStack(spacing: 10) {
                Circle()
                    .fill(upNextTab.activeColor)
                    .frame(width: 9, height: 9)
                
                Text("Coming Up Next: \(upNextTab.title)")
                    .font(OrigameTheme.font(size: 19, weight: .heavy))
                    .foregroundColor(OrigameTheme.ink)
                
                Text("Unlock as you fold!")
                    .font(OrigameTheme.font(size: 12, weight: .bold))
                    .foregroundColor(OrigameTheme.inkSecondary)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 4)
                    .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 8, style: .continuous))
                    .overlay(
                        RoundedRectangle(cornerRadius: 8, style: .continuous)
                            .stroke(OrigameTheme.border, lineWidth: 1)
                    )
                    .hiddenOnCompact(horizontalSizeClass)
                
                Spacer()
                
                Button {
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.78)) {
                        showAllModels = true
                    }
                    soundManager.playPopSound()
                } label: {
                    HStack(spacing: 4) {
                        Text("See all \(OrigamiEngine.mockProjects.count)")
                        Image(systemName: "chevron.right")
                            .font(.system(size: 11, weight: .heavy))
                    }
                    .font(OrigameTheme.font(size: 13, weight: .heavy))
                    .foregroundColor(OrigameTheme.primary)
                }
                .buttonStyle(BouncyPillButtonStyle())
            }
            
            let columns = [GridItem(.adaptive(minimum: 270, maximum: 420), spacing: 16)]
            LazyVGrid(columns: columns, spacing: 14) {
                ForEach(upNextProjects) { project in
                    NavigationLink(value: project) {
                        CompactUpNextCard(project: project)
                    }
                    .buttonStyle(BouncyCardButtonStyle())
                }
            }
        }
        .padding(.top, 4)
    }
    
    // MARK: - Bottom Craft Bar
    
    private var bottomCraftBar: some View {
        @Bindable var bindableStore = progressStore
        
        return ViewThatFits(in: .horizontal) {
            HStack(spacing: 14) {
                tipBanner
                Spacer()
                paperSizeSelector(selection: $bindableStore.paperSize)
                settingsGearButton
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 12)
            .background(bottomBarBackground)
            
            VStack(spacing: 10) {
                tipBanner
                HStack {
                    paperSizeSelector(selection: $bindableStore.paperSize)
                    Spacer()
                    settingsGearButton
                }
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 10)
            .background(bottomBarBackground)
        }
    }
    
    private var bottomBarBackground: some View {
        OrigameTheme.surface.opacity(0.92)
            .overlay(
                Rectangle()
                    .fill(OrigameTheme.border)
                    .frame(height: 1),
                alignment: .top
            )
    }
    
    private var tipBanner: some View {
        Button {
            withAnimation(.easeInOut(duration: 0.25)) {
                tipIndex = (tipIndex + 1) % tips.count
            }
        } label: {
            HStack(spacing: 10) {
                Circle()
                    .fill(OrigameTheme.surfaceGold)
                    .frame(width: 30, height: 30)
                    .overlay(
                        Image(systemName: "lightbulb.fill")
                            .font(.system(size: 13, weight: .bold))
                            .foregroundColor(OrigameTheme.tertiary)
                    )
                
                (
                    Text("Tip for Little Hands: ")
                        .font(OrigameTheme.font(size: 12, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                    +
                    Text(tips[tipIndex])
                        .font(OrigameTheme.font(size: 12, weight: .semibold))
                        .foregroundColor(OrigameTheme.inkSecondary)
                )
                .lineLimit(2)
                .multilineTextAlignment(.leading)
            }
        }
        .buttonStyle(.plain)
    }
    
    private func paperSizeSelector(selection: Binding<PaperSizeOption>) -> some View {
        HStack(spacing: 8) {
            Text("VIRTUAL PAPER:")
                .font(OrigameTheme.font(size: 10, weight: .heavy))
                .foregroundColor(OrigameTheme.inkMuted)
            
            HStack(spacing: 6) {
                ForEach(PaperSizeOption.allCases) { option in
                    let isSelected = selection.wrappedValue == option
                    Button {
                        withAnimation(.spring(response: 0.3, dampingFraction: 0.75)) {
                            selection.wrappedValue = option
                        }
                        soundManager.playPopSound()
                    } label: {
                        Text(option.rawValue)
                            .font(OrigameTheme.font(size: 12, weight: .heavy))
                            .foregroundColor(isSelected ? .white : OrigameTheme.ink)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(
                                isSelected ? OrigameTheme.primary : OrigameTheme.surface,
                                in: RoundedRectangle(cornerRadius: 10, style: .continuous)
                            )
                            .overlay(
                                RoundedRectangle(cornerRadius: 10, style: .continuous)
                                    .stroke(isSelected ? OrigameTheme.primary : OrigameTheme.border, lineWidth: 1)
                            )
                    }
                    .buttonStyle(BouncyPillButtonStyle())
                }
            }
        }
    }
    
    private var settingsGearButton: some View {
        Button {
            showSettingsSheet = true
        } label: {
            RoundedRectangle(cornerRadius: 10, style: .continuous)
                .fill(OrigameTheme.surface)
                .frame(width: 34, height: 34)
                .overlay(
                    Image(systemName: "gearshape.fill")
                        .font(.system(size: 14, weight: .bold))
                        .foregroundColor(OrigameTheme.ink)
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 10, style: .continuous)
                        .stroke(OrigameTheme.border, lineWidth: 1)
                )
        }
        .buttonStyle(BouncyPillButtonStyle())
        .accessibilityLabel("Kids Lab Settings and Scrapbook")
    }
}

// MARK: - Featured Kid Project Card

struct KidProjectCard: View {
    let project: OrigamiProject
    let earnedStars: Int
    
    private var difficultyStars: Int {
        switch project.difficulty.lowercased() {
        case "beginner": return 1
        case "intermediate": return 2
        case "expert": return 3
        default: return 1
        }
    }
    
    var body: some View {
        ZStack(alignment: .top) {
            VStack(spacing: 12) {
                OrigamiCardPreviewBox(project: project)
                    .frame(height: 150)
                
                VStack(spacing: 5) {
                    Text(project.title)
                        .font(OrigameTheme.font(size: 20, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                        .lineLimit(1)
                    
                    Text(project.subtitle)
                        .font(OrigameTheme.font(size: 13, weight: .semibold))
                        .foregroundColor(OrigameTheme.inkSecondary)
                        .lineLimit(1)
                    
                    HStack(spacing: 5) {
                        HStack(spacing: 2) {
                            ForEach(0..<3, id: \.self) { index in
                                Image(systemName: "star.fill")
                                    .font(.system(size: 11, weight: .bold))
                                    .foregroundColor(index < difficultyStars ? OrigameTheme.tertiary : OrigameTheme.border)
                            }
                        }
                        
                        Text(project.difficulty.uppercased())
                            .font(OrigameTheme.font(size: 11, weight: .heavy))
                            .foregroundColor(OrigameTheme.inkMuted)
                        
                        if earnedStars > 0 {
                            Image(systemName: "checkmark.seal.fill")
                                .font(.system(size: 12, weight: .bold))
                                .foregroundColor(OrigameTheme.easyGreen)
                        }
                    }
                    .padding(.top, 2)
                }
                .padding(.horizontal, 6)
                
                HStack(spacing: 6) {
                    Image(systemName: "play.fill")
                        .font(.system(size: 11, weight: .bold))
                    Text("Let's Fold!")
                        .font(OrigameTheme.font(size: 15, weight: .heavy))
                }
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 12)
                .background(project.accentColor, in: Capsule())
                .shadow(color: project.accentColor.opacity(0.28), radius: 8, y: 4)
            }
            .padding(14)
            .padding(.top, 6)
            .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 24, style: .continuous))
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(OrigameTheme.border, lineWidth: 1)
            )
            .shadow(color: Color.black.opacity(0.06), radius: 14, y: 8)
            
            WashiTapeStrip(color: project.washiColor, width: 64, height: 16, rotation: .degrees(-1.5))
                .offset(y: -7)
        }
        .accessibilityElement(children: .ignore)
        .accessibilityLabel("\(project.title), \(project.difficulty) difficulty, \(project.steps.count) steps")
        .accessibilityAddTraits(.isButton)
    }
}

// MARK: - Compact Up Next Card

struct CompactUpNextCard: View {
    let project: OrigamiProject
    
    private var difficultyStars: Int {
        switch project.difficulty.lowercased() {
        case "beginner": return 1
        case "intermediate": return 2
        case "expert": return 3
        default: return 1
        }
    }
    
    var body: some View {
        HStack(spacing: 14) {
            ZStack {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .fill(project.cardTint)
                    .frame(width: 66, height: 66)
                
                OrigamiAnimalArtwork(projectTitle: project.title, accentColor: project.accentColor)
                    .frame(width: 48, height: 48)
            }
            
            VStack(alignment: .leading, spacing: 4) {
                Text("\(project.steps.count) STEPS")
                    .font(OrigameTheme.font(size: 10, weight: .heavy))
                    .foregroundColor(project.accentColor)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 3)
                    .background(project.cardTint, in: Capsule())
                
                Text(project.title)
                    .font(OrigameTheme.font(size: 16, weight: .heavy))
                    .foregroundColor(OrigameTheme.ink)
                    .lineLimit(1)
                
                Text(project.subtitle)
                    .font(OrigameTheme.font(size: 12, weight: .semibold))
                    .foregroundColor(OrigameTheme.inkSecondary)
                    .lineLimit(1)
                
                HStack(spacing: 2) {
                    ForEach(0..<3, id: \.self) { index in
                        Image(systemName: "star.fill")
                            .font(.system(size: 10, weight: .bold))
                            .foregroundColor(index < difficultyStars ? OrigameTheme.tertiary : OrigameTheme.border)
                    }
                }
            }
            
            Spacer(minLength: 8)
            
            Circle()
                .fill(project.cardTint)
                .frame(width: 36, height: 36)
                .overlay(
                    Image(systemName: "arrow.right")
                        .font(.system(size: 13, weight: .heavy))
                        .foregroundColor(project.accentColor)
                )
        }
        .padding(14)
        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay(
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(OrigameTheme.border, lineWidth: 1)
        )
        .shadow(color: Color.black.opacity(0.04), radius: 8, y: 4)
    }
}

// MARK: - Kid Profile & Scrapbook Sheet

struct KidLabProfileSheet: View {
    @Environment(OrigameProgressStore.self) private var progressStore
    @Environment(\.dismiss) private var dismiss
    @State private var showResetConfirm = false
    @State private var showParentalGate = false
    @State private var showParentsPrivacyDetails = false
    
    var body: some View {
        @Bindable var store = progressStore
        
        NavigationStack {
            ZStack {
                CraftDotGridBackground(showGridLines: false)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 20) {
                        // Profile section
                        VStack(alignment: .leading, spacing: 14) {
                            Text("Folder Profile")
                                .font(OrigameTheme.font(size: 18, weight: .heavy))
                                .foregroundColor(OrigameTheme.ink)
                            
                            HStack(spacing: 14) {
                                Circle()
                                    .fill(OrigameTheme.surfaceGold)
                                    .frame(width: 56, height: 56)
                                    .overlay(Text("🦊").font(.system(size: 30)))
                                
                                VStack(alignment: .leading, spacing: 8) {
                                    TextField("Your Name", text: $store.kidName)
                                        .font(OrigameTheme.font(size: 16, weight: .bold))
                                        .padding(.horizontal, 12)
                                        .padding(.vertical, 8)
                                        .background(OrigameTheme.creamCanvas, in: RoundedRectangle(cornerRadius: 10, style: .continuous))
                                    
                                    Stepper("Age: \(store.kidAge)", value: $store.kidAge, in: 4...99)
                                        .font(OrigameTheme.font(size: 14, weight: .bold))
                                        .foregroundColor(OrigameTheme.inkSecondary)
                                }
                            }
                        }
                        .padding(18)
                        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(OrigameTheme.border, lineWidth: 1))
                        
                        // Scrapbook section
                        VStack(alignment: .leading, spacing: 14) {
                            HStack {
                                Text("My Scrapbook")
                                    .font(OrigameTheme.font(size: 18, weight: .heavy))
                                    .foregroundColor(OrigameTheme.ink)
                                Spacer()
                                Text("\(store.scrapbookEntries.count) Saved")
                                    .font(OrigameTheme.font(size: 12, weight: .heavy))
                                    .foregroundColor(OrigameTheme.primary)
                                    .padding(.horizontal, 10)
                                    .padding(.vertical, 4)
                                    .background(OrigameTheme.surfaceBlush, in: Capsule())
                            }
                            
                            if store.scrapbookEntries.isEmpty {
                                HStack(spacing: 12) {
                                    Image(systemName: "photo.on.rectangle.angled")
                                        .font(.system(size: 26))
                                        .foregroundColor(OrigameTheme.inkMuted)
                                    Text("Finish folding an animal and tap 'Save Scrapbook' to collect your badges here!")
                                        .font(OrigameTheme.font(size: 14, weight: .semibold))
                                        .foregroundColor(OrigameTheme.inkSecondary)
                                }
                                .padding(.vertical, 12)
                            } else {
                                ForEach(store.scrapbookEntries) { entry in
                                    let matchingProject = OrigamiEngine.mockProjects.first { $0.title == entry.projectTitle }
                                    HStack(spacing: 12) {
                                        ZStack {
                                            RoundedRectangle(cornerRadius: 12, style: .continuous)
                                                .fill(matchingProject?.cardTint ?? OrigameTheme.surfaceGold)
                                                .frame(width: 48, height: 48)
                                            OrigamiAnimalArtwork(
                                                projectTitle: entry.projectTitle,
                                                accentColor: matchingProject?.accentColor ?? OrigameTheme.secondary
                                            )
                                            .frame(width: 34, height: 34)
                                        }
                                        
                                        VStack(alignment: .leading, spacing: 2) {
                                            Text(entry.projectTitle)
                                                .font(OrigameTheme.font(size: 15, weight: .heavy))
                                                .foregroundColor(OrigameTheme.ink)
                                            Text("🎖️ \(entry.badgeName)")
                                                .font(OrigameTheme.font(size: 12, weight: .bold))
                                                .foregroundColor(OrigameTheme.inkSecondary)
                                        }
                                        
                                        Spacer()
                                        
                                        Text(entry.timeFormatted)
                                            .font(OrigameTheme.font(size: 12, weight: .bold))
                                            .foregroundColor(OrigameTheme.inkMuted)
                                    }
                                    .padding(12)
                                    .background(OrigameTheme.creamCanvas, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                                }
                            }
                        }
                        .padding(18)
                        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(OrigameTheme.border, lineWidth: 1))
                        
                        // Parents & Privacy section (App Store Kids Category ready)
                        VStack(alignment: .leading, spacing: 12) {
                            HStack(spacing: 8) {
                                Image(systemName: "lock.shield.fill")
                                    .font(.system(size: 16, weight: .bold))
                                    .foregroundColor(OrigameTheme.easyGreen)
                                Text("Parents & Privacy")
                                    .font(OrigameTheme.font(size: 18, weight: .heavy))
                                    .foregroundColor(OrigameTheme.ink)
                            }
                            
                            Text("100% Kid-Safe & Offline: Origapals has no ads, no analytics, no accounts, and sends zero data off this device. Name, stars, and scrapbook badges are stored locally only.")
                                .font(OrigameTheme.font(size: 13, weight: .semibold))
                                .foregroundColor(OrigameTheme.inkSecondary)
                                .fixedSize(horizontal: false, vertical: true)
                            
                            HStack(spacing: 10) {
                                Button {
                                    showParentalGate = true
                                } label: {
                                    Label("Parent Info", systemImage: "person.badge.shield.checkmark.fill")
                                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                                        .foregroundColor(OrigameTheme.ink)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 10)
                                        .background(OrigameTheme.surfaceMuted, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                                }
                                .buttonStyle(BouncyPillButtonStyle())
                                
                                Button(role: .destructive) {
                                    showResetConfirm = true
                                } label: {
                                    Label("Reset Progress", systemImage: "trash.fill")
                                        .font(OrigameTheme.font(size: 13, weight: .heavy))
                                        .foregroundColor(OrigameTheme.primaryDeep)
                                        .padding(.horizontal, 14)
                                        .padding(.vertical, 10)
                                        .background(OrigameTheme.surfaceBlush, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                                }
                                .buttonStyle(BouncyPillButtonStyle())
                            }
                        }
                        .padding(18)
                        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 20, style: .continuous).stroke(OrigameTheme.border, lineWidth: 1))
                    }
                    .padding(20)
                }
            }
            .navigationTitle("Kids Lab")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                        .font(OrigameTheme.font(size: 15, weight: .heavy))
                        .foregroundColor(OrigameTheme.primary)
                }
            }
            .alert("Reset All Stars & Scrapbook?", isPresented: $showResetConfirm) {
                Button("Reset Everything", role: .destructive) {
                    progressStore.resetAllData()
                }
                Button("Cancel", role: .cancel) { }
            } message: {
                Text("This clears all saved stars, scrapbook creations, and resets the profile on this device.")
            }
            .sheet(isPresented: $showParentalGate) {
                ParentalGateSheet {
                    showParentalGate = false
                    showParentsPrivacyDetails = true
                }
            }
            .sheet(isPresented: $showParentsPrivacyDetails) {
                ParentInfoSheet()
            }
        }
    }
}

// MARK: - Parental Gate (Guideline 1.3 Kids Category)

struct ParentalGateSheet: View {
    let onUnlocked: () -> Void
    @Environment(\.dismiss) private var dismiss
    @State private var leftNumber = Int.random(in: 4...9)
    @State private var rightNumber = Int.random(in: 3...9)
    @State private var answerText = ""
    @State private var showWrongHint = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                CraftDotGridBackground(showGridLines: false)
                
                VStack(spacing: 18) {
                    Circle()
                        .fill(OrigameTheme.surfaceLavender)
                        .frame(width: 64, height: 64)
                        .overlay(
                            Image(systemName: "lock.fill")
                                .font(.system(size: 26, weight: .bold))
                                .foregroundColor(OrigameTheme.indigo)
                        )
                    
                    Text("Grown-Ups Only")
                        .font(OrigameTheme.font(size: 22, weight: .heavy))
                        .foregroundColor(OrigameTheme.ink)
                    
                    Text("To continue to parent info, please solve:")
                        .font(OrigameTheme.font(size: 14, weight: .semibold))
                        .foregroundColor(OrigameTheme.inkSecondary)
                    
                    Text("What is \(leftNumber) × \(rightNumber)?")
                        .font(OrigameTheme.font(size: 26, weight: .heavy))
                        .foregroundColor(OrigameTheme.primary)
                    
                    TextField("Enter answer", text: $answerText)
                        .keyboardType(.numberPad)
                        .font(OrigameTheme.font(size: 18, weight: .heavy))
                        .multilineTextAlignment(.center)
                        .padding(12)
                        .frame(maxWidth: 180)
                        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 14, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 14, style: .continuous).stroke(OrigameTheme.border, lineWidth: 1))
                    
                    if showWrongHint {
                        Text("Not quite — try again!")
                            .font(OrigameTheme.font(size: 13, weight: .bold))
                            .foregroundColor(OrigameTheme.primaryDeep)
                    }
                    
                    Button {
                        if Int(answerText.trimmingCharacters(in: .whitespaces)) == leftNumber * rightNumber {
                            onUnlocked()
                        } else {
                            showWrongHint = true
                            answerText = ""
                        }
                    } label: {
                        Text("Continue")
                            .font(OrigameTheme.font(size: 15, weight: .heavy))
                            .foregroundColor(.white)
                            .padding(.horizontal, 36)
                            .padding(.vertical, 12)
                            .background(OrigameTheme.primary, in: Capsule())
                    }
                    .buttonStyle(BouncyPillButtonStyle())
                }
                .padding(24)
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                        .font(OrigameTheme.font(size: 15, weight: .bold))
                }
            }
        }
        .presentationDetents([.medium])
    }
}

struct ParentInfoSheet: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ZStack {
                CraftDotGridBackground(showGridLines: false)
                
                ScrollView {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Origapals Privacy & App Info")
                            .font(OrigameTheme.font(size: 20, weight: .heavy))
                            .foregroundColor(OrigameTheme.ink)
                        
                        Group {
                            infoBlock(
                                title: "Zero Data Collection",
                                body: "Origapals does not collect, store on servers, or share any personal information. There are no ads, third-party SDKs, analytics, or in-app purchases."
                            )
                            infoBlock(
                                title: "On-Device Storage Only",
                                body: "Your child's chosen display nickname, age setting, earned stars, scrapbook entries, and sound preference are stored locally on this device using standard iOS UserDefaults."
                            )
                            infoBlock(
                                title: "Voice & Sound",
                                body: "The 'Read to Me' button uses Apple's built-in on-device speech synthesizer (AVSpeechSynthesizer) and never sends audio over the network."
                            )
                            infoBlock(
                                title: "App Version",
                                body: "Origapals Kids Lab — Version 1.0 (Build 1)"
                            )
                        }
                        
                        VStack(alignment: .leading, spacing: 10) {
                            Text("Online Links")
                                .font(OrigameTheme.font(size: 15, weight: .heavy))
                                .foregroundColor(OrigameTheme.ink)
                            
                            if let privacyURL = URL(string: "https://origameprivacy.netlify.app/") {
                                Link(destination: privacyURL) {
                                    HStack {
                                        Label("Privacy Policy", systemImage: "hand.raised.fill")
                                        Spacer()
                                        Image(systemName: "arrow.up.right")
                                            .font(.system(size: 12, weight: .bold))
                                    }
                                    .font(OrigameTheme.font(size: 14, weight: .bold))
                                    .foregroundColor(OrigameTheme.primary)
                                    .padding(12)
                                    .background(OrigameTheme.surfaceBlush, in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                                }
                            }
                            
                            if let supportURL = URL(string: "https://origamesupport.netlify.app/") {
                                Link(destination: supportURL) {
                                    HStack {
                                        Label("Origapals Support", systemImage: "questionmark.circle.fill")
                                        Spacer()
                                        Image(systemName: "arrow.up.right")
                                            .font(.system(size: 12, weight: .bold))
                                    }
                                    .font(OrigameTheme.font(size: 14, weight: .bold))
                                    .foregroundColor(OrigameTheme.secondary)
                                    .padding(12)
                                    .background(Color(hex: 0xE6F6FE), in: RoundedRectangle(cornerRadius: 12, style: .continuous))
                                }
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(16)
                        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
                        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(OrigameTheme.border, lineWidth: 1))
                    }
                    .padding(20)
                }
            }
            .navigationTitle("For Parents")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("Done") { dismiss() }
                        .font(OrigameTheme.font(size: 15, weight: .heavy))
                        .foregroundColor(OrigameTheme.primary)
                }
            }
        }
    }
    
    private func infoBlock(title: String, body: String) -> some View {
        VStack(alignment: .leading, spacing: 6) {
            Text(title)
                .font(OrigameTheme.font(size: 15, weight: .heavy))
                .foregroundColor(OrigameTheme.ink)
            Text(body)
                .font(OrigameTheme.font(size: 13, weight: .semibold))
                .foregroundColor(OrigameTheme.inkSecondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(16)
        .background(OrigameTheme.surface, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
        .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).stroke(OrigameTheme.border, lineWidth: 1))
    }
}

// MARK: - Helpers

private struct WidthPreferenceKey: PreferenceKey {
    static let defaultValue: CGFloat = 0
    static func reduce(value: inout CGFloat, nextValue: () -> CGFloat) {
        value = nextValue()
    }
}

private extension View {
    @ViewBuilder
    func hiddenOnCompact(_ sizeClass: UserInterfaceSizeClass?) -> some View {
        if sizeClass == .compact {
            EmptyView()
        } else {
            self
        }
    }
}

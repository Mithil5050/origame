import AVFoundation
import AudioToolbox
import Observation

@Observable
@MainActor
final class SoundManager {
    static let shared = SoundManager()
    
    var isMuted: Bool {
        didSet {
            UserDefaults.standard.set(isMuted, forKey: "origame.isMuted")
            if isMuted {
                stopSpeaking()
            }
        }
    }
    
    private var players: [AVAudioPlayer] = []
    private var soundURL: URL?
    private var systemSoundID: SystemSoundID = 0
    private let synthesizer = AVSpeechSynthesizer()
    
    private init() {
        self.isMuted = UserDefaults.standard.bool(forKey: "origame.isMuted")
        
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
        
        if let url = findAudioFileURL() {
            self.soundURL = url
            AudioServicesCreateSystemSoundID(url as CFURL, &systemSoundID)
            
            if let player = try? AVAudioPlayer(contentsOf: url) {
                player.volume = 1.0
                player.prepareToPlay()
                players.append(player)
            }
        }
    }
    
    func toggleMute() {
        isMuted.toggle()
    }
    
    func playFoldSound() {
        guard !isMuted else { return }
        if let url = soundURL {
            if let availablePlayer = players.first(where: { !$0.isPlaying }) {
                availablePlayer.play()
            } else if let newPlayer = try? AVAudioPlayer(contentsOf: url) {
                newPlayer.volume = 1.0
                newPlayer.prepareToPlay()
                newPlayer.play()
                players.append(newPlayer)
            } else if systemSoundID != 0 {
                AudioServicesPlaySystemSound(systemSoundID)
            }
        } else {
            AudioServicesPlaySystemSound(1104)
        }
    }
    
    func playPopSound() {
        guard !isMuted else { return }
        AudioServicesPlaySystemSound(1104)
    }
    
    func playCelebrationSound() {
        guard !isMuted else { return }
        AudioServicesPlaySystemSound(1025)
    }
    
    func speak(_ text: String) {
        guard !isMuted else { return }
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
        let utterance = AVSpeechUtterance(string: text)
        utterance.rate = AVSpeechUtteranceDefaultSpeechRate * 0.92
        utterance.pitchMultiplier = 1.12
        utterance.voice = AVSpeechSynthesisVoice(language: "en-US")
        synthesizer.speak(utterance)
    }
    
    func stopSpeaking() {
        if synthesizer.isSpeaking {
            synthesizer.stopSpeaking(at: .immediate)
        }
    }
    
    // MARK: - Audio File Lookup
    
    private func findAudioFileURL() -> URL? {
        let extensions = ["mp3", "wav", "m4a", "caf", "aiff"]
        
        for ext in extensions {
            if let url = Bundle.main.url(forResource: "paper_fold", withExtension: ext) {
                return url
            }
        }
        
        for ext in extensions {
            if let url = Bundle.main.url(forResource: "paper_fold", withExtension: ext, subdirectory: "Resources") {
                return url
            }
        }
        
        if let enumerator = FileManager.default.enumerator(at: Bundle.main.bundleURL, includingPropertiesForKeys: nil) {
            for case let fileURL as URL in enumerator {
                if fileURL.lastPathComponent.hasPrefix("paper_fold") { return fileURL }
            }
        }
        
        let rootPath = URL(fileURLWithPath: FileManager.default.currentDirectoryPath)
        if rootPath != Bundle.main.bundleURL {
            if let enumerator = FileManager.default.enumerator(at: rootPath, includingPropertiesForKeys: nil) {
                for case let fileURL as URL in enumerator {
                    if fileURL.lastPathComponent.hasPrefix("paper_fold") { return fileURL }
                }
            }
        }
        
        return nil
    }
}

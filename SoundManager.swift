import AVFoundation
import AudioToolbox
import Observation
import UIKit

@Observable
@MainActor
final class SoundManager {
    static let shared = SoundManager()
    
    var isMuted: Bool {
        didSet {
            UserDefaults.standard.set(isMuted, forKey: "origame.isMuted")
            if isMuted {
                foldPlayer?.stop()
                stopSpeaking()
            }
        }
    }
    
    private var foldPlayer: AVAudioPlayer?
    private let synthesizer = AVSpeechSynthesizer()
    
    private init() {
        self.isMuted = UserDefaults.standard.bool(forKey: "origame.isMuted")
        
        try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .default, options: [.mixWithOthers])
        try? AVAudioSession.sharedInstance().setActive(true)
        
        if let asset = NSDataAsset(name: "PaperFold"),
           let player = try? AVAudioPlayer(data: asset.data, fileTypeHint: AVFileType.mp3.rawValue) {
            player.prepareToPlay()
            foldPlayer = player
        }
    }
    
    func toggleMute() {
        isMuted.toggle()
    }
    
    func playFoldSound() {
        guard !isMuted else { return }
        if let foldPlayer {
            foldPlayer.currentTime = 0
            if foldPlayer.play() { return }
        }
        AudioServicesPlaySystemSound(1104)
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
    
}

import AppKit
import AVFoundation

/// Plays the short success chime whenever a prompt is copied to the clipboard.
enum CopySound {
    private static var player: AVAudioPlayer?

    static func play() {
        guard let url = soundURL else { return }
        do {
            player = try AVAudioPlayer(contentsOf: url)
            player?.prepareToPlay()
            player?.play()
        } catch {
            // Fallback to NSSound if AVAudioPlayer fails (e.g. codec issue).
            if let sound = NSSound(contentsOf: url, byReference: false) {
                sound.play()
            }
        }
    }

    private static var soundURL: URL? {
        if let url = Bundle.main.url(forResource: "success", withExtension: "mp3") {
            return url
        }

        // SwiftPM's generated accessor traps if the bundle is missing.
        let bundleName = "QuickTextApp_QuickTextApp"
        let bundleURL = Bundle.main.url(forResource: bundleName, withExtension: "bundle")
            ?? Bundle.main.bundleURL.appendingPathComponent("\(bundleName).bundle")
        return Bundle(url: bundleURL)?.url(forResource: "success", withExtension: "mp3")
    }
}

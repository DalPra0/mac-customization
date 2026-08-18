import Cocoa

let flagPath = "/tmp/sketchybar_popup_open"
let popupZoneHeight: CGFloat = 220

Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { _ in
    guard let screen = NSScreen.main else { return }
    let mouse = NSEvent.mouseLocation
    let distFromTop = screen.frame.maxY - mouse.y
    
    // Dispara o fechamento SOMENTE se um popup estiver realmente aberto e o mouse saiu da zona
    if distFromTop > popupZoneHeight && FileManager.default.fileExists(atPath: flagPath) {
        try? FileManager.default.removeItem(atPath: flagPath)
        let task = Process()
        task.launchPath = "/opt/homebrew/bin/sketchybar"
        task.arguments = [
            "--set", "front_app", "popup.drawing=off",
            "--set", "ollama", "popup.drawing=off",
            "--set", "git", "popup.drawing=off",
            "--set", "battery", "popup.drawing=off",
            "--set", "network", "popup.drawing=off",
            "--set", "volume", "popup.drawing=off",
            "--set", "media.title", "popup.drawing=off"
        ]
        task.launch()
    }
}

RunLoop.main.run()

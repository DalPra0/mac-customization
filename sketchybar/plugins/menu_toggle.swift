import Cocoa

var wasInPopupZone = false
let popupZoneHeight: CGFloat = 220

Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { _ in
    guard let screen = NSScreen.main else { return }
    let mouse = NSEvent.mouseLocation
    let distFromTop = screen.frame.maxY - mouse.y
    
    // Auto-dismiss all open popups instantly when cursor moves down out of popup zone
    if distFromTop <= popupZoneHeight {
        wasInPopupZone = true
    } else if wasInPopupZone {
        wasInPopupZone = false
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

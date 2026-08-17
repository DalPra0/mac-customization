import Cocoa

var isHidden = false
var wasInPopupZone = false
let triggerHeight: CGFloat = 10
let restoreHeight: CGFloat = 50
let popupZoneHeight: CGFloat = 220

Timer.scheduledTimer(withTimeInterval: 0.08, repeats: true) { _ in
    guard let screen = NSScreen.main else { return }
    let mouse = NSEvent.mouseLocation
    let distFromTop = screen.frame.maxY - mouse.y
    
    // 1. Auto-hide SketchyBar when mouse touches top 10px (native macOS menu bar)
    if distFromTop <= triggerHeight && !isHidden {
        isHidden = true
        let task = Process()
        task.launchPath = "/opt/homebrew/bin/sketchybar"
        task.arguments = ["--bar", "hidden=on"]
        task.launch()
    } else if distFromTop > restoreHeight && isHidden {
        isHidden = false
        let task = Process()
        task.launchPath = "/opt/homebrew/bin/sketchybar"
        task.arguments = ["--bar", "hidden=off"]
        task.launch()
    }
    
    // 2. Auto-dismiss all popups instantly when cursor moves down out of popup zone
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

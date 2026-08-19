import Cocoa

let flagPath = "/tmp/sketchybar_popup_open"
let triggerHeight: CGFloat = 8
let restoreHeight: CGFloat = 45
let popupZoneHeight: CGFloat = 220
var isHidden = false

Timer.scheduledTimer(withTimeInterval: 0.05, repeats: true) { _ in
    guard let screen = NSScreen.main else { return }
    let mouse = NSEvent.mouseLocation
    let distFromTop = screen.frame.maxY - mouse.y
    
    // 1. Quando o mouse sobe até o topo extremo (área do menu nativo da Apple)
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
    
    // 2. Fecha popups quando o cursor desce da barra (se houver algum aberto)
    if distFromTop > popupZoneHeight && FileManager.default.fileExists(atPath: flagPath) {
        try? FileManager.default.removeItem(atPath: flagPath)
        let task = Process()
        task.launchPath = "/opt/homebrew/bin/sketchybar"
        task.arguments = [
            "--set", "front_app", "popup.drawing=off",
            "--set", "ollama", "popup.drawing=off",
            "--set", "git", "popup.drawing=off",
            "--set", "stats", "popup.drawing=off",
            "--set", "battery", "popup.drawing=off",
            "--set", "network", "popup.drawing=off",
            "--set", "volume", "popup.drawing=off",
            "--set", "media.title", "popup.drawing=off"
        ]
        task.launch()
    }
}

RunLoop.main.run()

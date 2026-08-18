import Cocoa

guard CommandLine.arguments.count > 1, let num = Int(CommandLine.arguments[1]) else { exit(1) }

var keyCode: CGKeyCode = 18
switch num {
case 1: keyCode = 18
case 2: keyCode = 19
case 3: keyCode = 20
case 4: keyCode = 21
case 5: keyCode = 23
default: keyCode = 18
}

let src = CGEventSource(stateID: .hidSystemState)
if let down = CGEvent(keyboardEventSource: src, virtualKey: keyCode, keyDown: true),
   let up = CGEvent(keyboardEventSource: src, virtualKey: keyCode, keyDown: false) {
    down.flags = .maskControl
    up.flags = .maskControl
    down.post(tap: .cghidEventTap)
    up.post(tap: .cghidEventTap)
}

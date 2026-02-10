import SwiftUI

@main
struct KeepAwakeApp: App {
    @State private var power = PowerManager()

    var body: some Scene {
        MenuBarExtra {
            Button(power.isEnabled ? "Disable KeepAwake" : "Enable KeepAwake") {
                power.toggle()
            }
            .keyboardShortcut("k")
            Divider()
            Button("Quit") {
                NSApplication.shared.terminate(nil)
            }
            .keyboardShortcut("q")
        } label: {
            Image(systemName: power.isEnabled ? "eye" : "eye.slash")
        }
    }
}

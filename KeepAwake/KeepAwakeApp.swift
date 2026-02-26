import SwiftUI
import ServiceManagement

@main
struct KeepAwakeApp: App {
    @State private var power = PowerManager()
    @State private var launchAtLogin = SMAppService.mainApp.status == .enabled

    var body: some Scene {
        MenuBarExtra {
            Button(power.isEnabled ? "Disable KeepAwake" : "Enable KeepAwake") {
                power.toggle()
            }
            .keyboardShortcut("k")
            Divider()
            Toggle("Launch at Login", isOn: $launchAtLogin)
                .onChange(of: launchAtLogin) { _, newValue in
                    do {
                        if newValue {
                            try SMAppService.mainApp.register()
                        } else {
                            try SMAppService.mainApp.unregister()
                        }
                    } catch {
                        launchAtLogin = SMAppService.mainApp.status == .enabled
                    }
                }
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

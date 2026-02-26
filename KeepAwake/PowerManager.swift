import Foundation
import IOKit.pwr_mgt

@Observable
final class PowerManager {
    private(set) var isEnabled = false
    private var assertionID: IOPMAssertionID = 0

    init() {
        enable()
    }

    func toggle() {
        if isEnabled { disable() } else { enable() }
    }

    func enable() {
        guard !isEnabled else { return }
        let result = IOPMAssertionCreateWithName(
            kIOPMAssertionTypePreventUserIdleDisplaySleep as CFString,
            IOPMAssertionLevel(kIOPMAssertionLevelOn),
            "KeepAwake is preventing display sleep" as CFString,
            &assertionID
        )
        if result == kIOReturnSuccess {
            isEnabled = true
        }
    }

    func disable() {
        guard isEnabled else { return }
        IOPMAssertionRelease(assertionID)
        assertionID = 0
        isEnabled = false
    }

    deinit {
        disable()
    }
}

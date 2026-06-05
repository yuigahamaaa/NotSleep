import Foundation
import IOKit.pwr_mgt

final class SleepManager {
    private(set) var isActive = false
    private var assertionIDs: [IOPMAssertionID] = []
    private var caffeinateProcess: Process?

    func start() {
        guard !isActive else { return }

        let assertions: [(String, String)] = [
            (kIOPMAssertionTypePreventUserIdleDisplaySleep, "NotSleep: keep display on"),
            (kIOPMAssertionTypePreventUserIdleSystemSleep, "NotSleep: prevent idle sleep"),
            (kIOPMAssertionTypePreventSystemSleep, "NotSleep: prevent system sleep"),
        ]

        for (type, reason) in assertions {
            var id: IOPMAssertionID = 0
            let result = IOPMAssertionCreateWithName(
                type as CFString,
                IOPMAssertionLevel(kIOPMAssertionLevelOn),
                reason as CFString,
                &id
            )
            if result == kIOReturnSuccess {
                assertionIDs.append(id)
            }
        }

        guard !assertionIDs.isEmpty else { return }

        isActive = true
        startCaffeinate()
    }

    func stop() {
        guard isActive else { return }
        for id in assertionIDs {
            IOPMAssertionRelease(id)
        }
        assertionIDs = []
        stopCaffeinate()
        isActive = false
    }

    func toggle() {
        isActive ? stop() : start()
    }

    private func startCaffeinate() {
        stopCaffeinate()
        let p = Process()
        p.executableURL = URL(fileURLWithPath: "/usr/bin/caffeinate")
        p.arguments = ["-d", "-s", "-i", "-w", String(ProcessInfo.processInfo.processIdentifier)]
        try? p.run()
        caffeinateProcess = p
    }

    private func stopCaffeinate() {
        caffeinateProcess?.terminate()
        caffeinateProcess = nil
    }
}
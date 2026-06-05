import AppKit

final class AppDelegate: NSObject, NSApplicationDelegate {
    private var statusItem: NSStatusItem!
    private let sleepManager = SleepManager()

    func applicationDidFinishLaunching(_ notification: Notification) {
        statusItem = NSStatusBar.system.statusItem(withLength: NSStatusItem.variableLength)
        let menu = NSMenu()
        let toggleItem = NSMenuItem(title: "Keep Awake", action: #selector(toggleSleep), keyEquivalent: "")
        toggleItem.target = self
        menu.addItem(toggleItem)
        menu.addItem(.separator())
        let quitItem = NSMenuItem(title: "Quit NotSleep", action: #selector(quitApp), keyEquivalent: "q")
        quitItem.target = self
        menu.addItem(quitItem)
        statusItem.menu = menu
        updateUI()
    }

    func applicationWillTerminate(_ notification: Notification) {
        sleepManager.stop()
    }

    @objc private func toggleSleep() {
        sleepManager.toggle()
        updateUI()
    }

    @objc private func quitApp() {
        sleepManager.stop()
        NSApp.terminate(nil)
    }

    private func updateUI() {
        guard let button = statusItem.button else { return }
        button.image = sleepManager.isActive ? drawBoltIcon() : drawMoonIcon()
        button.title = ""
        statusItem.menu?.items.first?.state = sleepManager.isActive ? .on : .off
    }

    private func drawMoonIcon() -> NSImage {
        let size = NSSize(width: 24, height: 24)
        let image = NSImage(size: size, flipped: false) { rect in
            NSColor.white.setFill()
            let path = NSBezierPath()
            path.appendArc(withCenter: NSPoint(x: 13, y: 12), radius: 9, startAngle: 40, endAngle: 320, clockwise: true)
            path.appendArc(withCenter: NSPoint(x: 18, y: 12), radius: 7, startAngle: 210, endAngle: 150, clockwise: false)
            path.close()
            path.lineWidth = 1.0
            path.fill()
            return true
        }
        image.isTemplate = true
        return image
    }

    private func drawBoltIcon() -> NSImage {
        let size = NSSize(width: 24, height: 24)
        let image = NSImage(size: size, flipped: false) { rect in
            let path = NSBezierPath()
            path.move(to: NSPoint(x: 14, y: 23))
            path.line(to: NSPoint(x: 7, y: 13))
            path.line(to: NSPoint(x: 11, y: 13))
            path.line(to: NSPoint(x: 10, y: 1))
            path.line(to: NSPoint(x: 17, y: 11))
            path.line(to: NSPoint(x: 13, y: 11))
            path.line(to: NSPoint(x: 14, y: 23))
            path.close()
            NSColor.white.setFill()
            path.fill()
            return true
        }
        image.isTemplate = true
        return image
    }
}
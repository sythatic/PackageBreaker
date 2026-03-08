import SwiftUI

@main
struct PackageBreakerApp: App {
	var body: some Scene {
		WindowGroup {
			ContentView()
		}
		.windowResizability(.contentSize)
		.commands {
			
			// Replace About menu item
			CommandGroup(replacing: .appInfo) {
				Button("About Package Breaker") {
					showAboutWindow()
				}
			}
		}
	}
	
	private func showAboutWindow() {
		let aboutWindow = NSWindow(
			contentRect: NSRect(x: 0, y: 0, width: 600, height: 550),
			styleMask: [.titled, .closable],
			backing: .buffered,
			defer: false
		)
		
		aboutWindow.title = "About Package Breaker"
		aboutWindow.contentView = NSHostingView(rootView: AboutView())
		aboutWindow.center()
		aboutWindow.isReleasedWhenClosed = false
		aboutWindow.makeKeyAndOrderFront(nil)
		
		// Bring window to front
		NSApp.activate(ignoringOtherApps: true)
	}
}

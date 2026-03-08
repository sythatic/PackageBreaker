import SwiftUI
import AppKit

struct AboutView: View {
	
	// MARK: - Computed Properties for Dynamic App Info
	
	private var appName: String {
		Bundle.main.object(forInfoDictionaryKey: "CFBundleDisplayName") as? String
			?? Bundle.main.object(forInfoDictionaryKey: "CFBundleName") as? String
			?? "Package Breaker"
	}
	
	private var appVersion: String {
		Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String
			?? "N/A"
	}
	
	private var buildNumber: String {
		Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String
			?? "N/A"
	}
	
	// MARK: - Body
	
	var body: some View {
		VStack(spacing: 0) {
			// App Info Section
			VStack(spacing: 20) {
				// App Icon and Version Info
				HStack(spacing: 20) {
					Image("AppLogo")
						.resizable()
						.frame(width: 128, height: 128)
						.shadow(color: .black.opacity(0.1), radius: 5, x: 0, y: 2)
					
					VStack(alignment: .leading, spacing: 6) {
						Text(appName)
							.font(.system(size: 24, weight: .semibold))
						
						Text("Version \(appVersion) (\(buildNumber))")
							.font(.system(size: 14))
							.foregroundColor(.secondary)
						
						Text("Expand macOS Installer Packages")
							.font(.system(size: 13))
							.foregroundColor(.secondary)
					}
					
					Spacer()
					
					// Kirika Branding
					VStack(spacing: 6) {
						Image(systemName: "rainbow")
							.symbolRenderingMode(.multicolor)
							.font(.system(size: 64))
						Text("Kirika.io")
							.font(.system(size: 16, weight: .medium))
							.foregroundColor(.secondary)
					}
				}
				.padding(24)
			}
			
			Divider()
			
			// Information Section
			ScrollView {
				VStack(alignment: .leading, spacing: 20) {
					// About Section
					VStack(alignment: .leading, spacing: 8) {
						Text("About")
							.font(.headline)
							.foregroundColor(.secondary)
						
						Text("Expand macOS installer packages")
							.font(.system(size: 13))
							.foregroundColor(.primary)
							.fixedSize(horizontal: false, vertical: true)
					}
					
					Divider()
					
										VStack(alignment: .leading, spacing: 10) {
											Text("Supported Formats")
												.font(.headline)
												.foregroundColor(.secondary)
											
											VStack(alignment: .leading, spacing: 8) {
												FeatureRow(icon: "shippingbox", text: ".pkg")
												FeatureRow(icon: "shippingbox", text: ".mpkg")
											}
										}
					
					/*Divider()
					
					// Links Section
										VStack(alignment: .leading, spacing: 10) {
											Text("Resources")
												.font(.headline)
												.foregroundColor(.secondary)
											
											VStack(spacing: 6) {
												LinkButton(
													title: "Documentation",
													url: ""
												)
											}
										}
					*/
					Spacer(minLength: 20)
					
					// Copyright
					Text("© 2026 Kirika.io • Made with 􀊵 for power users")
						.font(.system(size: 11))
						.foregroundColor(.secondary)
						.frame(maxWidth: .infinity, alignment: .center)
						.padding(.bottom, 16)
				}
				.padding(24)
			}
		}
		.frame(width: 500, height: 600)
	}
}

// MARK: - Supporting Views

struct FeatureRow: View {
	let icon: String
	let text: String
	
	var body: some View {
		HStack(alignment: .top, spacing: 10) {
			Image(systemName: icon)
				.foregroundColor(.accentColor)
				.frame(width: 20)
				.font(.system(size: 12))
			Text(text)
				.font(.system(size: 13))
				.foregroundColor(.primary)
		}
	}
}

struct LinkButton: View {
	let title: String
	let url: String
	
	var body: some View {
		Button(action: {
			if let url = URL(string: url) {
				NSWorkspace.shared.open(url)
			}
		}) {
			HStack {
				Text(title)
					.font(.system(size: 13))
				Spacer()
				Image(systemName: "arrow.up.right.square")
					.font(.system(size: 12))
			}
			.padding(.horizontal, 12)
			.padding(.vertical, 6)
		}
		.contentShape(Rectangle())
	}
}

// MARK: - Preview

#Preview {
	AboutView()
}

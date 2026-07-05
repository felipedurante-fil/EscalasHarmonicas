import SwiftUI
import AppKit

@main
struct EscalasHarmonicasApp: App {
    @NSApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate

    var body: some Scene {
        WindowGroup("Escalas & Harmonia") {
            ContentView()
        }
        .commands {
            CommandGroup(replacing: .appInfo) {
                Button("Sobre o Escalas & Harmonia") {
                    showAboutPanel()
                }
            }
        }
    }
}

/// O executável carrega o próprio ícone via `Bundle.module`, já que builds do
/// Swift Package Manager não têm um bundle .app/Info.plist para resolver isso
/// automaticamente (nem no Dock, nem na janela "Sobre").
private func loadAppIcon() -> NSImage? {
    guard let iconURL = Bundle.module.url(forResource: "AppIcon", withExtension: "icns") else { return nil }
    return NSImage(contentsOf: iconURL)
}

private func showAboutPanel() {
    var options: [NSApplication.AboutPanelOptionKey: Any] = [
        .credits: NSAttributedString(
            string: "Feito via vibecoding no Claude e revisado por Felipe Durante",
            attributes: [
                .font: NSFont.systemFont(ofSize: 11),
                .foregroundColor: NSColor.secondaryLabelColor
            ]
        )
    ]
    if let icon = loadAppIcon() {
        options[.applicationIcon] = icon
    }
    NSApp.orderFrontStandardAboutPanel(options: options)
}

/// Executáveis gerados pelo Swift Package Manager (sem um bundle .app completo)
/// nascem com a política de ativação `.prohibited`, o que os deixa fora da Dock
/// e sem menu bar. Forçamos `.regular` para o app se comportar como um app normal.
final class AppDelegate: NSObject, NSApplicationDelegate {
    func applicationDidFinishLaunching(_ notification: Notification) {
        NSApp.setActivationPolicy(.regular)
        NSApp.activate(ignoringOtherApps: true)
        NSApp.applicationIconImage = loadAppIcon()
    }
}

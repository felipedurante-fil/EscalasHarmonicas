import SwiftUI
import AppKit

/// Tonalidade aplicada sobre a cor base de um grau: justa/tônica ficam com a
/// cor "pura", qualidades maiores/aumentadas ficam mais escuras, e
/// menores/diminutas, mais claras.
enum ColorShade {
    case base, darker, lighter

    func apply(to color: Color) -> Color {
        switch self {
        case .base: return color
        case .darker: return color.adjustedBrightness(by: -0.2)
        case .lighter: return color.adjustedBrightness(by: 0.25)
        }
    }
}

extension Color {
    func adjustedBrightness(by delta: CGFloat) -> Color {
        let nsColor = NSColor(self).usingColorSpace(.deviceRGB) ?? NSColor(self)
        var hue: CGFloat = 0
        var saturation: CGFloat = 0
        var brightness: CGFloat = 0
        var alpha: CGFloat = 0
        nsColor.getHue(&hue, saturation: &saturation, brightness: &brightness, alpha: &alpha)
        let newBrightness = min(max(brightness + delta, 0), 1)
        return Color(hue: Double(hue), saturation: Double(saturation), brightness: Double(newBrightness), opacity: Double(alpha))
    }
}

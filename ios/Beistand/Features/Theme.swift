import SwiftUI
import UIKit

/// The look: a native iOS app in the Avelios palette.
/// Navy carries the primary actions, teal is the accent, red stays red for help.
/// Every fill that carries white text keeps at least 4.5:1 contrast (WCAG AA).
enum Theme {
    /// Avelios navy #002666: primary buttons and tint (white text ≈ 14:1).
    static let navy = Color(hex: 0x002666)
    /// Avelios deep navy #001233.
    static let deepNavy = Color(hex: 0x001233)
    /// Avelios blue #2B5FDC: secondary buttons (white text ≈ 5.8:1).
    static let blue = Color(hex: 0x2B5FDC)
    /// Avelios teal #00F8C2: accents only, never under white text.
    static let teal = Color(hex: 0x00F8C2)
    /// Avelios light blue #91BDFF.
    static let sky = Color(hex: 0x91BDFF)

    /// Grouped background: Avelios grey in light mode, deep navy in dark mode.
    static let background = Color(light: 0xF2F2F2, dark: 0x000B1F)
    /// Cards on the background.
    static let card = Color(light: 0xFFFFFF, dark: 0x0B1D45)
    /// Main text: navy in light mode, white in dark mode.
    static let ink = Color(light: 0x001233, dark: 0xFFFFFF)
    /// Accent for icons and highlights that must read in both modes.
    static let accent = Color(light: 0x002666, dark: 0x00F8C2)
    /// A soft tint behind accent icons.
    static let accentSoft = Color(light: 0xE5F0FF, dark: 0x12305F)

    static let corner: CGFloat = 22
}

extension Color {
    init(hex: UInt32) {
        self.init(red: Double((hex >> 16) & 0xFF) / 255, green: Double((hex >> 8) & 0xFF) / 255, blue: Double(hex & 0xFF) / 255)
    }

    init(light: UInt32, dark: UInt32) {
        self.init(uiColor: UIColor { trait in
            let h = trait.userInterfaceStyle == .dark ? dark : light
            return UIColor(red: CGFloat((h >> 16) & 0xFF) / 255, green: CGFloat((h >> 8) & 0xFF) / 255,
                           blue: CGFloat(h & 0xFF) / 255, alpha: 1)
        })
    }
}

/// A white (or dark navy) rounded card, the building block of every screen.
struct Card<Content: View>: View {
    @ViewBuilder let content: Content
    var body: some View {
        content
            .padding(18)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Theme.card, in: RoundedRectangle(cornerRadius: Theme.corner, style: .continuous))
    }
}

/// A round tinted icon, as in Apple's own apps (Health, Settings).
struct IconChip: View {
    let systemImage: String
    var tint: Color = Theme.accent
    var background: Color = Theme.accentSoft
    var size: CGFloat = 44
    var body: some View {
        Image(systemName: systemImage)
            .font(.system(size: size * 0.45, weight: .semibold))
            .foregroundStyle(tint)
            .frame(width: size, height: size)
            .background(background, in: Circle())
            .accessibilityHidden(true)
    }
}

/// Buttons sink slightly when pressed, like system buttons.
struct PressableStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .opacity(configuration.isPressed ? 0.92 : 1)
            .animation(.spring(duration: 0.25), value: configuration.isPressed)
    }
}

extension View {
    /// A text field as a white rounded card, as in Apple's sign-up screens.
    func fieldStyle() -> some View {
        padding(.horizontal, 18).padding(.vertical, 16)
            .background(Theme.card, in: RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay(RoundedRectangle(cornerRadius: 16, style: .continuous).strokeBorder(Color.primary.opacity(0.08)))
    }
}

import SwiftUI

enum AppTheme {
    static let green = Color(red: 11 / 255, green: 107 / 255, blue: 71 / 255)
    static let darkGreen = Color(red: 7 / 255, green: 76 / 255, blue: 52 / 255)
    static let softGreen = Color(red: 231 / 255, green: 243 / 255, blue: 237 / 255)
    static let orange = Color(red: 244 / 255, green: 122 / 255, blue: 42 / 255)
    static let softOrange = Color(red: 255 / 255, green: 238 / 255, blue: 227 / 255)
    static let background = Color(red: 245 / 255, green: 247 / 255, blue: 244 / 255)
    static let primaryText = Color(red: 23 / 255, green: 34 / 255, blue: 29 / 255)
    static let secondaryText = Color(red: 102 / 255, green: 115 / 255, blue: 109 / 255)
    static let border = Color(red: 226 / 255, green: 232 / 255, blue: 228 / 255)
}

extension LinearGradient {
    static let brand = LinearGradient(
        colors: [AppTheme.darkGreen, AppTheme.green],
        startPoint: .topLeading,
        endPoint: .bottomTrailing
    )
}

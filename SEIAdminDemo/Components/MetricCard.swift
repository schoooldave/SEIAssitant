import SwiftUI

struct MetricCard: View {
    let title: String
    let value: String
    let symbol: String
    var accent: Color = AppTheme.green
    var tint: Color = AppTheme.softGreen

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Image(systemName: symbol)
                .font(.system(size: 18, weight: .semibold))
                .foregroundStyle(accent)
                .frame(width: 38, height: 38)
                .background(tint)
                .clipShape(Circle())

            Spacer(minLength: 20)

            Text(value)
                .font(.system(size: 21, weight: .bold, design: .rounded))
                .foregroundStyle(AppTheme.primaryText)
                .lineLimit(1)
                .minimumScaleFactor(0.8)

            Text(title)
                .font(.subheadline)
                .foregroundStyle(AppTheme.secondaryText)
                .padding(.top, 4)
        }
        .padding(16)
        .frame(maxWidth: .infinity, minHeight: 146, alignment: .leading)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 18, style: .continuous)
                .stroke(AppTheme.border, lineWidth: 1)
        }
    }
}

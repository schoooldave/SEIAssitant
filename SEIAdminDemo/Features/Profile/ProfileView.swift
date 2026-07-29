import SwiftUI

struct ProfileView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    profileHeader
                    sectionTitle("管理员能力")
                        .padding(.top, 28)

                    NavigationLink {
                        AdminDashboardView()
                    } label: {
                        adminEntry
                    }
                    .buttonStyle(.plain)
                    .padding(.top, 12)

                    sectionTitle("工作服务")
                        .padding(.top, 28)

                    SurfaceCard {
                        VStack(spacing: 0) {
                            menuRow(
                                symbol: "storefront",
                                title: "我的门店",
                                subtitle: "查看负责门店与拜访计划"
                            )
                            Divider().padding(.leading, 46)
                            menuRow(
                                symbol: "checklist",
                                title: "巡店记录",
                                subtitle: "查看历史巡检与识别结果"
                            )
                            Divider().padding(.leading, 46)
                            menuRow(
                                symbol: "chart.bar",
                                title: "数据报告",
                                subtitle: "查看团队执行与质量趋势"
                            )
                        }
                    }
                    .padding(.top, 12)
                }
                .padding(.horizontal, 20)
                .padding(.bottom, 32)
            }
            .background(AppTheme.background)
            .navigationTitle("我的")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button(action: {}) {
                        Image(systemName: "gearshape")
                            .foregroundStyle(AppTheme.primaryText)
                    }
                    .accessibilityLabel("设置")
                }
            }
        }
        .tint(AppTheme.green)
    }

    private var profileHeader: some View {
        HStack(spacing: 16) {
            Text("D")
                .font(.title2.bold())
                .foregroundStyle(.white)
                .frame(width: 58, height: 58)
                .background(.white.opacity(0.16))
                .clipShape(Circle())
                .overlay { Circle().stroke(.white.opacity(0.35)) }

            VStack(alignment: .leading, spacing: 5) {
                Text("David")
                    .font(.title2.bold())
                    .foregroundStyle(.white)
                Text("华东区域 · 销售运营管理员")
                    .font(.subheadline)
                    .foregroundStyle(Color(red: 215 / 255, green: 235 / 255, blue: 225 / 255))
            }

            Spacer()
            Image(systemName: "checkmark.shield")
                .font(.title3)
                .foregroundStyle(.white)
        }
        .padding(22)
        .background(LinearGradient.brand)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var adminEntry: some View {
        SurfaceCard {
            HStack(spacing: 15) {
                Image(systemName: "chart.line.uptrend.xyaxis")
                    .font(.title3.weight(.semibold))
                    .foregroundStyle(AppTheme.green)
                    .frame(width: 52, height: 52)
                    .background(AppTheme.softGreen)
                    .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))

                VStack(alignment: .leading, spacing: 6) {
                    HStack(spacing: 8) {
                        Text("AI数据中心")
                            .font(.headline)
                            .foregroundStyle(AppTheme.primaryText)
                        Text("管理员")
                            .font(.caption2.bold())
                            .foregroundStyle(AppTheme.orange)
                            .padding(.horizontal, 8)
                            .padding(.vertical, 4)
                            .background(AppTheme.softOrange)
                            .clipShape(Capsule())
                    }
                    Text("管理训练数据与模型能力")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondaryText)
                }

                Spacer()
                Image(systemName: "chevron.right")
                    .font(.subheadline.bold())
                    .foregroundStyle(AppTheme.green)
            }
        }
    }

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .foregroundStyle(AppTheme.primaryText)
    }

    private func menuRow(symbol: String, title: String, subtitle: String) -> some View {
        HStack(spacing: 14) {
            Image(systemName: symbol)
                .foregroundStyle(AppTheme.green)
                .frame(width: 30)
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppTheme.primaryText)
                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(AppTheme.secondaryText)
            }
            Spacer()
            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(AppTheme.secondaryText)
        }
        .padding(.vertical, 13)
    }
}

import SwiftUI

struct AdminDashboardView: View {
    var body: some View {
        ScrollView {
            LazyVStack(alignment: .leading, spacing: 0) {
                modelHero

                HStack {
                    Text("数据概览").font(.title3.bold())
                    Spacer()
                    Text("今日")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(AppTheme.green)
                }
                .padding(.top, 26)

                LazyVGrid(
                    columns: [
                        GridItem(.flexible(), spacing: 12),
                        GridItem(.flexible(), spacing: 12)
                    ],
                    spacing: 12
                ) {
                    MetricCard(title: "今日采集", value: "126 张", symbol: "camera")
                    MetricCard(
                        title: "待标注",
                        value: "42 张",
                        symbol: "pencil.and.outline",
                        accent: AppTheme.orange,
                        tint: AppTheme.softOrange
                    )
                    MetricCard(title: "SKU 覆盖", value: "18 个", symbol: "shippingbox")
                    MetricCard(title: "有效样本", value: "1,280", symbol: "photo.stack")
                }
                .padding(.top, 12)

                HStack {
                    Text("采集任务").font(.title3.bold())
                    Spacer()
                    Button("全部任务", action: {})
                        .font(.subheadline.weight(.semibold))
                }
                .padding(.top, 28)

                collectionTask
                    .padding(.top, 8)

                NavigationLink {
                    CreateCollectionTaskView()
                } label: {
                    Label("开始采集数据", systemImage: "camera.badge.ellipsis")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .background(AppTheme.green)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .buttonStyle(.plain)
                .padding(.top, 24)

                Button(action: {}) {
                    Label("查看图片库", systemImage: "photo.on.rectangle.angled")
                        .font(.headline)
                        .foregroundStyle(AppTheme.green)
                        .frame(maxWidth: .infinity, minHeight: 52)
                        .overlay {
                            RoundedRectangle(cornerRadius: 16, style: .continuous)
                                .stroke(AppTheme.green.opacity(0.35))
                        }
                }
                .padding(.top, 12)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
        }
        .background(AppTheme.background)
        .navigationTitle("AI数据中心")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .topBarTrailing) {
                Button(action: {}) {
                    Image(systemName: "bell")
                }
                .accessibilityLabel("通知")
            }
        }
    }

    private var modelHero: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack {
                Text("当前模型")
                    .font(.subheadline)
                    .foregroundStyle(.white.opacity(0.78))
                Spacer()
                Label("生产中", systemImage: "circle.fill")
                    .font(.caption)
                    .foregroundStyle(.white)
                    .symbolRenderingMode(.palette)
                    .foregroundStyle(Color.green.opacity(0.9), .white)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(.white.opacity(0.15))
                    .clipShape(Capsule())
            }

            Text("YOLO-SKU-V1")
                .font(.title2.bold())
                .foregroundStyle(.white)
                .padding(.top, 14)

            HStack(spacing: 22) {
                heroMetric(title: "识别准确率", value: "96.8%")
                Divider()
                    .overlay(.white.opacity(0.25))
                    .frame(height: 38)
                heroMetric(title: "本月提升", value: "+2.1%")
            }
            .padding(.top, 18)
        }
        .padding(22)
        .background(LinearGradient.brand)
        .clipShape(RoundedRectangle(cornerRadius: 24, style: .continuous))
    }

    private var collectionTask: some View {
        SurfaceCard {
            VStack(alignment: .leading, spacing: 0) {
                HStack {
                    Text("补充遮挡场景样本")
                        .font(.headline)
                    Spacer()
                    Text("进行中")
                        .font(.caption.bold())
                        .foregroundStyle(AppTheme.orange)
                        .padding(.horizontal, 9)
                        .padding(.vertical, 5)
                        .background(AppTheme.softOrange)
                        .clipShape(Capsule())
                }

                Text("红豆单杯 · 目标 30 张")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
                    .padding(.top, 8)

                ProgressView(value: 0.6)
                    .tint(AppTheme.orange)
                    .padding(.top, 16)

                HStack {
                    Text("已采集 18 张")
                    Spacer()
                    Text("60%")
                        .fontWeight(.bold)
                        .foregroundStyle(AppTheme.orange)
                }
                .font(.subheadline)
                .padding(.top, 8)
            }
        }
    }

    private func heroMetric(title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 3) {
            Text(title)
                .font(.caption)
                .foregroundStyle(.white.opacity(0.72))
            Text(value)
                .font(.title3.bold())
                .foregroundStyle(.white)
        }
    }
}

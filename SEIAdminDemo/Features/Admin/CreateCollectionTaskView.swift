import SwiftUI
import UIKit
import Foundation

enum TrainingSampleStore {
    static func save(_ image: UIImage, folderName: String = "TrainingSamples") throws -> URL {
        let fileManager = FileManager.default
        let folder = fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(folderName, isDirectory: true)
        try fileManager.createDirectory(at: folder, withIntermediateDirectories: true)
        let fileURL = folder.appendingPathComponent("sample-\(UUID().uuidString).jpg")
        guard let data = image.jpegData(compressionQuality: 0.88) else {
            throw CocoaError(.fileWriteUnknown)
        }
        try data.write(to: fileURL, options: .atomic)
        return fileURL
    }
}

enum AppEnvironment {
    // Replace with the Mac's LAN IP when testing on a physical iPhone.
    static let trainingAPIBaseURL = URL(string: "http://127.0.0.1:8000")!
}

struct TrainingUploadClient {
    let baseURL: URL = AppEnvironment.trainingAPIBaseURL

    func upload(
        imageURL: URL,
        taskID: String,
        sku: String,
        collectionType: String
    ) async throws {
        let boundary = "Boundary-\(UUID().uuidString)"
        var request = URLRequest(url: baseURL.appendingPathComponent("v1/training-samples/upload"))
        request.httpMethod = "POST"
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        let imageData = try Data(contentsOf: imageURL)
        request.httpBody = multipartBody(
            imageData: imageData,
            boundary: boundary,
            taskID: taskID,
            sku: sku,
            collectionType: collectionType
        )
        let (_, response) = try await URLSession.shared.data(for: request)
        guard let httpResponse = response as? HTTPURLResponse, (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
    }

    private func multipartBody(
        imageData: Data,
        boundary: String,
        taskID: String,
        sku: String,
        collectionType: String
    ) -> Data {
        var body = Data()
        func append(_ value: String) { body.append(value.data(using: .utf8)!) }
        func field(_ name: String, _ value: String) {
            append("--\(boundary)\r\n")
            append("Content-Disposition: form-data; name=\"\(name)\"\r\n\r\n")
            append("\(value)\r\n")
        }
        field("task_id", taskID)
        field("sku", sku)
        field("collection_type", collectionType)
        append("--\(boundary)\r\n")
        append("Content-Disposition: form-data; name=\"image\"; filename=\"sample.jpg\"\r\n")
        append("Content-Type: image/jpeg\r\n\r\n")
        body.append(imageData)
        append("\r\n--\(boundary)--\r\n")
        return body
    }
}

struct CreateCollectionTaskView: View {
    @State private var draft = CollectionTaskDraft()
    @State private var showsConfirmation = false
    @State private var showsCapture = false

    private let skuOptions = [
        "原味红豆单杯",
        "蓝莓单杯",
        "经典原味三连杯"
    ]

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 0) {
                Text("定义采集目标")
                    .font(.largeTitle.bold())
                    .foregroundStyle(AppTheme.primaryText)

                Text("通过标准化任务，让手机端采集到更有效的模型训练样本。")
                    .font(.subheadline)
                    .foregroundStyle(AppTheme.secondaryText)
                    .padding(.top, 8)

                fieldTitle("采集类型")
                    .padding(.top, 28)

                typeGrid
                    .padding(.top, 12)

                fieldTitle("选择 SKU")
                    .padding(.top, 28)

                skuPicker
                    .padding(.top, 12)

                fieldTitle("目标数量")
                    .padding(.top, 28)

                targetCounter
                    .padding(.top, 12)

                requirements
                    .padding(.top, 28)

                Button {
                    showsConfirmation = true
                } label: {
                    Text("创建任务")
                        .font(.headline)
                        .foregroundStyle(.white)
                        .frame(maxWidth: .infinity, minHeight: 54)
                        .background(AppTheme.green)
                        .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
                }
                .padding(.top, 28)
            }
            .padding(.horizontal, 20)
            .padding(.bottom, 32)
        }
        .background(AppTheme.background)
        .navigationTitle("创建采集任务")
        .navigationBarTitleDisplayMode(.inline)
        .alert("任务已创建", isPresented: $showsConfirmation) {
            Button("开始采集") {
                showsCapture = true
            }
            Button("稍后处理", role: .cancel) {}
        } message: {
            Text(draft.summary)
        }
        .background {
            NavigationLink(isActive: $showsCapture) {
                CaptureTrainingView(draft: draft)
            } label: {
                EmptyView()
            }
            .hidden()
        }
    }

    private var typeGrid: some View {
        LazyVGrid(
            columns: [
                GridItem(.flexible(), spacing: 10),
                GridItem(.flexible(), spacing: 10)
            ],
            spacing: 10
        ) {
            ForEach(CollectionType.allCases) { type in
                Button {
                    draft.collectionType = type
                } label: {
                    HStack {
                        Image(
                            systemName: draft.collectionType == type
                                ? "checkmark.circle.fill"
                                : "circle"
                        )
                        Text(type.rawValue)
                            .font(.subheadline.weight(.semibold))
                        Spacer(minLength: 0)
                    }
                    .foregroundStyle(
                        draft.collectionType == type
                            ? AppTheme.green
                            : AppTheme.secondaryText
                    )
                    .padding(14)
                    .background(
                        draft.collectionType == type
                            ? AppTheme.softGreen
                            : .white
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 14, style: .continuous))
                    .overlay {
                        RoundedRectangle(cornerRadius: 14, style: .continuous)
                            .stroke(
                                draft.collectionType == type
                                    ? AppTheme.green.opacity(0.4)
                                    : AppTheme.border
                            )
                    }
                }
                .buttonStyle(.plain)
            }
        }
    }

    private var skuPicker: some View {
        Menu {
            ForEach(skuOptions, id: \.self) { sku in
                Button(sku) {
                    draft.sku = sku
                }
            }
        } label: {
            HStack {
                Image(systemName: "shippingbox")
                    .foregroundStyle(AppTheme.green)
                Text(draft.sku)
                    .font(.body.weight(.semibold))
                    .foregroundStyle(AppTheme.primaryText)
                Spacer()
                Image(systemName: "chevron.up.chevron.down")
                    .font(.caption.bold())
                    .foregroundStyle(AppTheme.secondaryText)
            }
            .padding(16)
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 16, style: .continuous))
            .overlay {
                RoundedRectangle(cornerRadius: 16, style: .continuous)
                    .stroke(AppTheme.border)
            }
        }
    }

    private var targetCounter: some View {
        SurfaceCard {
            HStack {
                counterButton(symbol: "minus") {
                    draft.decreaseTarget()
                }
                .disabled(draft.targetCount == 5)

                Spacer()
                VStack(spacing: 4) {
                    Text("\(draft.targetCount)")
                        .font(.system(size: 30, weight: .bold, design: .rounded))
                    Text("张有效照片")
                        .font(.subheadline)
                        .foregroundStyle(AppTheme.secondaryText)
                }
                Spacer()

                counterButton(symbol: "plus") {
                    draft.increaseTarget()
                }
            }
        }
    }

    private var requirements: some View {
        VStack(alignment: .leading, spacing: 13) {
            Label("建议拍摄要求", systemImage: "lightbulb")
                .font(.headline)
                .foregroundStyle(AppTheme.primaryText)

            requirement("覆盖正面、左右 45° 与不同距离")
            requirement("更换背景、光线或陈列位置")
            requirement("遮挡场景中每个商品实例单独标注")
        }
        .padding(18)
        .background(.white)
        .clipShape(RoundedRectangle(cornerRadius: 20, style: .continuous))
        .overlay {
            RoundedRectangle(cornerRadius: 20, style: .continuous)
                .stroke(AppTheme.orange.opacity(0.28))
        }
    }

    private func fieldTitle(_ text: String) -> some View {
        Text(text)
            .font(.headline)
            .foregroundStyle(AppTheme.primaryText)
    }

    private func counterButton(
        symbol: String,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Image(systemName: symbol)
                .font(.headline)
                .foregroundStyle(AppTheme.green)
                .frame(width: 42, height: 42)
                .background(AppTheme.softGreen)
                .clipShape(Circle())
        }
    }

    private func requirement(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 10) {
            Circle()
                .fill(AppTheme.orange)
                .frame(width: 6, height: 6)
                .padding(.top, 6)
            Text(text)
                .font(.subheadline)
                .foregroundStyle(AppTheme.secondaryText)
        }
    }
}

struct CaptureTrainingView: View {
    let draft: CollectionTaskDraft
    @State private var capturedCount = 0
    @State private var showsSavedToast = false
    @State private var showsCamera = false
    @State private var saveError: String?

    private var progress: Double {
        min(Double(capturedCount) / Double(draft.targetCount), 1)
    }

    var body: some View {
        ZStack(alignment: .bottom) {
            Color.black.ignoresSafeArea()

            VStack(spacing: 0) {
                HStack {
                    VStack(alignment: .leading, spacing: 4) {
                        Text("训练数据采集")
                            .font(.headline)
                            .foregroundStyle(.white)
                        Text(draft.sku)
                            .font(.subheadline)
                            .foregroundStyle(.white.opacity(0.68))
                    }
                    Spacer()
                    Text("\(capturedCount)/\(draft.targetCount)")
                        .font(.headline.monospacedDigit())
                        .foregroundStyle(.white)
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)

                ProgressView(value: progress)
                    .tint(AppTheme.orange)
                    .padding(.horizontal, 20)
                    .padding(.top, 16)

                Spacer()

                VStack(spacing: 16) {
                    Image(systemName: "viewfinder")
                        .font(.system(size: 86, weight: .ultraLight))
                        .foregroundStyle(AppTheme.orange.opacity(0.9))
                    Text(capturedCount < draft.targetCount ? "对准商品，覆盖真实采集场景" : "采集任务已完成")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.white.opacity(0.86))
                    Text("当前类型：\(draft.collectionType.rawValue)")
                        .font(.caption)
                        .foregroundStyle(.white.opacity(0.55))
                }

                Spacer()
                captureControls
            }
            .padding(.bottom, 22)

            if showsSavedToast {
                Text("样本已保存，进入待标注队列")
                    .font(.subheadline.weight(.semibold))
                    .foregroundStyle(AppTheme.primaryText)
                    .padding(.horizontal, 16)
                    .padding(.vertical, 12)
                    .background(.white)
                    .clipShape(Capsule())
                    .padding(.bottom, 126)
                    .transition(.move(edge: .bottom).combined(with: .opacity))
            }
        }
        .navigationTitle("采集样本")
        .navigationBarTitleDisplayMode(.inline)
        .toolbarColorScheme(.dark, for: .navigationBar)
        .sheet(isPresented: $showsCamera) {
            CameraCaptureView { image in
                do {
                    let savedURL = try TrainingSampleStore.save(image)
                    capturedCount += 1
                    Task {
                        try? await TrainingUploadClient().upload(
                            imageURL: savedURL,
                            taskID: "demo-task",
                            sku: draft.sku,
                            collectionType: draft.collectionType.rawValue
                        )
                    }
                    withAnimation(.spring(response: 0.35, dampingFraction: 0.8)) {
                        showsSavedToast = true
                    }
                    DispatchQueue.main.asyncAfter(deadline: .now() + 1.4) {
                        withAnimation { showsSavedToast = false }
                    }
                } catch {
                    saveError = "照片保存失败，请重试。"
                }
            }
        }
        .alert("无法保存样本", isPresented: Binding(
            get: { saveError != nil },
            set: { if !$0 { saveError = nil } }
        )) {
            Button("知道了", role: .cancel) { saveError = nil }
        } message: {
            Text(saveError ?? "")
        }
    }

    private var captureControls: some View {
        HStack {
            VStack(alignment: .leading, spacing: 4) {
                Text("拍摄建议")
                    .font(.caption.bold())
                    .foregroundStyle(.white)
                Text("正面 · 45° · 遮挡 · 不同距离")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.6))
            }
            Spacer()
            Button {
                guard capturedCount < draft.targetCount else { return }
                showsCamera = true
            } label: {
                ZStack {
                    Circle().stroke(.white.opacity(0.9), lineWidth: 4)
                    Circle().fill(AppTheme.orange).padding(7)
                }
                .frame(width: 68, height: 68)
            }
            .accessibilityLabel("拍摄并保存样本")
        }
        .padding(.horizontal, 20)
    }
}

struct CameraCaptureView: UIViewControllerRepresentable {
    let onCapture: (UIImage) -> Void
    @Environment(\.dismiss) private var dismiss

    func makeCoordinator() -> Coordinator { Coordinator(self) }

    func makeUIViewController(context: Context) -> UIImagePickerController {
        let picker = UIImagePickerController()
        picker.sourceType = .camera
        picker.cameraCaptureMode = .photo
        picker.delegate = context.coordinator
        return picker
    }

    func updateUIViewController(_ uiViewController: UIImagePickerController, context: Context) {}

    final class Coordinator: NSObject, UINavigationControllerDelegate, UIImagePickerControllerDelegate {
        let parent: CameraCaptureView

        init(_ parent: CameraCaptureView) { self.parent = parent }

        func imagePickerController(
            _ picker: UIImagePickerController,
            didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey: Any]
        ) {
            if let image = info[.originalImage] as? UIImage {
                parent.onCapture(image)
            }
            parent.dismiss()
        }

        func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
            parent.dismiss()
        }
    }
}

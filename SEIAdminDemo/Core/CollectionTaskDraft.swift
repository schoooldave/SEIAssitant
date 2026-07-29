import Foundation

public enum CollectionType: String, CaseIterable, Identifiable, Sendable {
    case singleProduct = "单品补充"
    case mixedSKU = "多 SKU 组合"
    case occlusion = "遮挡场景"
    case shelf = "真实货架"

    public var id: String { rawValue }
}

public struct CollectionTaskDraft: Equatable, Sendable {
    public var collectionType: CollectionType
    public var sku: String
    public private(set) var targetCount: Int

    public init(
        collectionType: CollectionType = .singleProduct,
        sku: String = "原味红豆单杯",
        targetCount: Int = 20
    ) {
        self.collectionType = collectionType
        self.sku = sku
        self.targetCount = max(5, targetCount)
    }

    public var summary: String {
        "\(sku) · \(collectionType.rawValue) · \(targetCount) 张"
    }

    public mutating func increaseTarget() {
        targetCount += 5
    }

    public mutating func decreaseTarget() {
        targetCount = max(5, targetCount - 5)
    }
}

import Testing
@testable import SEIAdminDemoCore

@Test("采集数量以 5 张为步长调整，最低保持 5 张")
func targetCountBoundaries() {
    var draft = CollectionTaskDraft()

    draft.decreaseTarget()
    draft.decreaseTarget()
    draft.decreaseTarget()
    draft.decreaseTarget()

    #expect(draft.targetCount == 5)

    draft.increaseTarget()
    #expect(draft.targetCount == 10)
}

@Test("任务摘要包含 SKU、采集类型和目标数量")
func taskSummary() {
    let draft = CollectionTaskDraft(
        collectionType: .occlusion,
        sku: "原味红豆单杯",
        targetCount: 25
    )

    #expect(draft.summary == "原味红豆单杯 · 遮挡场景 · 25 张")
}

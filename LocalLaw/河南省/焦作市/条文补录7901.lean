import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第五十九条（节选）　地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_2171a2ca3155_59 : Rule :=
  ⟨"地方性法规有以下情况之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_2171a2ca3155_59 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_2171a2ca3155_59 s xs = hit check_2171a2ca3155_59.mode ↔
      s = .yes ∧ xs.length = count check_2171a2ca3155_59 ∧ witness check_2171a2ca3155_59.mode ∈ xs :=
  hit_iff check_2171a2ca3155_59 s xs
example : tests check_2171a2ca3155_59 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《焦作市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838318c6b45623
原文节选
第十六条（节选）　公民应当参与文明乡村建设，自觉遵守下列规定：（一）遵守村规民约，培育文明乡风、淳朴民风；（二）邻里之间团结友爱，和睦共处，互相帮助，关心帮助有困难的老年人、留守儿童等群体；（三）维护村容村貌，保持房前屋后环境整洁美观，不随意堆放垃圾、土石、柴草等杂物；（四）保护乡土文化、传统民居、古树名木、自然风貌等人文和自然资源；（五）法律、法规的其他规定。
逐项履行和适用性核对
-/
def check_9d349b93e0eb_16 : Rule :=
  ⟨"公民应当参与文明乡村建设，自觉遵守下列规定：", .joint, "遵守村规民约，培育文明乡风、淳朴民风", "邻里之间团结友爱，和睦共处，互相帮助，关心帮助有困难的老年人、留守儿童等群体", ["维护村容村貌，保持房前屋后环境整洁美观，不随意堆放垃圾、土石、柴草等杂物",
   "保护乡土文化、传统民居、古树名木、自然风貌等人文和自然资源",
   "法律、法规的其他规定"]⟩
theorem rule_9d349b93e0eb_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_9d349b93e0eb_16 s xs = hit check_9d349b93e0eb_16.mode ↔
      s = .yes ∧ xs.length = count check_9d349b93e0eb_16 ∧ witness check_9d349b93e0eb_16.mode ∈ xs :=
  hit_iff check_9d349b93e0eb_16 s xs
example : tests check_9d349b93e0eb_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement

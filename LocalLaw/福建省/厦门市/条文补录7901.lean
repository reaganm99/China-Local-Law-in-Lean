import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第五十四条（节选）　法规有以下情况之一的，由常务委员会负责解释：（一）法规的规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_1da5582e4105_54 : Rule :=
  ⟨"法规有以下情况之一的，由常务委员会负责解释：", .trigger, "法规的规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_1da5582e4105_54 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_1da5582e4105_54 s xs = hit check_1da5582e4105_54.mode ↔
      s = .yes ∧ xs.length = count check_1da5582e4105_54 ∧ witness check_1da5582e4105_54.mode ∈ xs :=
  hit_iff check_1da5582e4105_54 s xs
example : tests check_1da5582e4105_54 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《厦门市农村集体财务审计条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0a54a7dc4f80
原文节选
第十一条（节选）　有下列情况之一的，可以确定专项审计：（一）因农村集体财务管理问题引起群众不满，需要审计的；（二）需要进行重点审计调查的；（三）需要对农村集体经济组织、村民委员会、独立核算的村民小组的主要负责人进行离任审计的。
择一事由和适用性核对
-/
def check_3e68379f5f17_11 : Rule :=
  ⟨"有下列情况之一的，可以确定专项审计：", .trigger, "因农村集体财务管理问题引起群众不满，需要审计的", "需要进行重点审计调查的", ["需要对农村集体经济组织、村民委员会、独立核算的村民小组的主要负责人进行离任审计的"]⟩
theorem rule_3e68379f5f17_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3e68379f5f17_11 s xs = hit check_3e68379f5f17_11.mode ↔
      s = .yes ∧ xs.length = count check_3e68379f5f17_11 ∧ witness check_3e68379f5f17_11.mode ∈ xs :=
  hit_iff check_3e68379f5f17_11 s xs
example : tests check_3e68379f5f17_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

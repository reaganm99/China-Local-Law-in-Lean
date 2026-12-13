import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第三十九条（节选）　法规有以下情况之一的，由常务委员会解释：（一）法规规定需要进一步明确具体含义的；（二）法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_820c4fada633_39 : Rule :=
  ⟨"法规有以下情况之一的，由常务委员会解释：", .trigger, "法规规定需要进一步明确具体含义的", "法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_820c4fada633_39 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_820c4fada633_39 s xs = hit check_820c4fada633_39.mode ↔
      s = .yes ∧ xs.length = count check_820c4fada633_39 ∧ witness check_820c4fada633_39.mode ∈ xs :=
  hit_iff check_820c4fada633_39 s xs
example : tests check_820c4fada633_39 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

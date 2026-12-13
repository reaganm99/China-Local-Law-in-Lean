import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第四十九条（节选）　地方性法规有下列情况之一的，应当解释：（一）地方性法规的规定需要进一步明确具体界限、含义的；（二）地方性法规制定和批准后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_97292c2c5e99_49 : Rule :=
  ⟨"地方性法规有下列情况之一的，应当解释：", .trigger, "地方性法规的规定需要进一步明确具体界限、含义的", "地方性法规制定和批准后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_97292c2c5e99_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_97292c2c5e99_49 s xs = hit check_97292c2c5e99_49.mode ↔
      s = .yes ∧ xs.length = count check_97292c2c5e99_49 ∧ witness check_97292c2c5e99_49.mode ∈ xs :=
  hit_iff check_97292c2c5e99_49 s xs
example : tests check_97292c2c5e99_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

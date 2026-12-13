import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《朝阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8c4331f308bd
原文节选
第六十九条（节选）　地方性法规有以下情形之一的，由市人民代表大会常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用法规依据的；（三）法律、法规规定的其它需要作出解释的情形。
择一事由和适用性核对
-/
def check_a4c7a87c16d3_69 : Rule :=
  ⟨"地方性法规有以下情形之一的，由市人民代表大会常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用法规依据的", ["法律、法规规定的其它需要作出解释的情形"]⟩
theorem rule_a4c7a87c16d3_69 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_a4c7a87c16d3_69 s xs = hit check_a4c7a87c16d3_69.mode ↔
      s = .yes ∧ xs.length = count check_a4c7a87c16d3_69 ∧ witness check_a4c7a87c16d3_69.mode ∈ xs :=
  hit_iff check_a4c7a87c16d3_69 s xs
example : tests check_a4c7a87c16d3_69 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

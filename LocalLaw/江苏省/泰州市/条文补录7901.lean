import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《泰州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61f1d4535e7c
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释，在作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_d069e9d7b926_62 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的地方性法规有以下情况之一的，由常务委员会解释，在作出解释前，应当征求省人民代表大会常务委员会法制工作委员会的意见：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_d069e9d7b926_62 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d069e9d7b926_62 s xs = hit check_d069e9d7b926_62.mode ↔
      s = .yes ∧ xs.length = count check_d069e9d7b926_62 ∧ witness check_d069e9d7b926_62.mode ∈ xs :=
  hit_iff check_d069e9d7b926_62 s xs
example : tests check_d069e9d7b926_62 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

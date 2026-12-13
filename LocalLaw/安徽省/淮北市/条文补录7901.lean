import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《淮北市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66d131970663
原文节选
第三十条（节选）　市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：（一）需要进一步明确具体含义的；（二）实施后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_fd452a2f425b_30 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定的法规有以下情况之一的，市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会各专门委员会以及县（区）人民代表大会常务委员会可以向市人民代表大会常务委员会书面提出解释法规的要求：", .trigger, "需要进一步明确具体含义的", "实施后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_fd452a2f425b_30 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_fd452a2f425b_30 s xs = hit check_fd452a2f425b_30.mode ↔
      s = .yes ∧ xs.length = count check_fd452a2f425b_30 ∧ witness check_fd452a2f425b_30.mode ∈ xs :=
  hit_iff check_fd452a2f425b_30 s xs
example : tests check_fd452a2f425b_30 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

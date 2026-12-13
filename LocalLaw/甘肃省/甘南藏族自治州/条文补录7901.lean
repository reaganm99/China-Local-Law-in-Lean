import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第四十九条（节选）　自治条例、单行条例和地方性法规有以下情况之一的，由常务委员会进行解释：（一）自治条例、单行条例和地方性法规的规定需要进一步明确具体含义的；（二）自治条例、单行条例和地方性法规制定后出现新的情况，需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_e170ceb835b4_49 : Rule :=
  ⟨"自治条例、单行条例和地方性法规有以下情况之一的，由常务委员会进行解释：", .trigger, "自治条例、单行条例和地方性法规的规定需要进一步明确具体含义的", "自治条例、单行条例和地方性法规制定后出现新的情况，需要明确适用法规依据的", []⟩
theorem rule_e170ceb835b4_49 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_e170ceb835b4_49 s xs = hit check_e170ceb835b4_49.mode ↔
      s = .yes ∧ xs.length = count check_e170ceb835b4_49 ∧ witness check_e170ceb835b4_49.mode ∈ xs :=
  hit_iff check_e170ceb835b4_49 s xs
example : tests check_e170ceb835b4_49 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

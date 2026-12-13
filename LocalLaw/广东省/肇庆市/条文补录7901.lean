import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第六十四条（节选）　本市地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规公布施行后出现新的情况，需要明确适用地方性法规依据的。
择一事由和适用性核对
-/
def check_b2c79f8cedf7_64 : Rule :=
  ⟨"本市地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规公布施行后出现新的情况，需要明确适用地方性法规依据的", []⟩
theorem rule_b2c79f8cedf7_64 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b2c79f8cedf7_64 s xs = hit check_b2c79f8cedf7_64.mode ↔
      s = .yes ∧ xs.length = count check_b2c79f8cedf7_64 ∧ witness check_b2c79f8cedf7_64.mode ∈ xs :=
  hit_iff check_b2c79f8cedf7_64 s xs
example : tests check_b2c79f8cedf7_64 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第五十五条（节选）　法规有下列情况之一的，应当作出解释：（一）需要进一步明确具体含义的；（二）出现新的情况，条文的部分内容需要明确适用依据的。
择一事由和适用性核对
-/
def check_88a1a68cbcbc_55 : Rule :=
  ⟨"法规有下列情况之一的，应当作出解释：", .trigger, "需要进一步明确具体含义的", "出现新的情况，条文的部分内容需要明确适用依据的", []⟩
theorem rule_88a1a68cbcbc_55 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_88a1a68cbcbc_55 s xs = hit check_88a1a68cbcbc_55.mode ↔
      s = .yes ∧ xs.length = count check_88a1a68cbcbc_55 ∧ witness check_88a1a68cbcbc_55.mode ∈ xs :=
  hit_iff check_88a1a68cbcbc_55 s xs
example : tests check_88a1a68cbcbc_55 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
原文节选
第六十五条（节选）　政府规章有下列情况之一的，由制定机关解释：（一）需要进一步明确具体含义的；（二）出现新的情况，需要明确适用依据的。
择一事由和适用性核对
-/
def check_88a1a68cbcbc_65 : Rule :=
  ⟨"政府规章有下列情况之一的，由制定机关解释：", .trigger, "需要进一步明确具体含义的", "出现新的情况，需要明确适用依据的", []⟩
theorem rule_88a1a68cbcbc_65 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_88a1a68cbcbc_65 s xs = hit check_88a1a68cbcbc_65.mode ↔
      s = .yes ∧ xs.length = count check_88a1a68cbcbc_65 ∧ witness check_88a1a68cbcbc_65.mode ∈ xs :=
  hit_iff check_88a1a68cbcbc_65 s xs
example : tests check_88a1a68cbcbc_65 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

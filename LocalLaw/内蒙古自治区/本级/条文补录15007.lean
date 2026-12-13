import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《内蒙古自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8bfd7e921a1
原文节选
第三十条（节选）　普通高等学校可以结合实际，制定鼓励学生应征入伍的优待措施。
可选行为逐份记录核对
-/
def check_d6f02c8458f9_30 : Rule :=
  ⟨"普通高等学校", .permission, "结合实际，制定鼓励学生应征入伍的优待措施"⟩
theorem rule_d6f02c8458f9_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_d6f02c8458f9_30 s allSeen xs = positive check_d6f02c8458f9_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d6f02c8458f9_30 x) ∧
    (review check_d6f02c8458f9_30 s allSeen xs = negative check_d6f02c8458f9_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d6f02c8458f9_30 xs = .no) :=
  ⟨positive_iff check_d6f02c8458f9_30 s allSeen xs, negative_iff check_d6f02c8458f9_30 s allSeen xs⟩
example : tests check_d6f02c8458f9_30 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

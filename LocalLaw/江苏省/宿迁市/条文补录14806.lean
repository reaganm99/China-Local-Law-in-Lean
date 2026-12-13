import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宿迁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941baaa5466e31
原文节选
第二十二条（节选）　教育部门和教育机构应当推进文明校园建设，建立校园文明行为规范，将文明行为规范纳入学生法治和德育范围；
义务履行逐份记录核对
-/
def check_8c9cd573149f_22 : Rule :=
  ⟨"教育部门和教育机构", .duty, "推进文明校园建设，建立校园文明行为规范，将文明行为规范纳入学生法治和德育范围"⟩
theorem rule_8c9cd573149f_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_8c9cd573149f_22 s allSeen xs = positive check_8c9cd573149f_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_8c9cd573149f_22 x) ∧
    (review check_8c9cd573149f_22 s allSeen xs = negative check_8c9cd573149f_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_8c9cd573149f_22 xs = .no) :=
  ⟨positive_iff check_8c9cd573149f_22 s allSeen xs, negative_iff check_8c9cd573149f_22 s allSeen xs⟩
example : tests check_8c9cd573149f_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

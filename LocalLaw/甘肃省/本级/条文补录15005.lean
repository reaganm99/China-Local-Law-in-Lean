import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第十九条（节选）　各级人民政府应当组织有关部门建立健全护林组织，负责护林工作，完善护林工作制度；
义务履行逐份记录核对
-/
def check_f705b04fed9c_19 : Rule :=
  ⟨"各级人民政府", .duty, "组织有关部门建立健全护林组织，负责护林工作，完善护林工作制度"⟩
theorem rule_f705b04fed9c_19 (s allSeen : Fact) (xs : List Entry) :
    (review check_f705b04fed9c_19 s allSeen xs = positive check_f705b04fed9c_19.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_f705b04fed9c_19 x) ∧
    (review check_f705b04fed9c_19 s allSeen xs = negative check_f705b04fed9c_19.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_f705b04fed9c_19 xs = .no) :=
  ⟨positive_iff check_f705b04fed9c_19 s allSeen xs, negative_iff check_f705b04fed9c_19 s allSeen xs⟩
example : tests check_f705b04fed9c_19 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

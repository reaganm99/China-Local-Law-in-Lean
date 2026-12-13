import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《抚顺市森林资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff3f7019bf820725010f6
原文节选
第四条（节选）　市、县（区）人民政府其他有关部门应当依据部门职能做好森林资源保护工作。
义务履行逐份记录核对
-/
def check_6de4a3562e15_4 : Rule :=
  ⟨"市、县（区）人民政府其他有关部门", .duty, "依据部门职能做好森林资源保护工作"⟩
theorem rule_6de4a3562e15_4 (s allSeen : Fact) (xs : List Entry) :
    (review check_6de4a3562e15_4 s allSeen xs = positive check_6de4a3562e15_4.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6de4a3562e15_4 x) ∧
    (review check_6de4a3562e15_4 s allSeen xs = negative check_6de4a3562e15_4.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6de4a3562e15_4 xs = .no) :=
  ⟨positive_iff check_6de4a3562e15_4 s allSeen xs, negative_iff check_6de4a3562e15_4 s allSeen xs⟩
example : tests check_6de4a3562e15_4 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

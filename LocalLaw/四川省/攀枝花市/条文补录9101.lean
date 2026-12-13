import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《攀枝花市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79b34dd05a2
原文节选
第二十五条（节选）　宠物饲养人或者管理人应当采取有效措施，避免宠物发出的声音干扰他人正常生活、工作和学习。
义务履行逐份记录核对
-/
def check_c131f019448e_25 : Rule :=
  ⟨"宠物饲养人或者管理人", .duty, "采取有效措施，避免宠物发出的声音干扰他人正常生活、工作和学习"⟩
theorem rule_c131f019448e_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_c131f019448e_25 s allSeen xs = positive check_c131f019448e_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_c131f019448e_25 x) ∧
    (review check_c131f019448e_25 s allSeen xs = negative check_c131f019448e_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_c131f019448e_25 xs = .no) :=
  ⟨positive_iff check_c131f019448e_25 s allSeen xs, negative_iff check_c131f019448e_25 s allSeen xs⟩
example : tests check_c131f019448e_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

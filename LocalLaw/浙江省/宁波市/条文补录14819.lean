import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第二十六条（节选）　开采地下水的单位和个人应严格按规定开采与回灌；
义务履行逐份记录核对
-/
def check_684860845023_26 : Rule :=
  ⟨"开采地下水的单位和个人", .duty, "严格按规定开采与回灌"⟩
theorem rule_684860845023_26 (s allSeen : Fact) (xs : List Entry) :
    (review check_684860845023_26 s allSeen xs = positive check_684860845023_26.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_684860845023_26 x) ∧
    (review check_684860845023_26 s allSeen xs = negative check_684860845023_26.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_684860845023_26 xs = .no) :=
  ⟨positive_iff check_684860845023_26 s allSeen xs, negative_iff check_684860845023_26 s allSeen xs⟩
example : tests check_684860845023_26 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

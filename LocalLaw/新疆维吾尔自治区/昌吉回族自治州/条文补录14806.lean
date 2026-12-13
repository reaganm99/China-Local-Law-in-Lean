import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826db9c697e
原文节选
第七条（节选）　任何单位和个人应当遵守经依法批准并公布的城乡规划，服从规划管理；
义务履行逐份记录核对
-/
def check_da8b8b846083_7 : Rule :=
  ⟨"任何单位和个人", .duty, "遵守经依法批准并公布的城乡规划，服从规划管理"⟩
theorem rule_da8b8b846083_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_da8b8b846083_7 s allSeen xs = positive check_da8b8b846083_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_da8b8b846083_7 x) ∧
    (review check_da8b8b846083_7 s allSeen xs = negative check_da8b8b846083_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_da8b8b846083_7 xs = .no) :=
  ⟨positive_iff check_da8b8b846083_7 s allSeen xs, negative_iff check_da8b8b846083_7 s allSeen xs⟩
example : tests check_da8b8b846083_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

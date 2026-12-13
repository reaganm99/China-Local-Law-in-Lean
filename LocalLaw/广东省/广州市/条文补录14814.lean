import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《广州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c6e521baf
原文节选
第五条（节选）　各级人民政府应监督、检查本规定的实施。
义务履行逐份记录核对
-/
def check_3476dca8e565_5 : Rule :=
  ⟨"各级人民政府", .duty, "监督、检查本规定的实施"⟩
theorem rule_3476dca8e565_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_3476dca8e565_5 s allSeen xs = positive check_3476dca8e565_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3476dca8e565_5 x) ∧
    (review check_3476dca8e565_5 s allSeen xs = negative check_3476dca8e565_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3476dca8e565_5 xs = .no) :=
  ⟨positive_iff check_3476dca8e565_5 s allSeen xs, negative_iff check_3476dca8e565_5 s allSeen xs⟩
example : tests check_3476dca8e565_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第十条（节选）　市人民代表大会及其常务委员会，应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
义务履行逐份记录核对
-/
def check_b49fe23c210b_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_b49fe23c210b_10 (s allSeen : Fact) (xs : List Entry) :
    (review check_b49fe23c210b_10 s allSeen xs = positive check_b49fe23c210b_10.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b49fe23c210b_10 x) ∧
    (review check_b49fe23c210b_10 s allSeen xs = negative check_b49fe23c210b_10.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b49fe23c210b_10 xs = .no) :=
  ⟨positive_iff check_b49fe23c210b_10 s allSeen xs, negative_iff check_b49fe23c210b_10 s allSeen xs⟩
example : tests check_b49fe23c210b_10 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《伊春市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019467b64a8507d0
原文节选
第二十条（节选）　常务委员会法制工作机构应当向市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构和市人民政府法制工作机构等单位征集立法建议项目；
义务履行逐份记录核对
-/
def check_b49fe23c210b_20 : Rule :=
  ⟨"常务委员会法制工作机构", .duty, "向市人民代表大会专门委员会（以下简称专门委员会）、常务委员会工作机构和市人民政府法制工作机构等单位征集立法建议项目"⟩
theorem rule_b49fe23c210b_20 (s allSeen : Fact) (xs : List Entry) :
    (review check_b49fe23c210b_20 s allSeen xs = positive check_b49fe23c210b_20.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b49fe23c210b_20 x) ∧
    (review check_b49fe23c210b_20 s allSeen xs = negative check_b49fe23c210b_20.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b49fe23c210b_20 xs = .no) :=
  ⟨positive_iff check_b49fe23c210b_20 s allSeen xs, negative_iff check_b49fe23c210b_20 s allSeen xs⟩
example : tests check_b49fe23c210b_20 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

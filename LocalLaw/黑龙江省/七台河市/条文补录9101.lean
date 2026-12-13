import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《七台河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193667ab1a2461d
原文节选
第十一条（节选）　市人民代表大会及其常务委员会，应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性。
义务履行逐份记录核对
-/
def check_d623301e6458_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .duty, "坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等多种形式，增强地方立法的系统性、整体性、协同性、时效性"⟩
theorem rule_d623301e6458_11 (s allSeen : Fact) (xs : List Entry) :
    (review check_d623301e6458_11 s allSeen xs = positive check_d623301e6458_11.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d623301e6458_11 x) ∧
    (review check_d623301e6458_11 s allSeen xs = negative check_d623301e6458_11.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d623301e6458_11 xs = .no) :=
  ⟨positive_iff check_d623301e6458_11 s allSeen xs, negative_iff check_d623301e6458_11 s allSeen xs⟩
example : tests check_d623301e6458_11 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

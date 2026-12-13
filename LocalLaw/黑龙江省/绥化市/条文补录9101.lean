import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《绥化市中小学校校园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018594dfce542cd6
原文节选
第七条（节选）　居（村）民委员会应当加强与所在地中小学校的日常联系，在职责范围内开展有利于改善中小学校校园周边环境的相关工作；
义务履行逐份记录核对
-/
def check_3b7ebb80b7b3_7 : Rule :=
  ⟨"居（村）民委员会", .duty, "加强与所在地中小学校的日常联系，在职责范围内开展有利于改善中小学校校园周边环境的相关工作"⟩
theorem rule_3b7ebb80b7b3_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_3b7ebb80b7b3_7 s allSeen xs = positive check_3b7ebb80b7b3_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_3b7ebb80b7b3_7 x) ∧
    (review check_3b7ebb80b7b3_7 s allSeen xs = negative check_3b7ebb80b7b3_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_3b7ebb80b7b3_7 xs = .no) :=
  ⟨positive_iff check_3b7ebb80b7b3_7 s allSeen xs, negative_iff check_3b7ebb80b7b3_7 s allSeen xs⟩
example : tests check_3b7ebb80b7b3_7 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第七十五条（节选）　但执行机关应当向市人民代表大会常务委员会及时报告。
义务履行逐份记录核对
-/
def check_6afa2c987780_75 : Rule :=
  ⟨"但执行机关", .duty, "向市人民代表大会常务委员会及时报告"⟩
theorem rule_6afa2c987780_75 (s allSeen : Fact) (xs : List Entry) :
    (review check_6afa2c987780_75 s allSeen xs = positive check_6afa2c987780_75.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_6afa2c987780_75 x) ∧
    (review check_6afa2c987780_75 s allSeen xs = negative check_6afa2c987780_75.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_6afa2c987780_75 xs = .no) :=
  ⟨positive_iff check_6afa2c987780_75 s allSeen xs, negative_iff check_6afa2c987780_75 s allSeen xs⟩
example : tests check_6afa2c987780_75 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

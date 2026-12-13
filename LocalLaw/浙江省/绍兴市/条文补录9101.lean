import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第八条（节选）　市、越城区人民政府应当培育和引进与古城保护利用相关的规划、管理、运营，历史建筑修复、传统民居修缮，历史文化研究传承等方面的专业组织和专业人才。
义务履行逐份记录核对
-/
def check_d94837381a7b_8 : Rule :=
  ⟨"市、越城区人民政府", .duty, "培育和引进与古城保护利用相关的规划、管理、运营，历史建筑修复、传统民居修缮，历史文化研究传承等方面的专业组织和专业人才"⟩
theorem rule_d94837381a7b_8 (s allSeen : Fact) (xs : List Entry) :
    (review check_d94837381a7b_8 s allSeen xs = positive check_d94837381a7b_8.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d94837381a7b_8 x) ∧
    (review check_d94837381a7b_8 s allSeen xs = negative check_d94837381a7b_8.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d94837381a7b_8 xs = .no) :=
  ⟨positive_iff check_d94837381a7b_8 s allSeen xs, negative_iff check_d94837381a7b_8 s allSeen xs⟩
example : tests check_d94837381a7b_8 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

/- 《绍兴古城保护利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685adc47650fea
原文节选
第二十九条（节选）　市、越城区人民政府应当采取措施提升古城周边区域的居住、教育、科研、文化、卫生、体育等公共服务功能，疏解和合理控制古城人口密度。
义务履行逐份记录核对
-/
def check_d94837381a7b_29 : Rule :=
  ⟨"市、越城区人民政府", .duty, "采取措施提升古城周边区域的居住、教育、科研、文化、卫生、体育等公共服务功能，疏解和合理控制古城人口密度"⟩
theorem rule_d94837381a7b_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_d94837381a7b_29 s allSeen xs = positive check_d94837381a7b_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d94837381a7b_29 x) ∧
    (review check_d94837381a7b_29 s allSeen xs = negative check_d94837381a7b_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d94837381a7b_29 xs = .no) :=
  ⟨positive_iff check_d94837381a7b_29 s allSeen xs, negative_iff check_d94837381a7b_29 s allSeen xs⟩
example : tests check_d94837381a7b_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第八十五条（节选）　市人民代表大会常务委员会应当在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构及省人民代表大会常务委员会。
义务履行逐份记录核对
-/
def check_b74a5cc24ea3_85 : Rule :=
  ⟨"市人民代表大会常务委员会", .duty, "在两个月内将是否修改或者废止的意见报全国人民代表大会宪法和法律委员会、有关的专门委员会、常务委员会工作机构及省人民代表大会常务委员会"⟩
theorem rule_b74a5cc24ea3_85 (s allSeen : Fact) (xs : List Entry) :
    (review check_b74a5cc24ea3_85 s allSeen xs = positive check_b74a5cc24ea3_85.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b74a5cc24ea3_85 x) ∧
    (review check_b74a5cc24ea3_85 s allSeen xs = negative check_b74a5cc24ea3_85.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b74a5cc24ea3_85 xs = .no) :=
  ⟨positive_iff check_b74a5cc24ea3_85 s allSeen xs, negative_iff check_b74a5cc24ea3_85 s allSeen xs⟩
example : tests check_b74a5cc24ea3_85 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

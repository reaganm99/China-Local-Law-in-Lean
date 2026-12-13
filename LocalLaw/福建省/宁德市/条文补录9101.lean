import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第七条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用本市的地方性法规的部分规定，并报请省人民代表大会常务委员会批准后公布执行。
可选行为逐份记录核对
-/
def check_be098a8d2e5b_7 : Rule :=
  ⟨"市人民代表大会及其常务委员会", .permission, "根据改革发展的需要，决定就特定事项授权在一定期限内在部分地方暂时调整或者暂时停止适用本市的地方性法规的部分规定，并报请省人民代表大会常务委员会批准后公布执行"⟩
theorem rule_be098a8d2e5b_7 (s allSeen : Fact) (xs : List Entry) :
    (review check_be098a8d2e5b_7 s allSeen xs = positive check_be098a8d2e5b_7.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_be098a8d2e5b_7 x) ∧
    (review check_be098a8d2e5b_7 s allSeen xs = negative check_be098a8d2e5b_7.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_be098a8d2e5b_7 xs = .no) :=
  ⟨positive_iff check_be098a8d2e5b_7 s allSeen xs, negative_iff check_be098a8d2e5b_7 s allSeen xs⟩
example : tests check_be098a8d2e5b_7 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

/- 《宁德市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128285d996b2c
原文节选
第二十二条（节选）　畲族非物质文化遗产代表性项目的代表性传承人、代表性项目保护单位应当走进学校、乡村、社区，传播畲族文化。
义务履行逐份记录核对
-/
def check_d8a11a7b0d59_22 : Rule :=
  ⟨"畲族非物质文化遗产代表性项目的代表性传承人、代表性项目保护单位", .duty, "走进学校、乡村、社区，传播畲族文化"⟩
theorem rule_d8a11a7b0d59_22 (s allSeen : Fact) (xs : List Entry) :
    (review check_d8a11a7b0d59_22 s allSeen xs = positive check_d8a11a7b0d59_22.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d8a11a7b0d59_22 x) ∧
    (review check_d8a11a7b0d59_22 s allSeen xs = negative check_d8a11a7b0d59_22.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d8a11a7b0d59_22 xs = .no) :=
  ⟨positive_iff check_d8a11a7b0d59_22 s allSeen xs, negative_iff check_d8a11a7b0d59_22 s allSeen xs⟩
example : tests check_d8a11a7b0d59_22 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

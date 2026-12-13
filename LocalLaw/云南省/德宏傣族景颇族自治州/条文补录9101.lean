import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《德宏傣族景颇族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196602a760f0a42
原文节选
第九条（节选）　常务委员会应当于每届任期的第一年制定本届立法规划，每年的第四季度制定下一年度立法计划。
义务履行逐份记录核对
-/
def check_888f755b0196_9 : Rule :=
  ⟨"常务委员会", .duty, "于每届任期的第一年制定本届立法规划，每年的第四季度制定下一年度立法计划"⟩
theorem rule_888f755b0196_9 (s allSeen : Fact) (xs : List Entry) :
    (review check_888f755b0196_9 s allSeen xs = positive check_888f755b0196_9.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_888f755b0196_9 x) ∧
    (review check_888f755b0196_9 s allSeen xs = negative check_888f755b0196_9.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_888f755b0196_9 xs = .no) :=
  ⟨positive_iff check_888f755b0196_9 s allSeen xs, negative_iff check_888f755b0196_9 s allSeen xs⟩
example : tests check_888f755b0196_9 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

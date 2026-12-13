import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《平凉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192fb6a1b946b42
原文节选
第二十五条（节选）　国家机关、人民团体、企事业单位、社会组织应当将文明行为纳入职业规范要求。
义务履行逐份记录核对
-/
def check_b9227ab85a19_25 : Rule :=
  ⟨"国家机关、人民团体、企事业单位、社会组织", .duty, "将文明行为纳入职业规范要求"⟩
theorem rule_b9227ab85a19_25 (s allSeen : Fact) (xs : List Entry) :
    (review check_b9227ab85a19_25 s allSeen xs = positive check_b9227ab85a19_25.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b9227ab85a19_25 x) ∧
    (review check_b9227ab85a19_25 s allSeen xs = negative check_b9227ab85a19_25.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b9227ab85a19_25 xs = .no) :=
  ⟨positive_iff check_b9227ab85a19_25 s allSeen xs, negative_iff check_b9227ab85a19_25 s allSeen xs⟩
example : tests check_b9227ab85a19_25 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

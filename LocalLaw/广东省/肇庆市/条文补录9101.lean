import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第十三条（节选）　市人民代表大会有关的专门委员会、常务委员会有关工作机构应当分别对立法建议项目进行初步审查，提出是否列入立法规划和立法计划的意见。
义务履行逐份记录核对
-/
def check_b2c79f8cedf7_13 : Rule :=
  ⟨"市人民代表大会有关的专门委员会、常务委员会有关工作机构", .duty, "分别对立法建议项目进行初步审查，提出是否列入立法规划和立法计划的意见"⟩
theorem rule_b2c79f8cedf7_13 (s allSeen : Fact) (xs : List Entry) :
    (review check_b2c79f8cedf7_13 s allSeen xs = positive check_b2c79f8cedf7_13.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_b2c79f8cedf7_13 x) ∧
    (review check_b2c79f8cedf7_13 s allSeen xs = negative check_b2c79f8cedf7_13.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_b2c79f8cedf7_13 xs = .no) :=
  ⟨positive_iff check_b2c79f8cedf7_13 s allSeen xs, negative_iff check_b2c79f8cedf7_13 s allSeen xs⟩
example : tests check_b2c79f8cedf7_13 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

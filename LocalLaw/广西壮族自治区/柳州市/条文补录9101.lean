import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《柳州市职业教育产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdc99ca30c68
原文节选
第二十一条（节选）　市、县（区）人民政府教育、人力资源社会保障等有关部门应当把劳模精神、劳动精神、工匠精神融入职业教育全过程，坚持立德树人、德技并修，培养高素质技术技能人才。
义务履行逐份记录核对
-/
def check_e7f245f3fbe7_21 : Rule :=
  ⟨"市、县（区）人民政府教育、人力资源社会保障等有关部门", .duty, "把劳模精神、劳动精神、工匠精神融入职业教育全过程，坚持立德树人、德技并修，培养高素质技术技能人才"⟩
theorem rule_e7f245f3fbe7_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_e7f245f3fbe7_21 s allSeen xs = positive check_e7f245f3fbe7_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e7f245f3fbe7_21 x) ∧
    (review check_e7f245f3fbe7_21 s allSeen xs = negative check_e7f245f3fbe7_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e7f245f3fbe7_21 xs = .no) :=
  ⟨positive_iff check_e7f245f3fbe7_21 s allSeen xs, negative_iff check_e7f245f3fbe7_21 s allSeen xs⟩
example : tests check_e7f245f3fbe7_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

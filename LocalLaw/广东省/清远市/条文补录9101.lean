import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第五条（节选）　国家机关、企业事业单位、人民团体、村民委员会、居民委员会和其他社会组织，应当支持、参与、规范和引导文明行为促进工作。
义务履行逐份记录核对
-/
def check_d5f9d5512713_5 : Rule :=
  ⟨"国家机关、企业事业单位、人民团体、村民委员会、居民委员会和其他社会组织", .duty, "支持、参与、规范和引导文明行为促进工作"⟩
theorem rule_d5f9d5512713_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_d5f9d5512713_5 s allSeen xs = positive check_d5f9d5512713_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_d5f9d5512713_5 x) ∧
    (review check_d5f9d5512713_5 s allSeen xs = negative check_d5f9d5512713_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_d5f9d5512713_5 xs = .no) :=
  ⟨positive_iff check_d5f9d5512713_5 s allSeen xs, negative_iff check_d5f9d5512713_5 s allSeen xs⟩
example : tests check_d5f9d5512713_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

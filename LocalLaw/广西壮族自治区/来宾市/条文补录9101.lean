import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第五条（节选）　北之江流域街道办事处、村民委员会、居民委员会应当协助、配合上级人民政府及其有关部门做好本管理区域内北之江流域水资源保护工作。
义务履行逐份记录核对
-/
def check_657404751534_5 : Rule :=
  ⟨"北之江流域街道办事处、村民委员会、居民委员会", .duty, "协助、配合上级人民政府及其有关部门做好本管理区域内北之江流域水资源保护工作"⟩
theorem rule_657404751534_5 (s allSeen : Fact) (xs : List Entry) :
    (review check_657404751534_5 s allSeen xs = positive check_657404751534_5.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_657404751534_5 x) ∧
    (review check_657404751534_5 s allSeen xs = negative check_657404751534_5.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_657404751534_5 xs = .no) :=
  ⟨positive_iff check_657404751534_5 s allSeen xs, negative_iff check_657404751534_5 s allSeen xs⟩
example : tests check_657404751534_5 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

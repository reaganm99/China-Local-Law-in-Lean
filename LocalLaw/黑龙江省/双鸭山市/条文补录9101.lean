import LocalLaw.RecordSets

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第二十九条（节选）　物业服务企业应当于每年第一季度公示上一年度物业服务合同履行、物业服务评定等级、物业服务项目收支情况及本年度物业服务项目收支预算。
义务履行逐份记录核对
-/
def check_a18a1f7e6601_29 : Rule :=
  ⟨"物业服务企业", .duty, "于每年第一季度公示上一年度物业服务合同履行、物业服务评定等级、物业服务项目收支情况及本年度物业服务项目收支预算"⟩
theorem rule_a18a1f7e6601_29 (s allSeen : Fact) (xs : List Entry) :
    (review check_a18a1f7e6601_29 s allSeen xs = positive check_a18a1f7e6601_29.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_a18a1f7e6601_29 x) ∧
    (review check_a18a1f7e6601_29 s allSeen xs = negative check_a18a1f7e6601_29.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_a18a1f7e6601_29 xs = .no) :=
  ⟨positive_iff check_a18a1f7e6601_29 s allSeen xs, negative_iff check_a18a1f7e6601_29 s allSeen xs⟩
example : tests check_a18a1f7e6601_29 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

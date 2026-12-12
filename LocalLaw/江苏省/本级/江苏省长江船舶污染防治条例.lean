import Std

/- 《江苏省长江船舶污染防治条例》
江苏省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
-/

namespace LocalLaw.«江苏省».«本级».«江苏省长江船舶污染防治条例»

/- 原文
第十二条　沿江设区的市、县（市、区）人民政府应当统筹规划建设船舶污染物、废弃物的接收、转运和处置设施，每两年评估一次船舶污染物、废弃物接收、转运和处置能力，并根据评估结果动态调整完善接收、转运和处置设施。
沿江县级以上地方人民政府应当对船舶洗舱站和水上绿色综合服务区等港口综合保障体系建设和运行管理，给予必要的资金支持和政策扶持。
-/

/- 第一款的定期评估。沿江设区的市、县级人民政府每两年评估一次相关接收、转运和处置能力，以距上一次评估的整年数表示周期 -/
def capacityAssessmentDue (coveredGovernment : Bool) (yearsSinceAssessment : Nat) : Prop :=
  coveredGovernment = true ∧ 2 ≤ yearsSinceAssessment

theorem biennial_capacity_assessment_due (yearsSinceAssessment : Nat) :
    capacityAssessmentDue true yearsSinceAssessment ↔ 2 ≤ yearsSinceAssessment := by
  simp [capacityAssessmentDue]

example : capacityAssessmentDue true 2 := by
  unfold capacityAssessmentDue
  decide
example : ¬ capacityAssessmentDue true 1 := by
  unfold capacityAssessmentDue
  decide
example : ¬ capacityAssessmentDue false 3 := by
  unfold capacityAssessmentDue
  decide

/- 原文
第六十六条　违反国家规定造成长江水域生态环境损害的，国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和有关费用。
违反国家规定造成长江水域生态环境损害，需要修复、赔偿的，省、设区的市人民政府或者其指定的部门、机构应当与造成环境污染和生态破坏的企业事业单位和其他生产经营者就损害赔偿进行磋商。
地方人民政府依法获得的生态环境损害赔偿资金，按照国家有关规定管理和使用。
-/

/- 第一款的生态环境损害请求权。违反国家规定并造成长江水域生态环境损害时，国家规定的机关或者法律规定的组织有权请求侵权人承担修复责任、赔偿损失和有关费用 -/
def hasRestorationClaim
    (violation causedYangtzeDamage designatedAgency statutoryOrganization : Bool) : Bool :=
  violation && causedYangtzeDamage && (designatedAgency || statutoryOrganization)

theorem restoration_claim_requires_eligible_claimant
    (violation causedYangtzeDamage designatedAgency statutoryOrganization : Bool)
    (claim : hasRestorationClaim violation causedYangtzeDamage designatedAgency
      statutoryOrganization = true) :
    designatedAgency = true ∨ statutoryOrganization = true := by
  cases violation <;> cases causedYangtzeDamage <;> cases designatedAgency <;>
    cases statutoryOrganization <;> simp_all [hasRestorationClaim]

example : hasRestorationClaim true true false true = true := by decide
example : hasRestorationClaim true true false false = false := by decide
example : hasRestorationClaim true false true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省长江船舶污染防治条例»

import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第四十三条（节选）　外来投资企业因重大自然灾害、重大疫情等不可抗力因素，导致生产经营活动遭受重大损失的，在各种救济、救助方面，享受与本省同类企业同等的待遇。
外来投资企业享受同等救济的条件
-/
-- 具有不可抗力事实且因此遭受重大生产经营损失时，在救济和救助方面适用本省同类企业待遇。
def appliesTo_29ddc9b31494_43 (externalInvestmentCompany forceMajeure causedMajorOperationalLoss : Bool) : Bool :=
  externalInvestmentCompany && forceMajeure && causedMajorOperationalLoss
theorem rule_29ddc9b31494_43 : appliesTo_29ddc9b31494_43 true true true = true ∧ appliesTo_29ddc9b31494_43 false true true = false := by decide
example : appliesTo_29ddc9b31494_43 true true true = true := by decide
example : appliesTo_29ddc9b31494_43 false true true = false := by decide
example : appliesTo_29ddc9b31494_43 true false true = false := by decide
example : appliesTo_29ddc9b31494_43 true true false = false := by decide

end LocalLaw.Supplement

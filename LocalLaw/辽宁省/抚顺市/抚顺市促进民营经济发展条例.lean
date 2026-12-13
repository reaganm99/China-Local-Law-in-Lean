import Std

/- 《抚顺市促进民营经济发展条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2019-11-28，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710f5488430ff9
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市促进民营经济发展条例»

/- 原文
第三十七条　民营经济组织采取欺诈手段骗取享受本市规定的优惠政策的，应当退回已获资金，并自行为发生之日起五年内不再享受本市的优惠政策；涉嫌犯罪的，依法追究刑事责任。
-/

/- 骗取市级优惠政策的资金返还及五年限制。骗取享受本市优惠政策触发返还已获资金，五年限制自行为发生之日起计算，末日由适用的日历规则另行确定 -/
def MustReturnPreferentialFunds (obtainedCityPolicyByFraud : Bool) : Prop :=
  obtainedCityPolicyByFraud = true

def WithinFraudRestriction (obtainedCityPolicyByFraud : Bool)
    (actDay lastRestrictedDay queryDay : Nat) : Prop :=
  obtainedCityPolicyByFraud = true ∧ actDay ≤ queryDay ∧ queryDay ≤ lastRestrictedDay

theorem fraud_restriction_ends_after_last_restricted_day (fraud : Bool)
    (actDay lastRestrictedDay : Nat) :
    ¬ WithinFraudRestriction fraud actDay lastRestrictedDay (lastRestrictedDay + 1) := by
  simp [WithinFraudRestriction]

example : MustReturnPreferentialFunds true ∧ WithinFraudRestriction true 1 1827 1827 := by
  simp [MustReturnPreferentialFunds, WithinFraudRestriction]

example : ¬ WithinFraudRestriction false 1 1827 1826 := by
  simp [WithinFraudRestriction]

/- 原文
第三十八条　本条例规定给予民营经济组织的各项支持、奖励、服务等政策措施，市、县(区)人民政府应当在本条例颁布实施后六个月内制定完成具体实施细则。
-/

/- 支持、奖励及服务等政策措施的实施细则期限。对本条例规定的政策措施，市、县（区）政府须在颁布实施后六个月内制定完成具体实施细则 -/
def ImplementingRulesTimely (promulgatedAndEffectiveDay sixMonthDeadline completionDay : Nat) :
    Prop :=
  promulgatedAndEffectiveDay ≤ completionDay ∧ completionDay ≤ sixMonthDeadline

theorem implementing_rules_can_finish_on_deadline {start deadline : Nat}
    (deadlineAfterStart : start ≤ deadline) : ImplementingRulesTimely start deadline deadline :=
  ⟨deadlineAfterStart, Nat.le_refl deadline⟩

example : ImplementingRulesTimely 1 183 180 := by
  simp [ImplementingRulesTimely]

example : ¬ ImplementingRulesTimely 1 183 184 := by
  simp [ImplementingRulesTimely]

end LocalLaw.«辽宁省».«抚顺市».«抚顺市促进民营经济发展条例»

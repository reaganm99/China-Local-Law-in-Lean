import Std

/- 《四川省人民代表大会常务委员会关于政府规章设定罚款限额的规定》
四川省人民代表大会常务委员会 · 索引公布日 2017-07-27，施行日 2017-07-27
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287e68bf38f9
-/

namespace LocalLaw.«四川省».«本级».«四川省人民代表大会常务委员会关于政府规章设定罚款限额的规定»

/- 原文
第二条　省人民政府、设区的市和自治州人民政府规章，对违反行政管理秩序的行为设定罚款的限额，适用本规定。
-/

/- 罚款设定限额的适用范围。省、设区的市和自治州人民政府规章对违反行政管理秩序的行为设定罚款时，适用本规定的限额。 -/
inductive RuleIssuer where
  | provincialGovernment | cityWithDistrictsGovernment | autonomousPrefectureGovernment | other

def fineLimitApplies (issuer : RuleIssuer) (governmentRule fineForAdministrativeViolation : Bool) : Bool :=
  let coveredIssuer := match issuer with
    | .provincialGovernment | .cityWithDistrictsGovernment | .autonomousPrefectureGovernment => true
    | .other => false
  coveredIssuer && governmentRule && fineForAdministrativeViolation

theorem cityRuleOutsideScopeWithoutCoveredFine :
    fineLimitApplies .cityWithDistrictsGovernment true false = false := rfl

example : fineLimitApplies .autonomousPrefectureGovernment true true = true := rfl
example : fineLimitApplies .other true true = false := rfl

/- 原文
第三条　政府规章对违反行政管理秩序的行为设定罚款不得超过一万元；对危害公共安全、生态环境保护、人身健康、生命财产安全等严重违反行政管理秩序的行为设定罚款不得超过十万元。
-/

/- 罚款设定金额。一般违反行政管理秩序的行为适用一万元上限，属于条文所称严重情形的行为适用十万元上限。 -/
def fineAmountWithinLimit (seriousViolation : Bool) (yuan : Nat) : Prop :=
  yuan ≤ if seriousViolation then 100000 else 10000

theorem aboveTenThousandRequiresSeriousViolation {serious : Bool} {yuan : Nat}
    (h : fineAmountWithinLimit serious yuan) (above : 10000 < yuan) : serious = true := by
  cases serious
  · exact False.elim (Nat.not_lt_of_ge h above)
  · rfl

example : fineAmountWithinLimit false 10000 := by unfold fineAmountWithinLimit; decide
example : ¬ fineAmountWithinLimit false 10001 := by unfold fineAmountWithinLimit; decide
example : fineAmountWithinLimit true 100000 := by unfold fineAmountWithinLimit; decide
example : ¬ fineAmountWithinLimit true 100001 := by unfold fineAmountWithinLimit; decide

end LocalLaw.«四川省».«本级».«四川省人民代表大会常务委员会关于政府规章设定罚款限额的规定»

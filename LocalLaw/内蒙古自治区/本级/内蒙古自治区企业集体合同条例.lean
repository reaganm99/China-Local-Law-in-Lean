import Std

/- 《内蒙古自治区企业集体合同条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4c23dfa87e9c
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业集体合同条例»

/- 原文
第九条　集体合同规定的劳动条件、劳动报酬等标准不得低于国家或者自治区人民政府规定的最低标准。
双方可以根据企业实际签订综合性集体合同或者单项集体合同。
集体合同的期限为一至三年。
-/

/- 最低标准与合同期限。劳动条件和劳动报酬分别达到适用的最低标准，合同期限为一至三年。 -/
def standardsAndTerm (conditionsMet payMet : Bool) (years : Nat) : Bool :=
  conditionsMet && payMet && decide (1 ≤ years ∧ years ≤ 3)

theorem standardsAndTerm_iff (conditionsMet payMet : Bool) (years : Nat) :
    standardsAndTerm conditionsMet payMet years = true ↔
      conditionsMet = true ∧ payMet = true ∧ 1 ≤ years ∧ years ≤ 3 := by
  simp [standardsAndTerm, and_assoc]

example : standardsAndTerm true true 3 = true := by decide
example : standardsAndTerm true true 4 = false := by decide
example : standardsAndTerm true false 2 = false := by decide

/- 原文
第三十三条　因当事人一方的过错造成集体合同不能履行或者部分不能履行的，有过错的一方除应当继续履行集体合同外，还应当承担相应的违约责任，造成损失的，承担赔偿责任。
-/

/- 过错致不能履行的责任。一方有过错并造成全部或部分不能履行时，该方继续履行并承担相应违约责任，造成损失的还承担赔偿责任。 -/
def breachCausedByFault (atFault totalFailure partialFailure : Bool) : Bool :=
  atFault && (totalFailure || partialFailure)

def compensation (atFault totalFailure partialFailure causedLoss : Bool) : Bool :=
  breachCausedByFault atFault totalFailure partialFailure && causedLoss

theorem compensation_iff (atFault totalFailure partialFailure causedLoss : Bool) :
    compensation atFault totalFailure partialFailure causedLoss = true ↔
      atFault = true ∧ (totalFailure = true ∨ partialFailure = true) ∧ causedLoss = true := by
  simp [compensation, breachCausedByFault, and_assoc]

example : compensation true false true true = true := by decide
example : breachCausedByFault true true false = true ∧
    compensation true true false false = false := by decide
example : compensation false true false true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区企业集体合同条例»

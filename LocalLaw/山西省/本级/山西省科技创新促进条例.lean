import Std

/- 《山西省科技创新促进条例》
山西省人民代表大会常务委员会 · 索引公布日 2017-09-29，施行日 2017-12-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6f9470b0
-/

namespace LocalLaw.«山西省».«本级».«山西省科技创新促进条例»

/- 原文
第二十条　科技计划（专项、基金等）项目实施期间，年度结余资金可以结转下一年度继续使用。项目通过验收后，结余资金在两年内由项目承担单位统筹安排，用于科研活动的直接支出，两年后仍有剩余的，按规定收回。
-/

/- 通过验收后的科技计划项目结余资金。两年内由项目承担单位统筹安排用于科研活动的直接支出，两年后仍有结余则按规定收回 -/
def requiresRecovery (accepted : Bool) (elapsedYears remainingFunds : Nat) : Prop :=
  accepted = true ∧ 2 < elapsedYears ∧ 0 < remainingFunds

theorem recoverAfterTwoYearsIffBalanceRemains (elapsedYears remainingFunds : Nat)
    (h : 2 < elapsedYears) :
    requiresRecovery true elapsedYears remainingFunds ↔ 0 < remainingFunds := by
  simp [requiresRecovery, h]

example : requiresRecovery true 3 1 := by unfold requiresRecovery; decide
example : ¬ requiresRecovery true 3 0 := by unfold requiresRecovery; decide
example : ¬ requiresRecovery true 2 1 := by unfold requiresRecovery; decide

/- 原文
第二十四条　具有实用价值的科技成果形成后一年以上没有转让、许可他人使用或者作价投资的，在不改变职务成果权属的前提下，科研人员可以与本单位签订协议，实施该项科技成果的转化，并享有协议约定的权益。
-/

/- 职务科技成果的协议转化。以有实用价值、满一年未转让许可或作价投资且权属不变作为与本单位签订转化协议的条件 -/
def mayAgreeToTransform (practical : Bool) (elapsedMonths : Nat)
    (transferred licensed invested ownershipUnchanged : Bool) : Prop :=
  practical = true ∧ 12 ≤ elapsedMonths ∧ transferred = false ∧ licensed = false ∧
    invested = false ∧ ownershipUnchanged = true

theorem priorLicenseBlocksAgreementRoute (practical : Bool) (elapsedMonths : Nat)
    (transferred invested ownershipUnchanged : Bool) :
    ¬ mayAgreeToTransform practical elapsedMonths transferred true invested ownershipUnchanged := by
  simp [mayAgreeToTransform]

example : mayAgreeToTransform true 12 false false false true := by
  unfold mayAgreeToTransform
  decide

example : ¬ mayAgreeToTransform true 11 false false false true := by
  unfold mayAgreeToTransform
  decide

end LocalLaw.«山西省».«本级».«山西省科技创新促进条例»

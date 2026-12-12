import Std

/- 《洛阳市夏玉米制种管理条例》
洛阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161284b17f709ee
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b17f709ee
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例»

/- 原文
第五条　市、县（市、区）人民政府对符合下列条件之一的，给予表彰和奖励：\
（一）年制种面积达一万亩以上的；\
（二）选育的新品种通过审定的；\
（三）新品种前三年内任何一年制种面积达三千亩以上的。
-/

/- 表彰和奖励条件。年制种面积达到一万亩、新品种通过审定，或新品种前三年任一年制种面积达到三千亩，三项符合其一即可。 -/
def awardEligible (annualArea : Nat) (approved : Bool)
    (firstYear secondYear thirdYear : Nat) : Prop :=
  10000 ≤ annualArea ∨ approved = true ∨
    3000 ≤ firstYear ∨ 3000 ≤ secondYear ∨ 3000 ≤ thirdYear

theorem award_iff_total_area_when_other_criteria_fail
    (annualArea firstYear secondYear thirdYear : Nat)
    (h₁ : firstYear < 3000) (h₂ : secondYear < 3000)
    (h₃ : thirdYear < 3000) :
    awardEligible annualArea false firstYear secondYear thirdYear ↔
      10000 ≤ annualArea := by
  simp [awardEligible, Nat.not_le_of_gt h₁, Nat.not_le_of_gt h₂, Nat.not_le_of_gt h₃]

example : awardEligible 9999 false 2999 3000 2999 := by
  unfold awardEligible
  decide
example : ¬ awardEligible 9999 false 2999 2999 2999 := by
  unfold awardEligible
  decide

/- 原文
第十二条　在种子生产隔离区内不得种植其它品种的玉米。\
因限制农户或经济组织在种子生产隔离区内种植其他品种的玉米而给其造成损失的，种子生产者应当予以补偿。
-/

/- 隔离区限制种植造成损失的补偿。对农户或经济组织在种子生产隔离区内种植其他品种玉米的限制，如因此造成损失，种子生产者负补偿义务。 -/
def compensationRequired
    (isFarmerOrEconomicOrganization restrictsOtherCornInIsolationZone
      lossCausedByRestriction : Bool) : Prop :=
  isFarmerOrEconomicOrganization = true ∧
    restrictsOtherCornInIsolationZone = true ∧ lossCausedByRestriction = true

theorem no_compensation_without_caused_loss (eligible restricted : Bool) :
    ¬ compensationRequired eligible restricted false := by
  simp [compensationRequired]

example : compensationRequired true true true := by
  unfold compensationRequired
  decide
example : ¬ compensationRequired true false true := by
  unfold compensationRequired
  decide

end LocalLaw.«河南省».«洛阳市».«洛阳市夏玉米制种管理条例»

import Std

/- 《秦皇岛市文明行为促进条例》
秦皇岛市人民代表大会常务委员会 · 索引公布日 2024-07-30，施行日 2024-07-30
https://flk.npc.gov.cn/detail?id=ff8081819150458d019169af3ade391d
-/

namespace LocalLaw.«河北省».«秦皇岛市».«秦皇岛市文明行为促进条例»

/- 原文
第八条　在本市行政区域内居住、工作、学习、旅游以及从事其他活动的个人，应当自觉遵守文明行为规范，崇尚文明行为，抵制不文明行为，在行使个人权利时，不损害他人的合法权利和自由。
-/

/- 个人文明行为义务。在本市行政区域内从事所列活动的个人，行使个人权利时不得损害他人合法权利和自由 -/
def respectsOthers (localActivity exercisingRight harmsLawfulRightsOrFreedom : Bool) : Bool :=
  !(localActivity && exercisingRight && harmsLawfulRightsOrFreedom)

theorem localExerciseMustRespectOthers (harms : Bool) :
    respectsOthers true true harms = !harms := by
  rfl

example : respectsOthers true true false = true := by decide
example : respectsOthers true true true = false := by decide
example : respectsOthers false true true = true := by decide

/- 原文
第三十六条　违反本条例规定，携犬出户不束犬（绳）链的，由公安机关或者市、县（区）人民政府确定的其他行政主管部门处警告，并处五十元以上二百元以下罚款；携犬出户不清犬便的，由城管执法行政主管部门或者市、县（区）人民政府确定的其他行政主管部门责令改正，拒不改正的，处五十元以上二百元以下罚款。
-/

/- 携犬出户不清理犬便的罚款分支。携犬出户不清犬便，应责令改正。拒不改正的，处五十元以上二百元以下罚款 -/
def wasteFineApplies (outsideWithDog wasteUncollected refusedCorrection : Bool)
    (yuan : Nat) : Prop :=
  outsideWithDog = true ∧ wasteUncollected = true ∧ refusedCorrection = true ∧
    50 ≤ yuan ∧ yuan ≤ 200

theorem refusalRequiredForWasteFine (outsideWithDog wasteUncollected refusedCorrection : Bool)
    (yuan : Nat) (h : wasteFineApplies outsideWithDog wasteUncollected refusedCorrection yuan) :
    refusedCorrection = true ∧ 50 ≤ yuan ∧ yuan ≤ 200 :=
  h.2.2

example : wasteFineApplies true true true 50 := by unfold wasteFineApplies; decide
example : wasteFineApplies true true true 200 := by unfold wasteFineApplies; decide
example : ¬ wasteFineApplies true true true 201 := by unfold wasteFineApplies; decide
example : ¬ wasteFineApplies true true false 50 := by unfold wasteFineApplies; decide

end LocalLaw.«河北省».«秦皇岛市».«秦皇岛市文明行为促进条例»

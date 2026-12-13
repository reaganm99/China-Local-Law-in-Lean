import Std

/- 《内蒙古自治区农村牧区公路条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-07-24，施行日 2025-09-15
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a1c8a9732f73
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农村牧区公路条例»

/- 原文
第十六条　农村牧区公路建设项目按照规模、功能、技术复杂程度等因素，分为重要农村牧区公路建设项目和一般农村牧区公路建设项目。技术等级二级以上农村牧区公路建设项目和隧道、大型桥梁建设项目为重要农村牧区公路建设项目，其他项目为一般农村牧区公路建设项目。
重要农村牧区公路建设项目应当按照国家规定的基本建设程序和有关规定进行。一般农村牧区公路建设项目可以简化建设程序实施。
-/

/- 重要项目。二级及以上公路项目、隧道项目或大型桥梁项目属于重要项目，适用国家规定的基本建设程序 -/
def majorRoadProject (gradeAtLeastSecond tunnel largeBridge : Bool) : Bool :=
  gradeAtLeastSecond || tunnel || largeBridge

theorem tunnelIsMajor (gradeAtLeastSecond largeBridge : Bool) :
    majorRoadProject gradeAtLeastSecond true largeBridge = true := by
  simp [majorRoadProject]

example : majorRoadProject false false true = true := by decide
example : majorRoadProject false false false = false := by decide

/- 原文
第五十九条　违反本条例规定，造成农村牧区公路及其附属设施损坏的，应当按照不低于原技术标准予以修复，或者按照损毁程度予以赔偿。
-/

/- 违反条例造成公路及附属设施损坏。适用本条时，可按不低于原技术标准修复，或按损毁程度赔偿 -/
def completesDamageRemedy (originalStandard repairedStandard : Nat)
    (compensatesByDamage : Bool) : Prop :=
  originalStandard ≤ repairedStandard ∨ compensatesByDamage = true

theorem belowStandardRequiresCompensation (original repaired : Nat) (compensated : Bool)
    (below : repaired < original) (remedy : completesDamageRemedy original repaired compensated) :
    compensated = true :=
  remedy.resolve_left (Nat.not_le_of_gt below)

example : completesDamageRemedy 4 3 true := by unfold completesDamageRemedy; decide
example : completesDamageRemedy 4 4 false := by unfold completesDamageRemedy; decide
example : ¬ completesDamageRemedy 4 3 false := by unfold completesDamageRemedy; decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区农村牧区公路条例»

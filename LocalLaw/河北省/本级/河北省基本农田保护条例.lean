import Std

/- 《河北省基本农田保护条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612877f96d35e6
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
-/

namespace LocalLaw.«河北省».«本级».«河北省基本农田保护条例»

/- 原文
第六条　全省划定的基本农田应当占耕地总面积的百分之八十以上。各级人民政府土地利用总体规划所确定的基本农田面积，不得低于上一级人民政府土地利用总体规划所确定的控制指标。
-/

/- 省级划定面积比例和各级规划面积下限。省级划定面积至少为全省耕地总面积的百分之八十，各级规划面积不得低于其上一级规划控制指标 -/
def AreaRequirements (designated total planned quota : Nat) : Prop :=
  5 * designated ≥ 4 * total ∧ planned ≥ quota

theorem areaRequirementAtExactShare (designated total planned quota : Nat)
    (h : 5 * designated = 4 * total) :
    AreaRequirements designated total planned quota ↔ planned ≥ quota := by
  constructor
  · exact And.right
  · intro hQuota
    exact ⟨Nat.le_of_eq h.symm, hQuota⟩

example : AreaRequirements 80 100 24 24 := by unfold AreaRequirements; decide
example : ¬ AreaRequirements 79 100 25 24 := by unfold AreaRequirements; decide
example : ¬ AreaRequirements 80 100 23 24 := by unfold AreaRequirements; decide

/- 原文
第八条　下列耕地不得划入基本农田保护区：
（一）土地利用总体规划确定的城市、集镇和村庄建设用地范围内的耕地；
（二）因保护和改善生态环境需要退耕还林、还草、还湖的耕地。
因保护和改善生态环境已经退耕还林、还草、还湖的耕地，不再计入耕地面积。
-/

/- 不得划入保护区的两类耕地及退耕后的面积统计。规划确定的城乡建设用地范围内耕地或因生态保护改善需要退耕的耕地不得划入。已经按该目的退耕还林、还草、还湖的土地不再计入耕地面积 -/
def designationBarred (inPlannedSettlementConstruction needsEcologicalConversion : Bool) : Bool :=
  inPlannedSettlementConstruction || needsEcologicalConversion

def includedInCultivatedArea (completedEcologicalConversion : Bool) : Bool :=
  !completedEcologicalConversion

theorem completedEcologicalConversionExcludesArea (construction needed completed : Bool)
    (h : completed = true) :
    designationBarred construction needed = false →
      includedInCultivatedArea completed = false := by
  simp [includedInCultivatedArea, h]

example : designationBarred true false = true := by decide
example : designationBarred false true = true := by decide
example : designationBarred false false = false := by decide
example : includedInCultivatedArea true = false := by decide

end LocalLaw.«河北省».«本级».«河北省基本农田保护条例»

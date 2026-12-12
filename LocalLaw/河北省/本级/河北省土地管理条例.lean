import Std

/- 《河北省土地管理条例》
河北省人民代表大会常务委员会 · 索引公布日 2022-03-30，施行日 2022-06-01
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
-/

namespace LocalLaw.«河北省».«本级».«河北省土地管理条例»

/- 原文
第二十八条　征收下列土地的，报国务院批准：
（一）永久基本农田；
（二）永久基本农田以外的耕地超过三十五公顷的；
（三）其他土地超过七十公顷的。
征收前款规定以外的土地的，由省人民政府批准。
-/

/- 征地批准机关。征收永久基本农田、超过三十五公顷的其他耕地或超过七十公顷的其他土地，报国务院批准；其余报省人民政府批准 -/
def requiresStateCouncilApproval
    (includesPermanentBasicFarmland : Bool) (otherCultivatedArea otherLandArea : Rat) : Bool :=
  includesPermanentBasicFarmland || decide (35 < otherCultivatedArea) ||
    decide (70 < otherLandArea)

theorem remainingLandApprovalThreshold (otherCultivatedArea otherLandArea : Rat)
    (h : ¬ 35 < otherCultivatedArea) :
    requiresStateCouncilApproval false otherCultivatedArea otherLandArea = true ↔
      70 < otherLandArea := by
  simp [requiresStateCouncilApproval, h]

example : requiresStateCouncilApproval true 0 0 = true := by decide
example : requiresStateCouncilApproval false 35 70 = false := by decide
example : requiresStateCouncilApproval false 36 70 = true := by decide
example : requiresStateCouncilApproval false 35 71 = true := by decide

/- 原文
第五十二条　农村村民新建住宅，宅基地的用地按照下列标准执行：
（一）平原地区和山区，人均耕地不足一千平方米的县（市），每处宅基地不得超过二百平方米，人均耕地一千平方米以上的县（市），每处宅基地不得超过二百三十三平方米；
（二）坝上地区，每处宅基地不得超过四百六十七平方米。
在前款规定的限额内，设区的市、县（市、区）人民政府可以根据当地实际，制定本行政区域内的农村宅基地标准。
-/

/- 农村村民新建住宅的每处宅基地用地上限。平原与山区县市按人均耕地是否达到一千平方米分别适用二百或二百三十三平方米的上限；坝上地区上限为四百六十七平方米，地方标准须在相应限额内 -/
inductive HomesteadRegion where
  | plainOrMountain
  | bashang

def homesteadAreaCap (region : HomesteadRegion) (perCapitaFarmland : Rat) : Rat :=
  match region with
  | .plainOrMountain => if perCapitaFarmland < 1000 then 200 else 233
  | .bashang => 467

def meetsHomesteadAreaCap (region : HomesteadRegion) (perCapitaFarmland parcelArea : Rat) : Prop :=
  parcelArea ≤ homesteadAreaCap region perCapitaFarmland

theorem plainOrMountainAtHigherThreshold (perCapitaFarmland parcelArea : Rat)
    (h : ¬ perCapitaFarmland < 1000) :
    meetsHomesteadAreaCap .plainOrMountain perCapitaFarmland parcelArea ↔ parcelArea ≤ 233 := by
  simp [meetsHomesteadAreaCap, homesteadAreaCap, h]

example : meetsHomesteadAreaCap .plainOrMountain 1000 233 := by
  unfold meetsHomesteadAreaCap
  decide

example : ¬ meetsHomesteadAreaCap .plainOrMountain 999 201 := by
  unfold meetsHomesteadAreaCap
  decide

example : meetsHomesteadAreaCap .bashang 999 467 := by
  unfold meetsHomesteadAreaCap
  decide

end LocalLaw.«河北省».«本级».«河北省土地管理条例»

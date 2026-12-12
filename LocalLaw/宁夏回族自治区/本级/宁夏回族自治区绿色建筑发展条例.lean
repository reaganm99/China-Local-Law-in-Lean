import Std

/- 《宁夏回族自治区绿色建筑发展条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-09-24，施行日 2026-09-24
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区绿色建筑发展条例»

/- 原文
第八条　绿色建筑按照技术应用水平和评价要求，由低到高划分为基本级、一星级、二星级、三星级四个等级。
国土空间规划确定的城镇建设用地范围内新建民用建筑，按照绿色建筑标准进行规划、设计、建设。
使用国有资金投资或者国家融资的大型公共建筑，应当采用二星级以上绿色建筑标准进行规划、设计、建设。鼓励其他建筑按照二星级以上绿色建筑标准进行建设。
-/

/- 新建民用建筑及大型公共建筑的绿色建筑等级。用零表示基本级，一级至三级表示一至三星级，按规划区、新建民用属性和大型公共建筑资金条件确定最低等级。 -/
def minimumGreenStars (urbanConstructionLand newCivil largePublic stateFunds stateFinancing : Bool) :
    Option Nat :=
  if largePublic && (stateFunds || stateFinancing) then some 2
  else if urbanConstructionLand && newCivil then some 0
  else none

theorem state_financed_large_public_minimum (urbanConstructionLand newCivil stateFunds : Bool) :
    minimumGreenStars urbanConstructionLand newCivil true stateFunds true = some 2 := by
  cases stateFunds <;> rfl

example : minimumGreenStars true true false false false = some 0 := rfl
example : minimumGreenStars false true false true false = none := rfl

/- 原文
第二十八条　鼓励城镇集中开发建设的区域规划建设区域建筑能源供应系统、城市再生水系统和雨水综合利用系统。
规划用地面积二万平方米以上的新建建筑同步建设雨水收集利用系统。
-/

/- 新建建筑同步建设雨水收集利用系统。以规划用地面积二万平方米为含本数门槛，仅对新建建筑触发同步建设。 -/
def requiresRainwaterCollection (newBuilding : Bool) (plannedSquareMetres : Nat) : Prop :=
  newBuilding = true ∧ 20000 ≤ plannedSquareMetres

theorem new_building_at_or_above_threshold (plannedSquareMetres : Nat)
    (threshold : 20000 ≤ plannedSquareMetres) :
    requiresRainwaterCollection true plannedSquareMetres := ⟨rfl, threshold⟩

example : requiresRainwaterCollection true 20000 := by unfold requiresRainwaterCollection; decide
example : ¬ requiresRainwaterCollection true 19999 := by unfold requiresRainwaterCollection; decide
example : ¬ requiresRainwaterCollection false 25000 := by unfold requiresRainwaterCollection; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区绿色建筑发展条例»

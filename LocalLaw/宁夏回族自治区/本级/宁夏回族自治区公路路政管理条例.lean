import Std

/- 《宁夏回族自治区公路路政管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2020-06-09，施行日 2020-06-09
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公路路政管理条例»

/- 原文
第二十八条　本条例所称公路两侧建筑控制区是指公路用地外缘以外一定距离的区域，其距离的标准是：
（一）高速公路和一级公路不少于三十米；
（二）国道不少于二十米；
（三）省道不少于十五米；
（四）县道不少于十米；
（五）乡道不少于五米。
建筑控制区划定后，县级以上人民政府交通运输主管部门应当设置标桩、界桩。
-/

/- 第一款。按公路类别确定建筑控制区从公路用地外缘起算的最低距离。 -/
inductive RoadCategory where
  | expresswayOrFirstClass | national | provincial | county | township

def controlZoneMinimumMetres : RoadCategory → Nat
  | .expresswayOrFirstClass => 30
  | .national => 20
  | .provincial => 15
  | .county => 10
  | .township => 5

def meetsControlZoneMinimum (category : RoadCategory) (metres : Nat) : Prop :=
  controlZoneMinimumMetres category ≤ metres

theorem firstClassMinimumExceedsNationalByTen :
    controlZoneMinimumMetres .expresswayOrFirstClass =
      controlZoneMinimumMetres .national + 10 := rfl

example : meetsControlZoneMinimum .provincial 15 := by
  unfold meetsControlZoneMinimum controlZoneMinimumMetres
  decide
example : ¬ meetsControlZoneMinimum .provincial 14 := by
  unfold meetsControlZoneMinimum controlZoneMinimumMetres
  decide

/- 原文
第三十三条　在公路两侧的建筑物与公路路肩边缘之间填土打地坪的，应当报交通运输主管部门批准，并负责重建公路排水设施，其地坪标高必须低于公路路肩三十厘米以上。对公路路产造成损失的，应当给予补偿。
-/

/- 地坪施工条件及路产损失补偿。在建筑物与路肩边缘之间填土打地坪应经批准、重建排水设施，地坪较路肩低至少三十厘米。造成路产损失时还须补偿。 -/
def compliesWithGradingRules (approved drainageRebuilt roadPropertyLoss compensated : Prop)
    (belowShoulderCm : Nat) : Prop :=
  approved ∧ drainageRebuilt ∧ 30 ≤ belowShoulderCm ∧ (roadPropertyLoss → compensated)

theorem lossRequiresCompensation (approved rebuilt loss compensated : Prop) (depth : Nat)
    (h : compliesWithGradingRules approved rebuilt loss compensated depth)
    (damaged : loss) : compensated :=
  h.2.2.2 damaged

example : compliesWithGradingRules True True False False 30 := by
  unfold compliesWithGradingRules
  decide
example : ¬ compliesWithGradingRules True True True False 30 := by
  unfold compliesWithGradingRules
  decide
example : ¬ compliesWithGradingRules True True True True 29 := by
  unfold compliesWithGradingRules
  decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区公路路政管理条例»

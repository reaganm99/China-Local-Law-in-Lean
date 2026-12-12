import Std

/- 《浙江省土地管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e4da4705d1
-/

namespace LocalLaw.«浙江省».«本级».«浙江省土地管理条例»

/- 原文
第五十条　省人民政府分类制定地上附着物和青苗等的最低补偿标准。设区的市、县（市、区）人民政府根据实际制定本行政区域地上附着物和青苗等的具体补偿标准，但不得低于省人民政府规定的最低补偿标准。
-/

/- 地方具体补偿标准的省级下限。同类地上附着物、青苗等具体补偿标准以统一计价单位比较，不得低于该类省级最低标准。 -/
def article50MeetsCompensationFloor (provincialMinimum localStandard : Nat) : Prop :=
  provincialMinimum ≤ localStandard

theorem article50ProvincialFloorSuffices (provincialMinimum : Nat) :
    article50MeetsCompensationFloor provincialMinimum provincialMinimum :=
  Nat.le_refl provincialMinimum

example : article50MeetsCompensationFloor 40 42 := by unfold article50MeetsCompensationFloor; decide
example : ¬ article50MeetsCompensationFloor 40 39 := by unfold article50MeetsCompensationFloor; decide

/- 原文
第五十五条　农村村民一户只能拥有一处宅基地，宅基地的面积标准（包括附属用房、庭院用地），使用耕地的，最高不得超过一百二十五平方米；使用其他土地的，最高不得超过一百四十平方米；山区有条件利用荒地、荒坡的，最高不得超过一百六十平方米。
农村村民宅基地和公寓式住宅的具体标准与管理办法，由设区的市、县（市、区）人民政府按照国家和省有关规定结合当地实际制定。
-/

/- 第一款宅基地的户数与面积上限。每户最多一处，面积包括附属用房和庭院。耕地、其他土地、山区有条件利用的荒地荒坡的上限分别为125、140、160平方米。 -/
inductive Article55LandCategory where
  | cultivated
  | other
  | qualifyingMountainWasteLand

def article55AreaCeiling : Article55LandCategory → Nat
  | .cultivated => 125
  | .other => 140
  | .qualifyingMountainWasteLand => 160

def article55WithinHomesteadLimits (sites area : Nat) (category : Article55LandCategory) : Prop :=
  sites ≤ 1 ∧ area ≤ article55AreaCeiling category

theorem article55TwoSitesExceedHouseholdLimit (sites area : Nat)
    (category : Article55LandCategory) (twoOrMore : 2 ≤ sites) :
    ¬ article55WithinHomesteadLimits sites area category := by
  intro withinLimits
  have impossible : 2 ≤ 1 := Nat.le_trans twoOrMore withinLimits.1
  exact (by decide : ¬ 2 ≤ 1) impossible

example : article55WithinHomesteadLimits 1 125 .cultivated := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide
example : ¬ article55WithinHomesteadLimits 1 126 .cultivated := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide
example : article55WithinHomesteadLimits 1 160 .qualifyingMountainWasteLand := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide
example : ¬ article55WithinHomesteadLimits 1 141 .other := by
  unfold article55WithinHomesteadLimits article55AreaCeiling
  decide

end LocalLaw.«浙江省».«本级».«浙江省土地管理条例»

import Std

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
武汉市人民代表大会常务委员会 · 索引公布日 2022-06-23，施行日 2022-06-23
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市实施《中华人民共和国道路交通安全法》办法»

/- 原文
第三十八条　道路同方向划有二条以上机动车道且没有限速标志、标线的，城市道路最高时速为七十公里，城市快速路和公路最高时速为八十公里。单位、居住区内的道路，没有限速标志、标线的，最高时速为三十公里。
-/

/- 无标志标线时的分类最高时速。同向两车道以上的城市道路时速不超过七十、快速路和公路八十；无标志标线的单位和居住区道路三十 -/
inductive RoadCategory where
  | urban | urbanExpresswayOrHighway | institutionOrResidential

def defaultRoadSpeedCheck (category : RoadCategory) (marked : Bool)
    (lanes speed : Nat) : Option Bool :=
  if marked then none else
    match category with
    | .institutionOrResidential => some (decide (speed ≤ 30))
    | .urban => if 2 ≤ lanes then some (decide (speed ≤ 70)) else none
    | .urbanExpresswayOrHighway => if 2 ≤ lanes then some (decide (speed ≤ 80)) else none

theorem defaultRoadSpeedBoundaries :
    defaultRoadSpeedCheck .urban false 2 70 = some true ∧
    defaultRoadSpeedCheck .urban false 2 71 = some false ∧
    defaultRoadSpeedCheck .urbanExpresswayOrHighway false 2 80 = some true ∧
    defaultRoadSpeedCheck .institutionOrResidential false 1 31 = some false := by decide

example : defaultRoadSpeedCheck .institutionOrResidential false 1 30 = some true := by decide
example : defaultRoadSpeedCheck .urban true 2 71 = none := by decide

/- 原文
第五十二条　发生交通事故的机动车驾驶人不按照公安交管部门的要求接受酒精、国家管制的精神药品、麻醉药品检测，或者阻碍、影响检测的，公安交管部门可以认定该驾驶人承担事故全部责任，但有证据证明对方当事人也有过错的，可以减轻责任。
-/

/- 妨碍检测的责任认定。事故驾驶人不按要求检测或阻碍影响检测，交管可以认定全责，对方过错有证据时可减轻 -/
def trafficTestingLiabilityPossible (driverInAccident refusedOrObstructed : Bool) : Bool :=
  driverInAccident && refusedOrObstructed

def trafficTestingLiabilityReduction (driverInAccident refusedOrObstructed otherFaultProved : Bool) : Bool :=
  trafficTestingLiabilityPossible driverInAccident refusedOrObstructed && otherFaultProved

theorem trafficLiabilityReductionEvidence :
    trafficTestingLiabilityReduction true true true = true ∧
    trafficTestingLiabilityReduction true true false = false := by decide

example : trafficTestingLiabilityPossible true true = true := by decide
example : trafficTestingLiabilityPossible false true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市实施《中华人民共和国道路交通安全法》办法»

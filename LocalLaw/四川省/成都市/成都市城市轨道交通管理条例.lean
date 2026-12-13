import Std

/- 《成都市城市轨道交通管理条例》
成都市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
-/

namespace LocalLaw.«四川省».«成都市».«成都市城市轨道交通管理条例»

/- 原文
第十三条　城市轨道交通配套的公安警务、消防、安防、反恐、人民防空、防汛排水、便民服务等设施项目应当与城市轨道交通同步规划建设、同步投入使用。
-/

/- 城市轨道交通配建同步要求。轨道交通列明配套设施与项目同步规划建设及投用 -/
def railAncillaryFacilitiesCoordination (listedRailFacility synchronizedPlanningAndConstruction synchronizedActivation : Bool) : Bool :=
  listedRailFacility && synchronizedPlanningAndConstruction && synchronizedActivation

theorem railAncillaryFacilitiesCoordinationBoundary :
    railAncillaryFacilitiesCoordination true true true = true ∧ railAncillaryFacilitiesCoordination true true false = false := by decide

example : railAncillaryFacilitiesCoordination true true true = true := by decide
example : railAncillaryFacilitiesCoordination true true false = false := by decide

/- 原文
第四十三条　禁止乘客携带以下物品和动物乘车：
（一）爆炸性、易燃性、毒害性、腐蚀性、放射性等物品以及传染病病原体；
（二）非法持有的枪械弹药和管制器具；
（三）易污损、有严重异味、无包装易碎和尖锐的物品；
（四）运货推车、自行车、以电池为动力的代步工具（不包括残疾人等特殊人群助力车）；
（五）导盲犬、军警犬之外的其他动物；
（六）其他影响安全运营的物品。
-/

/- 携带动物乘车的禁限与例外。乘客不得携带导盲犬军警犬以外的动物乘车 -/
def prohibitedAnimalRailTransit (railPassenger carriesAnimal guideDog militaryOrPoliceDog : Bool) : Bool :=
  railPassenger && carriesAnimal && !guideDog && !militaryOrPoliceDog

theorem prohibitedAnimalRailTransitBoundary :
    prohibitedAnimalRailTransit true true false false = true ∧ prohibitedAnimalRailTransit true true true false = false := by decide

example : prohibitedAnimalRailTransit true true false false = true := by decide
example : prohibitedAnimalRailTransit true true true false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市城市轨道交通管理条例»

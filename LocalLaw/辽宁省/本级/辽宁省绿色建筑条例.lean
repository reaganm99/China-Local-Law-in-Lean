import Std

/- 《辽宁省绿色建筑条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2017-11-28，施行日 2019-02-01
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fd155918e3
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省绿色建筑条例»

/- 原文
第九条　城市、镇总体规划确定的建设用地范围内新建民用建筑(农村自建住宅除外)，应当按照绿色建筑标准进行规划建设。
-/

/- 新建民用建筑按绿色建筑标准规划建设的适用范围。位于城市或镇总体规划确定的建设用地内的新建民用建筑适用该要求，农村自建住宅除外 -/
def greenStandardApplies (inPlannedConstructionLand newCivilBuilding ruralSelfBuilt : Bool) : Bool :=
  inPlannedConstructionLand && newCivilBuilding && !ruralSelfBuilt

theorem ruralSelfBuiltHousingExcluded (inPlannedConstructionLand newCivilBuilding : Bool) :
    greenStandardApplies inPlannedConstructionLand newCivilBuilding true = false := by
  simp [greenStandardApplies]

example : greenStandardApplies true true false = true := by decide
example : greenStandardApplies false true false = false := by decide
example : greenStandardApplies true true true = false := by decide

/- 原文
第二十五条　绿色建筑的建设应当推广应用自然通风、自然采光、雨水收集、余热利用、中水回用、热回收利用和生物质能、太阳能、浅层地热能、空气能利用等先进、适用技术。
单体建筑面积超过两万平方米的新建公共建筑以及其他适合建设中水回用设施的新建民用建筑，总体建筑方案应当包括中水回用设施建设的内容。中水回用设施应当与主体工程同时设计、同时施工、同时使用。
-/

/- 总体建筑方案中的中水回用设施建设内容。新建公共建筑单体建筑面积超过二万平方米，或者属于其他适合建设中水回用设施的新建民用建筑时，总体建筑方案应包含中水回用设施建设内容 -/
def reclaimedWaterPlanRequired (newPublicBuilding otherSuitableNewCivilBuilding : Bool)
    (areaSquareMetres : Rat) : Bool :=
  (newPublicBuilding && decide (20000 < areaSquareMetres)) || otherSuitableNewCivilBuilding

theorem atMostThresholdNeedsOtherBasis (newPublicBuilding otherSuitableNewCivilBuilding : Bool)
    (areaSquareMetres : Rat) (h : areaSquareMetres ≤ 20000) :
    reclaimedWaterPlanRequired newPublicBuilding otherSuitableNewCivilBuilding areaSquareMetres =
      otherSuitableNewCivilBuilding := by
  simp [reclaimedWaterPlanRequired, Rat.not_lt.mpr h]

example : reclaimedWaterPlanRequired true false 20001 = true := by decide
example : reclaimedWaterPlanRequired true false 20000 = false := by decide
example : reclaimedWaterPlanRequired false true 15000 = true := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省绿色建筑条例»

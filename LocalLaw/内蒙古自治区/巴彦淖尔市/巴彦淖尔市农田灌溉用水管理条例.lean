import Std

/- 《巴彦淖尔市农田灌溉用水管理条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2025-08-07，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农田灌溉用水管理条例»

/- 原文
第十一条　市、旗县区人民政府应当在保障粮食安全的前提下，综合考虑本地区水资源承载能力，引导种植主体科学合理优化农作物种植结构和规模，推广区域化种植和集中连片种植，选育推广低耗水、高耐旱、增收益的农作物，降低农田灌溉耗水量。
-/

/- 市、旗县区人民政府引导优化农作物种植结构和规模。把粮食安全前提和对本地区水资源承载能力的综合考虑作为两项独立核对事项。 -/
def cropAdjustmentChecks (foodSecurity regionalWaterCapacityConsidered : Bool) : Bool :=
  foodSecurity && regionalWaterCapacityConsidered

theorem cropAdjustmentFailsWithoutWaterAssessment (foodSecurity : Bool) :
    cropAdjustmentChecks foodSecurity false = false := by
  cases foodSecurity <;> decide

example : cropAdjustmentChecks true true = true := by decide
example : cropAdjustmentChecks true false = false := by decide
example : cropAdjustmentChecks false true = false := by decide

/- 原文
第十二条　市、旗县区人民政府及其水行政、农牧主管部门和灌区管理单位应当科学有序推进不同类型水源工程建设，加大对农田灌溉设施的资金投入，根据农田灌溉用水规划、计划，加快推进灌区现代化改造，完善灌溉工程的改造配套和渠系防渗处理，强化田间工程与水源工程、骨干水利工程配套项目建设，提高灌溉水的利用效率。
-/

/- 依据农田灌溉用水规划、计划推进灌区现代化改造。分别核对改造工作是否依据农田灌溉用水规划和农田灌溉用水计划。 -/
def irrigationModernizationBasis (followsWaterUsePlanning followsWaterUsePlan : Bool) : Bool :=
  followsWaterUsePlanning && followsWaterUsePlan

theorem irrigationModernizationNeedsPlan (followsWaterUsePlan : Bool)
    (checked : irrigationModernizationBasis true followsWaterUsePlan = true) :
    followsWaterUsePlan = true := by
  simpa [irrigationModernizationBasis] using checked

example : irrigationModernizationBasis true true = true := by decide
example : irrigationModernizationBasis true false = false := by decide
example : irrigationModernizationBasis false true = false := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市农田灌溉用水管理条例»

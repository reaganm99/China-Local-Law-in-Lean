import Std

/- 《金华市大气污染防治规定》
金华市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41623c4318
-/

namespace LocalLaw.«浙江省».«金华市».«金华市大气污染防治规定»

/- 原文
第八条　对超过重点大气污染物排放总量控制指标或者未完成市人民政府下达的大气环境质量改善目标的县（市、区），市人民政府应当责令该县（市、区）人民政府主要负责人说明情况，明确整改措施和完成时限。
-/

/- 县级控制指标及改善目标。超过重点污染物排放总量控制指标或未完成市政府下达的改善目标时，市政府应责令县级政府主要负责人说明情况，明确整改措施和完成时限。 -/
def rectificationTrigger (exceedsTotalCap meetsQualityGoal : Bool) : Bool :=
  exceedsTotalCap || !meetsQualityGoal

theorem noRectificationTrigger_iff (exceedsTotalCap meetsQualityGoal : Bool) :
    rectificationTrigger exceedsTotalCap meetsQualityGoal = false ↔
      exceedsTotalCap = false ∧ meetsQualityGoal = true := by
  cases exceedsTotalCap <;> cases meetsQualityGoal <;> decide

example : rectificationTrigger true true = true := by decide
example : rectificationTrigger false false = true := by decide
example : rectificationTrigger false true = false := by decide

/- 原文
第十九条　全装修成品住房应当使用符合环境保护标准的绿色建筑、装修材料和技术。全装修成品住房交付之前，其室内空气质量应当达到国家和省规定的相关标准和要求。
-/

/- 全装修成品住房的环保要求。住房须使用符合环境保护标准的绿色建筑、装修材料和技术，交付前的室内空气质量须达到国家及省规定的标准和要求。 -/
def housingEnvironmentalRequirements
    (greenMaterialsAndTechConform meetsNationalAirRules meetsProvincialAirRules : Bool) : Bool :=
  greenMaterialsAndTechConform && meetsNationalAirRules && meetsProvincialAirRules

theorem housingEnvironmentalRequirements_whenMaterialsConform
    (meetsNationalAirRules meetsProvincialAirRules : Bool) :
    housingEnvironmentalRequirements true meetsNationalAirRules meetsProvincialAirRules = true ↔
      meetsNationalAirRules = true ∧ meetsProvincialAirRules = true := by
  cases meetsNationalAirRules <;> cases meetsProvincialAirRules <;> decide

example : housingEnvironmentalRequirements true true true = true := by decide
example : housingEnvironmentalRequirements true true false = false := by decide
example : housingEnvironmentalRequirements false true true = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市大气污染防治规定»

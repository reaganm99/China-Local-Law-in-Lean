import Std

/- 《阜新市清洁取暖促进条例》
阜新市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-10
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0d850eb1b0497
-/

namespace LocalLaw.«辽宁省».«阜新市».«阜新市清洁取暖促进条例»

/- 原文
第七条　市、县清洁取暖综合协调部门应当统筹推进城乡清洁取暖工作，推进清洁化能源在清洁取暖中的持续利用，充分考虑用户特点及需求，分类分步推广、改造、升级清洁取暖方式和措施。
城市建成区实行集中供暖的，采取燃煤锅炉超低排放的方式，实现清洁取暖。
乡镇、村等实行集中供暖的，采取生物质、电等清洁化能源方式，实现清洁取暖。
农村实行分散式取暖的，采取太阳能、电、生物质等清洁化能源方式，因地制宜、因户施策实现清洁取暖。
-/

/- 城市建成区集中供暖。城市建成区实行集中供暖的，采取燃煤锅炉超低排放方式实现清洁取暖。 -/
def ultraLowEmissionRequirementApplies (inUrbanBuiltUpArea usesCentralHeating : Bool) : Bool :=
  inUrbanBuiltUpArea && usesCentralHeating

theorem urbanCentralHeatingTriggersRequirement (inUrbanBuiltUpArea usesCentralHeating : Bool)
    (hArea : inUrbanBuiltUpArea = true) (hCentral : usesCentralHeating = true) :
    ultraLowEmissionRequirementApplies inUrbanBuiltUpArea usesCentralHeating = true := by
  simp [ultraLowEmissionRequirementApplies, hArea, hCentral]

example : ultraLowEmissionRequirementApplies true true = true := by decide
example : ultraLowEmissionRequirementApplies true false = false := by decide

end LocalLaw.«辽宁省».«阜新市».«阜新市清洁取暖促进条例»

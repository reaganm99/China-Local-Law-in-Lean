import Std

/- 《宁夏回族自治区民族团结进步促进条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2026-05-22，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9eca65c522a
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区民族团结进步促进条例»

/- 原文
第三十九条　县级以上人民政府应当将铸牢中华民族共同体意识、促进民族团结进步工作纳入国民经济和社会发展规划及年度计划，并将相关工作经费列入本级财政预算。
-/

/- 县级以上人民政府的规划、年度计划和预算义务。相关工作纳入国民经济和社会发展规划及年度计划，工作经费列入本级财政预算。 -/
def workInclusionCompliant (countyOrAbove inDevelopmentPlan inAnnualPlan inOwnBudget : Bool) : Bool :=
  !countyOrAbove || (inDevelopmentPlan && inAnnualPlan && inOwnBudget)

theorem inclusion_requires_all_three (development annual budget : Bool) :
    workInclusionCompliant true development annual budget = true ↔
      development = true ∧ annual = true ∧ budget = true := by
  cases development <;> cases annual <;> cases budget <;> decide

example : workInclusionCompliant true true true true = true := by decide
example : workInclusionCompliant true true true false = false := by decide

/- 原文
第四十五条　机场、车站、医院、商场、宾馆、旅游景区等公共服务场所应当将铸牢中华民族共同体意识融入自律规范、规章制度，向各族群众提供同等服务。
-/

/- 公共服务场所的同等服务义务。公共服务场所须向各族群众提供同等服务，并将有关要求融入自律规范和规章制度。 -/
def publicVenueCompliant (publicVenue inSelfRegulation inRules equalService : Bool) : Bool :=
  !publicVenue || (inSelfRegulation && inRules && equalService)

theorem venues_require_rules_and_equal_service (selfRegulation rules equalService : Bool) :
    publicVenueCompliant true selfRegulation rules equalService = true ↔
      selfRegulation = true ∧ rules = true ∧ equalService = true := by
  cases selfRegulation <;> cases rules <;> cases equalService <;> decide

example : publicVenueCompliant true true true true = true := by decide
example : publicVenueCompliant true true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区民族团结进步促进条例»

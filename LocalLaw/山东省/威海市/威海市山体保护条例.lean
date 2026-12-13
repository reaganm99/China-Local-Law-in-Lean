import Std

/- 《威海市山体保护条例》
威海市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b7ef611f3bea
-/

namespace LocalLaw.«山东省».«威海市».«威海市山体保护条例»

/- 原文
第十条　山体保护专项规划应当包括下列内容：保护名录、保护区域、保护级别、法定图则、管控措施以及其他有关事项。
-/

/- 专项规划的内容。规划须涵盖列明的五类内容以及其他有关事项。 -/
def planComplete (inventory area level statutoryPlans controls otherRelevant : Bool) : Bool :=
  inventory && area && level && statutoryPlans && controls && otherRelevant

theorem missingInventoryFails (area level statutoryPlans controls otherRelevant : Bool) :
    planComplete false area level statutoryPlans controls otherRelevant = false := rfl

example : planComplete true true true true true true = true := rfl
example : planComplete true true true true true false = false := rfl

/- 原文
第十八条　市、区（县级市）人民政府应当组织相关部门制定森林火灾、林业有害生物、地质灾害的防治措施和应急预案。
-/

/- 制定措施和预案的组织职责。市、区和县级市人民政府负责组织相关部门制定两类文件。 -/
inductive GovernmentLevel
  | city | district | countyLevelCity | township

def hasOrganizationDuty : GovernmentLevel → Bool
  | .city | .district | .countyLevelCity => true
  | .township => false

def satisfiesOrganizationDuty (level : GovernmentLevel)
    (organizedDepartments preventionMeasures emergencyPlans : Bool) : Bool :=
  !hasOrganizationDuty level || (organizedDepartments && preventionMeasures && emergencyPlans)

theorem preventionAloneInsufficient :
    satisfiesOrganizationDuty .countyLevelCity true true false = false := rfl

example : satisfiesOrganizationDuty .district true true true = true := rfl
example : satisfiesOrganizationDuty .city false true true = false := rfl

end LocalLaw.«山东省».«威海市».«威海市山体保护条例»

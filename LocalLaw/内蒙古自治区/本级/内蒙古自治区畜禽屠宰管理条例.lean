import Std

/- 《内蒙古自治区畜禽屠宰管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2025-12-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a280ace0062f4
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区畜禽屠宰管理条例»

/- 原文
第九条　自治区人民政府农牧主管部门会同自然资源、生态环境、卫生健康、市场监督管理等有关部门，按照科学布局、集中屠宰、有利流通、方便群众的原则，结合畜禽养殖、动物疫病防控和畜禽产品消费实际情况制定畜禽屠宰行业发展规划，报自治区人民政府批准后实施。
畜禽定点屠宰厂（场）的选址应当符合国土空间规划，遵守生态环境保护和动物防疫法律、法规的有关规定。
-/

/- 仅建模第一款列名机关的会同制定与批准顺序。自治区农牧主管部门会同列名部门制定规划，报自治区人民政府批准后实施 -/
structure PlanProcedure where
  regionalAgricultureAuthorityLed : Bool
  naturalResourcesParticipated : Bool
  ecologyAndEnvironmentParticipated : Bool
  healthParticipated : Bool
  marketRegulationParticipated : Bool
  submittedToRegionalGovernment : Bool
  regionalGovernmentApprovedBeforeImplementation : Bool

def namedPlanProcedureMet (procedure : PlanProcedure) : Bool :=
  procedure.regionalAgricultureAuthorityLed &&
    procedure.naturalResourcesParticipated &&
    procedure.ecologyAndEnvironmentParticipated &&
    procedure.healthParticipated &&
    procedure.marketRegulationParticipated &&
    procedure.submittedToRegionalGovernment &&
    procedure.regionalGovernmentApprovedBeforeImplementation

theorem unapprovedPlanFailsProcedureCheck (procedure : PlanProcedure)
    (unapproved : procedure.regionalGovernmentApprovedBeforeImplementation = false) :
    namedPlanProcedureMet procedure = false := by
  simp [namedPlanProcedureMet, unapproved]

example : namedPlanProcedureMet ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : namedPlanProcedureMet ⟨true, true, true, true, true, true, false⟩ = false := by decide
example : namedPlanProcedureMet ⟨true, false, true, true, true, true, true⟩ = false := by decide

/- 原文
第三十七条　违反本条例规定的行为，《中华人民共和国畜牧法》、《中华人民共和国动物防疫法》和国务院《生猪屠宰管理条例》等国家有关法律、法规已经作出具体处罚规定的，从其规定。
-/

/- 仅建模行政处罚的转致适用条件。违反本条例且有关国家法律法规已经作出具体处罚规定时，从其规定 -/
def referToNationalPenaltyRule
    (violatesRegulation nationalRuleExists nationalRuleProvidesSpecificPenalty : Bool) : Bool :=
  violatesRegulation && nationalRuleExists && nationalRuleProvidesSpecificPenalty

theorem specificPenaltyAndViolationAreBothRequired
    (violatesRegulation nationalRuleProvidesSpecificPenalty : Bool) :
    referToNationalPenaltyRule violatesRegulation true nationalRuleProvidesSpecificPenalty = true ↔
      violatesRegulation = true ∧ nationalRuleProvidesSpecificPenalty = true := by
  cases violatesRegulation <;> cases nationalRuleProvidesSpecificPenalty <;> decide

example : referToNationalPenaltyRule true true true = true := by decide
example : referToNationalPenaltyRule true true false = false := by decide
example : referToNationalPenaltyRule false true true = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区畜禽屠宰管理条例»

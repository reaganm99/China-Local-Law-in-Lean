import Std

/- 《湘西土家族苗族自治州生物多样性保护条例》
湘西土家族苗族自治州人民代表大会常务委员会 · 索引公布日 2020-08-07，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a77fd4c5261a
-/

namespace LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州生物多样性保护条例»

/- 原文
第七条　州、县（市）人民政府应当将生物多样性保护内容纳入国民经济社会发展规划和国土空间规划，组织相关部门编制生物多样性保护规划或者行动计划，并公布实施。
-/

/- 州、县（市）人民政府的保护规划职责。保护内容纳入两类规划，组织编制保护规划或行动计划，并公布实施。 -/
def planningDutyMet (inDevelopmentPlan inSpatialPlan protectionPlan actionPlan publishedImplemented : Bool) : Bool :=
  inDevelopmentPlan && inSpatialPlan && (protectionPlan || actionPlan) && publishedImplemented

theorem actionPlanSatisfiesPlanningDuty :
    planningDutyMet true true false true true = true := by decide

example : planningDutyMet true true true false true = true := by decide
example : planningDutyMet true false true true true = false := by decide
example : planningDutyMet true true true false false = false := by decide

/- 原文
第十九条　州人民政府应当按照权限和程序划定生物多样性保护优先区域、生态保护红线，并向社会公布。
生物多样性保护优先区域、生态保护红线的调整应当以加强保护为目的，并按规定报批。
-/

/- 保护优先区域和生态保护红线的调整。调整以加强保护为目的，并按规定报批。 -/
def adjustmentRequirementsMet (strengthensProtection submittedForApproval : Bool) : Bool :=
  strengthensProtection && submittedForApproval

theorem adjustmentRequiresSubmissionForApproval (strengthensProtection : Bool) :
    adjustmentRequirementsMet strengthensProtection false = false := by
  cases strengthensProtection <;> rfl

example : adjustmentRequirementsMet true true = true := by decide
example : adjustmentRequirementsMet false true = false := by decide

end LocalLaw.«湖南省».«湘西土家族苗族自治州».«湘西土家族苗族自治州生物多样性保护条例»

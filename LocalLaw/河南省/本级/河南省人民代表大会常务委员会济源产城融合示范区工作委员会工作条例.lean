import Std

/- 《河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例》
河南省人民代表大会常务委员会 · 索引公布日 2024-11-29，施行日 2024-11-29
https://flk.npc.gov.cn/detail?id=ff808181927f09310194011abc4e0266
-/

namespace LocalLaw.«河南省».«本级».«河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例»

/- 原文
第五条　济源示范区人大工委实行民主集中制原则，充分发扬民主，集体行使职权。
济源示范区人大工委会议由主任召集并主持。主任可以委托副主任主持会议。
-/

/- 会议召集和主持。主任召集并主持会议，可以委托副主任主持。 -/
def validMeetingLeadership (directorConvenes directorPresides deputyPresides delegated : Bool) : Bool :=
  directorConvenes && (directorPresides || (deputyPresides && delegated))

theorem delegationAllowsDeputyToPreside (convenes : Bool) :
    validMeetingLeadership convenes false true true = convenes := by
  cases convenes <;> rfl

example : validMeetingLeadership true false true true = true := by decide
example : validMeetingLeadership true false true false = false := by decide
example : validMeetingLeadership false false true true = false := by decide

/- 原文
第八条　济源示范区人大工委结合本区域经济、社会发展需要，可以向省人大常委会提出制定在本区域内施行的地方性法规的项目建议，按照法定程序纳入省人大常委会立法计划。
-/

/- 地方性法规项目建议纳入立法计划。结合本区域经济、社会发展需要提出在本区域内施行的地方性法规项目建议，纳入计划须按照法定程序。 -/
def eligibleForPlanInclusion
    (regionalDevelopmentNeed appliesWithinRegion statutoryProcedureFollowed : Bool) : Bool :=
  regionalDevelopmentNeed && appliesWithinRegion && statutoryProcedureFollowed

theorem inclusionRequiresStatutoryProcedure (need localScope : Bool) :
    eligibleForPlanInclusion need localScope false = false := by
  cases need <;> cases localScope <;> rfl

example : eligibleForPlanInclusion true true true = true := by decide
example : eligibleForPlanInclusion true true false = false := by decide
example : eligibleForPlanInclusion true false true = false := by decide

end LocalLaw.«河南省».«本级».«河南省人民代表大会常务委员会济源产城融合示范区工作委员会工作条例»

import Std

/- 《阜阳市人民代表大会及其常务委员会立法程序规定》
阜阳市人民代表大会 · 施行日 2016-06-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9610d28bf
-/

namespace LocalLaw.«安徽省».«阜阳市».«阜阳市人民代表大会及其常务委员会立法程序规定»

/- 原文
第二条　本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动。
-/

/- 立法活动的适用范围。本规定适用于市人民代表大会及其常务委员会制定、修改、解释和废止法规的活动 -/
inductive LegislativeActor where
  | cityCongress | cityStandingCommittee | other

inductive RegulationActivity where
  | enact | amend | interpret | repeal | other

def legislationProcedureApplies (actor : LegislativeActor) (activity : RegulationActivity) : Bool :=
  match actor, activity with
  | .other, _ | _, .other => false
  | _, _ => true

theorem listedStandingCommitteeActivitiesAreInScope (activity : RegulationActivity)
    (listed : activity ≠ .other) :
    legislationProcedureApplies .cityStandingCommittee activity = true := by
  cases activity <;> simp_all [legislationProcedureApplies]

example : legislationProcedureApplies .cityCongress .repeal = true := rfl
example : legislationProcedureApplies .cityStandingCommittee .interpret = true := rfl
example : legislationProcedureApplies .other .amend = false := rfl
example : legislationProcedureApplies .cityStandingCommittee .other = false := rfl

/- 原文
第二十一条　充分发挥市人民代表大会代表、县（市、区）人民代表大会常务委员会和专家在立法工作中的作用。应当通过召开座谈会，发送法规草案，邀请列席有关会议、参加立法调研、论证等多种形式，广泛听取市人民代表大会代表、县（市、区）人民代表大会常务委员会和专家的意见和建议。
-/

/- 广泛听取意见的对象。立法过程中应当广泛听取市人大代表、县（市、区）人大常委会和专家的意见和建议 -/
def coversNamedConsultationGroups
    (cityDeputies countyStandingCommittees experts : Bool) : Bool :=
  cityDeputies && countyStandingCommittees && experts

theorem omittingCountyCommitteesLeavesIncompleteCoverage
    (cityDeputies countyStandingCommittees experts : Bool)
    (omitted : countyStandingCommittees = false) :
    coversNamedConsultationGroups cityDeputies countyStandingCommittees experts = false := by
  simp [coversNamedConsultationGroups, omitted]

example : coversNamedConsultationGroups true true true = true := rfl
example : coversNamedConsultationGroups true false true = false := rfl

end LocalLaw.«安徽省».«阜阳市».«阜阳市人民代表大会及其常务委员会立法程序规定»

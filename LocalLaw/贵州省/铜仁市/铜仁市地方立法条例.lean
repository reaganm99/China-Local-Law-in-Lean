import Std

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
按索引 2025-04-01 公布版本，2025-05-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«贵州省».«铜仁市».«草案征求意见»

/- 原文 · 第三十七条
第三十七条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«贵州省».«铜仁市».«草案征求意见»


/- 《铜仁市地方立法条例》
铜仁市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
-/

namespace LocalLaw.«贵州省».«铜仁市».«铜仁市地方立法条例».Extra9

/- 原文
第九条　常务委员会法制工作委员会（以下简称法工委）根据市人民代表大会有关专门委员会（以下简称有关专门委员会）和有关方面的立法建议，统一研究、协调论证，提出立法规划和年度立法计划草案，征求有关专门委员会意见后，提请常务委员会主任会议（以下简称主任会议）决定并向社会公布。
-/

/- 立法规划与年度计划形成。法工委依建议统一研究协调论证并提出两类草案，征求专委会意见后提请主任会议决定并向社会公布。 -/
def legislativePlanningProcedure (basedOnLegislativeProposals legalCommitteeStudiesAndCoordinates draftsLegislativeProgram draftsAnnualPlan consultsSpecialCommitteesBeforeSubmission submittedToChairsMeeting chairsMeetingDecides publiclyAnnounced : Bool) : Bool :=
  basedOnLegislativeProposals && legalCommitteeStudiesAndCoordinates && draftsLegislativeProgram && draftsAnnualPlan && consultsSpecialCommitteesBeforeSubmission && submittedToChairsMeeting && chairsMeetingDecides && publiclyAnnounced

theorem legislativePlanningProcedureIff (basedOnLegislativeProposals legalCommitteeStudiesAndCoordinates draftsLegislativeProgram draftsAnnualPlan consultsSpecialCommitteesBeforeSubmission submittedToChairsMeeting chairsMeetingDecides publiclyAnnounced : Bool) :
    legislativePlanningProcedure basedOnLegislativeProposals legalCommitteeStudiesAndCoordinates draftsLegislativeProgram draftsAnnualPlan consultsSpecialCommitteesBeforeSubmission submittedToChairsMeeting chairsMeetingDecides publiclyAnnounced = true ↔ basedOnLegislativeProposals = true ∧ legalCommitteeStudiesAndCoordinates = true ∧ draftsLegislativeProgram = true ∧ draftsAnnualPlan = true ∧ consultsSpecialCommitteesBeforeSubmission = true ∧ submittedToChairsMeeting = true ∧ chairsMeetingDecides = true ∧ publiclyAnnounced = true := by
  simp [legislativePlanningProcedure, Bool.and_eq_true, and_assoc]

example : legislativePlanningProcedure true true true true true true true true = true := by decide
example : legislativePlanningProcedure false true true true true true true true = false := by decide
example : legislativePlanningProcedure true false true true true true true true = false := by decide
example : legislativePlanningProcedure true true false true true true true true = false := by decide
example : legislativePlanningProcedure true true true false true true true true = false := by decide
example : legislativePlanningProcedure true true true true false true true true = false := by decide
example : legislativePlanningProcedure true true true true true false true true = false := by decide
example : legislativePlanningProcedure true true true true true true false true = false := by decide
example : legislativePlanningProcedure true true true true true true true false = false := by decide

end LocalLaw.«贵州省».«铜仁市».«铜仁市地方立法条例».Extra9

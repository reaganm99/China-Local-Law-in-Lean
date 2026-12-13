import Std

/- 《克拉玛依市人民代表大会议事规则》
克拉玛依市人民代表大会 · 索引公布日 2023-04-25，施行日 2023-04-25
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ecd362c3abc
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市人民代表大会议事规则»

/- 原文
第三条　市人民代表大会坚持以人民为中心，坚持和发展全过程人民民主，始终同人民保持密切联系，倾听人民的意见和建议，为人民服务，对人民负责，受人民监督。
-/

/- 联系人民、听取意见并受监督。市人大议事实践应保持联系、听取意见建议并接受人民监督 -/
def publicEngagementRequirementsMet (maintainsContact hearsViews acceptsOversight : Bool) : Bool :=
  maintainsContact && hearsViews && acceptsOversight
theorem contactViewsAndOversightMeetRequirements (maintainsContact hearsViews acceptsOversight : Bool) (h1 : maintainsContact = true) (h2 : hearsViews = true) (h3 : acceptsOversight = true) :
    publicEngagementRequirementsMet maintainsContact hearsViews acceptsOversight := by
  simp [publicEngagementRequirementsMet, *]
example : publicEngagementRequirementsMet true true true = true := by decide
example : publicEngagementRequirementsMet true true false = false := by decide

/- 原文
第四条　市人民代表大会议事活动，实行民主集中制原则，充分发扬民主，集体行使职权。
-/

/- 民主集中制原则的两项表述。市人大议事应充分发扬民主并集体行使职权 -/
def deliberationPrincipleMet (democracyPromoted powersExercisedCollectively : Bool) : Bool :=
  democracyPromoted && powersExercisedCollectively
theorem democraticCollectiveDeliberationMeetsPrinciple (democracyPromoted powersExercisedCollectively : Bool) (h1 : democracyPromoted = true) (h2 : powersExercisedCollectively = true) :
    deliberationPrincipleMet democracyPromoted powersExercisedCollectively := by
  simp [deliberationPrincipleMet, *]
example : deliberationPrincipleMet true true = true := by decide
example : deliberationPrincipleMet true false = false := by decide

/- 原文
第十四条　主席团第一次会议第一阶段会议由常务委员会主任召集并主持，推选主席团常务主席若干人；第二阶段会议由推选出的主席团常务主席主持，推选主席团成员若干人分别担任每次全体会议的执行主席，并决定下列事项：
（一）会议日程；
（二）副秘书长的人选；
（三）表决议案的办法；
（四）代表提出议案的截止时间；
（五）其他需要决定的事项。
-/

/- 主席团第一次会议两阶段的主持人。第一阶段由常委会主任主持，第二阶段由推选出的主席团常务主席主持 -/
inductive FirstPresidiumStage where
  | first | second
inductive MeetingChair where
  | standingCommitteeDirector | electedPresidiumExecutiveChairs
  deriving DecidableEq
def firstPresidiumMeetingChair : FirstPresidiumStage → MeetingChair
  | .first => .standingCommitteeDirector
  | .second => .electedPresidiumExecutiveChairs
theorem secondStageChairedByPresidiumExecutiveChairs :
    firstPresidiumMeetingChair .second = .electedPresidiumExecutiveChairs := rfl
example : firstPresidiumMeetingChair .first = .standingCommitteeDirector := by decide
example : firstPresidiumMeetingChair .second ≠ .standingCommitteeDirector := by decide

/- 原文
第十六条　市人民代表大会会议设立秘书处，由秘书长和副秘书长组成，副秘书长协助秘书长工作。秘书处在秘书长领导下，办理主席团交付的事项，处理会议日常事务工作。秘书处设立有关工作机构，负责会议的有关具体工作。
-/

/- 秘书处办理的事项。秘书处办理主席团交付事项并处理日常会议事务 -/
inductive ConferenceMatter where
  | presidiumAssignment | routineBusiness | approvalOfBudgetAdjustment
  deriving DecidableEq
def secretariatHandles : ConferenceMatter → Bool
  | .presidiumAssignment | .routineBusiness => true
  | .approvalOfBudgetAdjustment => false
theorem secretariatHandlesRoutineConferenceBusiness : secretariatHandles .routineBusiness = true := rfl
example : secretariatHandles .presidiumAssignment = true := by decide
example : secretariatHandles .approvalOfBudgetAdjustment ≠ true := by decide

/- 原文
第三十七条　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请常务委员会审查和批准。
-/

/- 将部分调整方案提请常委会。市人大批准计划或预算后，执行中必须部分调整时，市政府提请常委会审查批准 -/
def mustSubmitAdjustmentToStandingCommittee (approvedByAssembly partialAdjustmentNecessaryDuringExecution : Bool) : Bool :=
  approvedByAssembly && partialAdjustmentNecessaryDuringExecution
theorem necessaryPartialAdjustmentTriggersSubmission (approvedByAssembly partialAdjustmentNecessaryDuringExecution : Bool) (hApproval : approvedByAssembly = true) (hAdjustment : partialAdjustmentNecessaryDuringExecution = true) :
    mustSubmitAdjustmentToStandingCommittee approvedByAssembly partialAdjustmentNecessaryDuringExecution := by
  simp [mustSubmitAdjustmentToStandingCommittee, *]
example : mustSubmitAdjustmentToStandingCommittee true true = true := by decide
example : mustSubmitAdjustmentToStandingCommittee true false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市人民代表大会议事规则»

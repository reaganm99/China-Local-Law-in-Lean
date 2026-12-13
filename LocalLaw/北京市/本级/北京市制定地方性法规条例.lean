import Std

/-
《北京市制定地方性法规条例》 · 2001年2月10日通过，2023年7月28日修正
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
-/

namespace LocalLaw.«北京市».«地方立法程序»

/- 原文
第二十二条　对于拟提请常务委员会会议审议的法规案，提案人应当在会议举行的二十日前报送常务委员会。
-/

-- 限于提案人将拟提请审议的法规案报送常委会，参数为距会议的提前日数。
@[reducible]
def timelySubmission (daysBeforeMeeting : Nat) : Prop := 20 ≤ daysBeforeMeeting

theorem submissionAtTwentyDayBoundary :
    timelySubmission 20 ∧ ¬ timelySubmission 19 := by decide

example : timelySubmission 21 := by decide
example : ¬ timelySubmission 0 := by decide

/- 原文
第二十四条　一个代表团或者十名以上的代表联名，可以向市人民代表大会提出法规案，由主席团决定是否列入会议议程，或者先交有关专门委员会审议、提出是否列入会议议程的意见，再决定是否列入会议议程。

有关专门委员会审议时，应当邀请提案人列席会议，发表意见。
-/

-- 仅判断向市人大提出法规案的两类主体条件，议程仍由主席团决定。
@[reducible]
def maySubmitToAssembly (byDelegation : Bool) (jointRepresentatives : Nat) : Prop :=
  byDelegation = true ∨ 10 ≤ jointRepresentatives

theorem nineRepresentativesNeedDelegationRoute (byDelegation : Bool) :
    maySubmitToAssembly byDelegation 9 ↔ byDelegation = true := by
  simp [maySubmitToAssembly]

example : maySubmitToAssembly false 10 := by decide
example : maySubmitToAssembly true 0 := by decide
example : ¬ maySubmitToAssembly false 9 := by decide

/- 原文
第三十三条　法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，提出法规草案表决稿，由主席团提请大会全体会议表决，由全体代表的过半数通过。
-/

-- 限于依第三十三条提交全体会议表决的表决稿，分母为全体代表人数。
@[reducible]
def assemblyDraftPasses (allRepresentatives votesInFavor : Nat) : Prop :=
  votesInFavor ≤ allRepresentatives ∧ allRepresentatives < 2 * votesInFavor

theorem exactlyHalfDoesNotPass (half : Nat) :
    ¬ assemblyDraftPasses (2 * half) half := by
  unfold assemblyDraftPasses
  omega

example : assemblyDraftPasses 101 51 := by decide
example : ¬ assemblyDraftPasses 101 50 := by decide

/- 原文
第三十九条　列入常务委员会会议议程的法规案，除特殊情况外，应当在会议举行的七日前将法规草案发给常务委员会组成人员。
-/

-- 限于已列入议程并已向组成人员发送草案的情形，仅判断七日期限。
@[reducible]
def circulationMeetsTimingRule (daysBeforeMeeting : Nat) (specialCircumstances : Bool) : Prop :=
  specialCircumstances = true ∨ 7 ≤ daysBeforeMeeting

theorem lateCirculationNeedsSpecialCircumstances (days : Nat) (special : Bool)
    (late : days < 7) : circulationMeetsTimingRule days special ↔ special = true := by
  simp [circulationMeetsTimingRule, Nat.not_le.mpr late]

example : circulationMeetsTimingRule 7 false := by decide
example : circulationMeetsTimingRule 6 true := by decide
example : ¬ circulationMeetsTimingRule 6 false := by decide

/- 原文
第四十八条　列入常务委员会会议议程的法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主任会议同意，并向常务委员会报告，对该法规案的审议即行终止。
-/

-- 限于已列入常委会议程且交付表决前由提案人申请撤回的法规案。
@[reducible]
def withdrawalTerminatesReview (reasonsGiven consented reported : Bool) : Prop :=
  reasonsGiven = true ∧ consented = true ∧ reported = true

theorem withdrawalWithoutConsentDoesNotTerminateReview (reasonsGiven reported : Bool) :
    ¬ withdrawalTerminatesReview reasonsGiven false reported := by
  simp [withdrawalTerminatesReview]

example : withdrawalTerminatesReview true true true := by decide
example : ¬ withdrawalTerminatesReview true true false := by decide

end LocalLaw.«北京市».«地方立法程序»


/- 《北京市制定地方性法规条例》
北京市人民代表大会常务委员会 · 索引公布日 2023-07-28，施行日 2023-07-28
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
-/

namespace LocalLaw.«北京市».«本级».«北京市制定地方性法规条例».Extra14

/- 原文
第十四条　立法规划项目分为任期内完成制定、修改的法规，条件成熟时制定、修改的法规，以及根据情况和需要适时制定、修改、废止或者解释的法规。
-/

/- 立法规划项目三类。任期内完成、条件成熟时制定修改及按需制定修改废止解释均纳入规划范围 -/
def legislativeProgramProjectCategory (legislativeProgram withinTermCompletion adoptionOrAmendment whenConditionsMature asNeeded adoptionAmendmentRepealOrInterpretation : Bool) : Bool :=
  legislativeProgram && ((withinTermCompletion && adoptionOrAmendment) || (whenConditionsMature && adoptionOrAmendment) || (asNeeded && adoptionAmendmentRepealOrInterpretation))

theorem legislativeProgramProjectCategoryBoundary :
    legislativeProgramProjectCategory true true true true true true = true ∧ legislativeProgramProjectCategory false true true true true true = false := by decide

example : legislativeProgramProjectCategory true true true true true true = true := by decide
example : legislativeProgramProjectCategory false true true true true true = false := by decide

/- 原文
第十五条　年度立法计划分为审议、立项论证、调研论证项目，以及根据需要安排的预案研究、立法后评估项目和法规清理工作。
-/

/- 年度立法计划项目类别。含审议立项论证调研，按需含预案研究后评估及法规清理 -/
def annualLegislativePlanClassification (annualLegislativePlan deliberation projectFeasibility preliminaryResearch arrangedAsNeeded contingencyStudy postAssessment regulationCleanup : Bool) : Bool :=
  annualLegislativePlan && (deliberation || projectFeasibility || preliminaryResearch || (arrangedAsNeeded && (contingencyStudy || postAssessment || regulationCleanup)))

theorem annualLegislativePlanClassificationBoundary :
    annualLegislativePlanClassification true true true true true true true true = true ∧ annualLegislativePlanClassification false true true true true true true true = false := by decide

example : annualLegislativePlanClassification true true true true true true true true = true := by decide
example : annualLegislativePlanClassification false true true true true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市制定地方性法规条例».Extra14

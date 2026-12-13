import Std

/- 《通化市人民代表大会常务委员会主任会议工作规则》
通化市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
-/

namespace LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会主任会议工作规则»

/- 原文
第二十二条　可以在常务委员会组成人员中提出常务委员会代表资格审查委员会主任委员、副主任委员和委员人选名单草案，提请常务委员会任免。
-/

/- 代表资格审查委员会人选。主任会议可从常委会组成人员中提出三类人选，任免由常委会办理 -/
def maySubmitNomination (chairIsMember viceChairsAreMembers nomineesAreMembers : Bool) : Bool :=
  chairIsMember && viceChairsAreMembers && nomineesAreMembers

theorem nomination_requires_committee_members
    (chair vice members : Bool) :
    maySubmitNomination chair vice members = true ↔
      chair = true ∧ vice = true ∧ members = true := by
  cases chair <;> cases vice <;> cases members <;> decide

example : maySubmitNomination true true true = true := by decide
example : maySubmitNomination true false true = false := by decide

/- 原文
第二十九条　可以同意提案人在交付表决前要求撤回已经列入常务委员会会议议程的议案。
-/

/- 撤回已列入常委会会议议程的议案。主任会议可在议案交付表决前同意提案人的撤回要求 -/
def mayConsentToWithdrawal (onAgenda beforeSubmissionForVote requestedByProposer : Bool) : Bool :=
  onAgenda && beforeSubmissionForVote && requestedByProposer

theorem withdrawal_requires_agenda_and_request
    (onAgenda beforeVote requested : Bool) :
    mayConsentToWithdrawal onAgenda beforeVote requested = true ↔
      onAgenda = true ∧ beforeVote = true ∧ requested = true := by
  cases onAgenda <;> cases beforeVote <;> cases requested <;> decide

example : mayConsentToWithdrawal true true true = true := by decide
example : mayConsentToWithdrawal true false true = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会主任会议工作规则»


/- 《通化市人民代表大会常务委员会主任会议工作规则》
通化市人民代表大会常务委员会 · 索引公布日 2024-04-02，施行日 2024-04-02
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
-/

namespace LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会主任会议工作规则».Extra7

/- 原文
第七条　主任会议的议题，由秘书长或者秘书长委托的副秘书长综合主任会议组成人员、专门委员会和常务委员会办事机构、工作机构的意见，提出建议，报请主任或者主任委托主持会议的副主任确定。
-/

/- 议题提出与确定。秘书长或受委托的副秘书长综合规定各方意见提出建议，报主任或受委托主持的副主任确定。 -/
def agendaDetermination (secretary : Bool) (delegatedDeputy : Bool) (adviceCombined : Bool) (proposal : Bool) (director : Bool) (delegatedChair : Bool) : Bool :=
  (secretary || delegatedDeputy) && adviceCombined && proposal && (director || delegatedChair)

theorem agendaDeterminationSpec (secretary : Bool) (delegatedDeputy : Bool) (adviceCombined : Bool) (proposal : Bool) (director : Bool) (delegatedChair : Bool) :
    agendaDetermination secretary delegatedDeputy adviceCombined proposal director delegatedChair = ((secretary || delegatedDeputy) && adviceCombined && proposal && (director || delegatedChair)) := rfl

example : agendaDetermination false true true true false true = true := by decide
example : agendaDetermination false false true true true false = false := by decide

/- 原文
第十五条　讨论或者确定市人民代表大会会议的其他准备事项。
-/

/- 市人民代表大会会议筹备。讨论或者确定市人民代表大会会议的其他准备事项。 -/
def otherCongressPreparation (otherCongressMeetingPreparation : Bool) (discussed : Bool) (determined : Bool) : Bool :=
  otherCongressMeetingPreparation && (discussed || determined)

theorem otherCongressPreparationSpec (otherCongressMeetingPreparation : Bool) (discussed : Bool) (determined : Bool) :
    otherCongressPreparation otherCongressMeetingPreparation discussed determined = (otherCongressMeetingPreparation && (discussed || determined)) := rfl

example : otherCongressPreparation true false true = true := by decide
example : otherCongressPreparation false true true = false := by decide

/- 原文
第二十三条　研究处理常务委员会会议审议中提出的意见。
-/

/- 常务委员会会议审议意见。研究处理常务委员会会议审议中提出的意见。 -/
def deliberationOpinionHandling (raisedDuringStandingCommitteeDeliberation : Bool) (studied : Bool) (handled : Bool) : Bool :=
  raisedDuringStandingCommitteeDeliberation && studied && handled

theorem deliberationOpinionHandlingSpec (raisedDuringStandingCommitteeDeliberation : Bool) (studied : Bool) (handled : Bool) :
    deliberationOpinionHandling raisedDuringStandingCommitteeDeliberation studied handled = (raisedDuringStandingCommitteeDeliberation && studied && handled) := rfl

example : deliberationOpinionHandling true true true = true := by decide
example : deliberationOpinionHandling false true true = false := by decide

/- 原文
第三十二条　将常务委员会会议对各项报告的审议意见，交报告机关研究处理。
-/

/- 报告审议意见交办。将常务委员会会议对报告的审议意见交报告机关研究处理。 -/
def reportOpinionReferral (standingCommitteeOpinionOnReport : Bool) (referredToReportingBody : Bool) (forStudyAndHandling : Bool) : Bool :=
  standingCommitteeOpinionOnReport && referredToReportingBody && forStudyAndHandling

theorem reportOpinionReferralSpec (standingCommitteeOpinionOnReport : Bool) (referredToReportingBody : Bool) (forStudyAndHandling : Bool) :
    reportOpinionReferral standingCommitteeOpinionOnReport referredToReportingBody forStudyAndHandling = (standingCommitteeOpinionOnReport && referredToReportingBody && forStudyAndHandling) := rfl

example : reportOpinionReferral true true true = true := by decide
example : reportOpinionReferral true false true = false := by decide

/- 原文
第三十四条　讨论、决定常务委员会执法检查、视察、调查、专题询问等方案，组织市人民代表大会有关专门委员会和常务委员会办事机构、工作机构实施。
-/

/- 监督工作方案。讨论、决定常务委员会执法检查、视察、调查、专题询问等方案，并组织有关专门委员会及办事机构、工作机构实施。 -/
def oversightPlanHandling (standingCommitteeOversightPlan : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) : Bool :=
  standingCommitteeOversightPlan && discussed && decided && relevantCommittees && offices && workingBodies

theorem oversightPlanHandlingSpec (standingCommitteeOversightPlan : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) :
    oversightPlanHandling standingCommitteeOversightPlan discussed decided relevantCommittees offices workingBodies = (standingCommitteeOversightPlan && discussed && decided && relevantCommittees && offices && workingBodies) := rfl

example : oversightPlanHandling true true true true true true = true := by decide
example : oversightPlanHandling true true true true false true = false := by decide

/- 原文
第三十六条　指导、协调市人民代表大会各专门委员会的日常工作。听取各专门委员会关于年度工作计划和重要工作的汇报。
-/

/- 市人大各专门委员会工作。指导、协调各专门委员会日常工作，并听取年度工作计划和重要工作的汇报。 -/
def specialCommitteeWork (routineWorkGuided : Bool) (routineWorkCoordinated : Bool) (annualPlansHeard : Bool) (importantWorkHeard : Bool) : Bool :=
  routineWorkGuided && routineWorkCoordinated && annualPlansHeard && importantWorkHeard

theorem specialCommitteeWorkSpec (routineWorkGuided : Bool) (routineWorkCoordinated : Bool) (annualPlansHeard : Bool) (importantWorkHeard : Bool) :
    specialCommitteeWork routineWorkGuided routineWorkCoordinated annualPlansHeard importantWorkHeard = (routineWorkGuided && routineWorkCoordinated && annualPlansHeard && importantWorkHeard) := rfl

example : specialCommitteeWork true true true true = true := by decide
example : specialCommitteeWork true true true false = false := by decide

/- 原文
第三十七条　讨论、决定以常务委员会名义召开的会议的方案，组织市人民代表大会有关专门委员会和常务委员会办事机构、工作机构实施。
-/

/- 常务委员会名义召开的会议方案。讨论、决定会议方案，组织有关专门委员会和常务委员会办事机构、工作机构实施。 -/
def meetingPlanHandling (inStandingCommitteeName : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) : Bool :=
  inStandingCommitteeName && discussed && decided && relevantCommittees && offices && workingBodies

theorem meetingPlanHandlingSpec (inStandingCommitteeName : Bool) (discussed : Bool) (decided : Bool) (relevantCommittees : Bool) (offices : Bool) (workingBodies : Bool) :
    meetingPlanHandling inStandingCommitteeName discussed decided relevantCommittees offices workingBodies = (inStandingCommitteeName && discussed && decided && relevantCommittees && offices && workingBodies) := rfl

example : meetingPlanHandling true true true true true true = true := by decide
example : meetingPlanHandling false true true true true true = false := by decide

/- 原文
第三十九条　组织市人民代表大会有关专门委员会和常务委员会办事机构办理省人民代表大会常务委员会交付办理的事项。
-/

/- 省人大常委会交付事项。组织市人大有关专门委员会和常务委员会办事机构办理交付事项。 -/
def provinciallyAssignedBusiness (assignedByProvincialStandingCommittee : Bool) (relevantMunicipalCommittees : Bool) (organizedStandingCommitteeOffices : Bool) : Bool :=
  assignedByProvincialStandingCommittee && relevantMunicipalCommittees && organizedStandingCommitteeOffices

theorem provinciallyAssignedBusinessSpec (assignedByProvincialStandingCommittee : Bool) (relevantMunicipalCommittees : Bool) (organizedStandingCommitteeOffices : Bool) :
    provinciallyAssignedBusiness assignedByProvincialStandingCommittee relevantMunicipalCommittees organizedStandingCommitteeOffices = (assignedByProvincialStandingCommittee && relevantMunicipalCommittees && organizedStandingCommitteeOffices) := rfl

example : provinciallyAssignedBusiness true true true = true := by decide
example : provinciallyAssignedBusiness true true false = false := by decide

/- 原文
第四十条　讨论、决定常务委员会机关建设的重要事项。
-/

/- 常务委员会机关建设。讨论、决定常务委员会机关建设的重要事项。 -/
def institutionBuildingDecision (standingCommitteeInstitutionBuilding : Bool) (important : Bool) (discussed : Bool) (decided : Bool) : Bool :=
  standingCommitteeInstitutionBuilding && important && discussed && decided

theorem institutionBuildingDecisionSpec (standingCommitteeInstitutionBuilding : Bool) (important : Bool) (discussed : Bool) (decided : Bool) :
    institutionBuildingDecision standingCommitteeInstitutionBuilding important discussed decided = (standingCommitteeInstitutionBuilding && important && discussed && decided) := rfl

example : institutionBuildingDecision true true true true = true := by decide
example : institutionBuildingDecision true false true true = false := by decide

/- 原文
第四十一条　处理常务委员会的其他重要日常工作。
-/

/- 常务委员会其余日常工作。处理常务委员会的其他重要日常工作。 -/
def otherRoutineBusiness (standingCommitteeRoutineWork : Bool) (other : Bool) (important : Bool) (handled : Bool) : Bool :=
  standingCommitteeRoutineWork && other && important && handled

theorem otherRoutineBusinessSpec (standingCommitteeRoutineWork : Bool) (other : Bool) (important : Bool) (handled : Bool) :
    otherRoutineBusiness standingCommitteeRoutineWork other important handled = (standingCommitteeRoutineWork && other && important && handled) := rfl

example : otherRoutineBusiness true true true true = true := by decide
example : otherRoutineBusiness true true false true = false := by decide

end LocalLaw.«吉林省».«通化市».«通化市人民代表大会常务委员会主任会议工作规则».Extra7

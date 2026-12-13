import Std

/-
《北京市人大常委会组成人员守则》 · 1993年9月16日通过，自通过之日起施行
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
-/

namespace LocalLaw.«北京市».«人大常委会组成人员守则»

/- 原文
第十三条
常委会组成人员严重违反本守则的，应当向主任会议或常委会会议作出检查。
-/

-- 仅判断常委会组成人员依本条作出检查的义务。
@[reducible]
def reviewDutyMet (seriousViolation reportedToChairMeeting reportedToStandingCommittee : Bool) : Prop :=
  seriousViolation = false ∨ reportedToChairMeeting = true ∨ reportedToStandingCommittee = true

theorem seriousViolationRequiresReview (chair standing : Bool) :
    reviewDutyMet true chair standing ↔ chair = true ∨ standing = true := by
  simp [reviewDutyMet]

example : reviewDutyMet true false true := by decide
example : reviewDutyMet false false false := by decide
example : ¬ reviewDutyMet true false false := by decide

end LocalLaw.«北京市».«人大常委会组成人员守则»


/- 《北京市人大常委会组成人员守则》
北京市人民代表大会常务委员会 · 国家库快照版本 ff8080816ecb2302016ee9db53967cc8
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
-/

namespace LocalLaw.«北京市».«本级».«北京市人大常委会组成人员守则».Extra1

/- 原文
第一条　常委会组成人员要努力学习建设有中国特色社会主义的理论，学习宪法、有关的法律、法规和国家的方针政策，掌握行使职权所必备的知识。
-/

/- 组成人员学习职责。分别记录理论学习、宪法法律法规和方针政策学习、履职知识掌握 -/
def memberStudyRequirements (theoryStudied legalAndPolicyMaterialsStudied knowledgeAcquired : Bool) : Bool :=
  theoryStudied && legalAndPolicyMaterialsStudied && knowledgeAcquired

theorem memberStudyRequirementsRequiresKnowledgeAcquired (theoryStudied legalAndPolicyMaterialsStudied : Bool) :
    memberStudyRequirements theoryStudied legalAndPolicyMaterialsStudied false = false := by
  simp [memberStudyRequirements]

example : memberStudyRequirements true true true = true := by decide
example : memberStudyRequirements true true false = false := by decide

/- 原文
第二条　常委会组成人员在行使职权中，要遵循以下指导思想：坚持建设有中国特色社会主义的理论和党的基本路线，围绕经济建设这个中心，推进社会主义民主和法制建设，巩固和发展安定团结的政治局面，促进社会主义精神文明建设，保证首都改革开放和社会主义现代化建设的顺利进行。
-/

/- 履职指导思想。分别记录条文列出的履职指导方向 -/
def memberGuidingPrinciples (theoryAndBasicLine economicDevelopment democracyAndLegalSystem politicalUnity culturalProgress capitalReformAndModernization : Bool) : Bool :=
  theoryAndBasicLine && economicDevelopment && democracyAndLegalSystem && politicalUnity && culturalProgress && capitalReformAndModernization

theorem memberGuidingPrinciplesRequiresCapitalReformAndModernization (theoryAndBasicLine economicDevelopment democracyAndLegalSystem politicalUnity culturalProgress : Bool) :
    memberGuidingPrinciples theoryAndBasicLine economicDevelopment democracyAndLegalSystem politicalUnity culturalProgress false = false := by
  simp [memberGuidingPrinciples]

example : memberGuidingPrinciples true true true true true true = true := by decide
example : memberGuidingPrinciples true true true true true false = false := by decide

/- 原文
第三条　常委会组成人员要根据常委会每年度各次会议的预定日期，妥善安排工作，社会活动和能够自主安排的工作，在时间上要服从常委会会议的需要。
驻会的组成人员要集中精力从事常委会的工作。
-/

/- 会议日程优先及驻会职责。社会活动和可自主安排的工作受会议时间优先约束；驻会成员应集中精力从事常委会工作 -/
def committeeScheduleOk (arrangedAroundPlannedMeetings socialActivity discretionaryWork
    meetingConflict yielded resident focusesOnCommittee : Bool) : Bool :=
  arrangedAroundPlannedMeetings &&
    (!(meetingConflict && (socialActivity || discretionaryWork)) || yielded) &&
    (!resident || focusesOnCommittee)

theorem conflictingDiscretionaryWorkMustYield (planned social resident focus : Bool) :
    committeeScheduleOk planned social true true false resident focus = false := by
  simp [committeeScheduleOk]

example : committeeScheduleOk true false true true true false false = true := by decide
example : committeeScheduleOk true false false false false true false = false := by decide

/- 原文
第九条　常委会组成人员要积极参加常委会组织的检查法律、法规和决议、决定执行情况的活动。
-/

/- 执法检查活动参与职责。参加常委会组织的法律法规或决议决定执行情况检查，且要求积极参与 -/
def mustActivelyParticipate (committeeOrganized statuteImplementation decisionImplementation : Bool) :
    Bool :=
  committeeOrganized && (statuteImplementation || decisionImplementation)

theorem statuteInspectionTriggersParticipation (decisionImplementation : Bool) :
    mustActivelyParticipate true true decisionImplementation = true := by
  simp [mustActivelyParticipate]

example : mustActivelyParticipate true false true = true := by decide
example : mustActivelyParticipate false true true = false := by decide

/- 原文
第十一条　常委会组成人员要清正廉洁，克己奉公，勇于向腐败现象作斗争。
-/

/- 廉洁履职。廉洁、克己奉公与勇于反腐分别列入履职要求 -/
def memberIntegrityRequirements (integrity publicService opposesCorruption : Bool) : Bool :=
  integrity && publicService && opposesCorruption

theorem memberIntegrityRequirementsRequiresOpposesCorruption (integrity publicService : Bool) :
    memberIntegrityRequirements integrity publicService false = false := by
  simp [memberIntegrityRequirements]

example : memberIntegrityRequirements true true true = true := by decide
example : memberIntegrityRequirements true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市人大常委会组成人员守则».Extra1

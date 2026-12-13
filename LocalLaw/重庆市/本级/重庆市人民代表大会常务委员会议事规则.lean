import Std

/- 《重庆市人民代表大会常务委员会议事规则》
重庆市人民代表大会常务委员会 · 索引公布日 2023-03-30，施行日 2023-03-30
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
-/

namespace LocalLaw.«重庆市».«重庆市人民代表大会常务委员会议事规则»

/- 原文
第十二条　常委会会议须有常委会全体组成人员的过半数出席，始得举行。
遇有特殊情况，经主任会议决定，常委会组成人员可以通过网络视频等方式出席会议。
-/

/- 会议出席。举行会议要求出席人数超过全体成员半数。特殊情况下，主任会议决定后可通过视频等方式出席。 -/
def hasMeetingQuorum (total present : Nat) : Bool :=
  decide (total < 2 * present)

def remoteAttendanceAllowed (specialCase chairDecision : Bool) : Bool :=
  specialCase && chairDecision

theorem halfInsufficientDespiteRemotePermission (n : Nat) :
    remoteAttendanceAllowed true true = true ∧ hasMeetingQuorum (2 * n) n = false := by
  simp [remoteAttendanceAllowed, hasMeetingQuorum]

example : hasMeetingQuorum 10 6 = true := by decide
example : hasMeetingQuorum 10 5 = false := by decide
example : remoteAttendanceAllowed true false = false := by decide

/- 原文
第二十二条　常委会组成人员五人以上联名，可以向常委会提出属于常委会职权范围内的议案，由主任会议决定是否提请常委会会议审议，或者先交市人大有关专门委员会审议，提出报告，再决定是否提请常委会会议审议。
不提请常委会会议审议的议案，主任会议应当向常委会会议报告，或者向提议案人说明。
-/

/- 联名提案与未提请时的处理。五名以上组成人员可联名提出职权范围内的议案。未提请审议的，主任会议应报告常委会会议或向提案人说明。 -/
def jointMotionAllowed (members : Nat) (withinPowers : Bool) : Bool :=
  decide (5 ≤ members) && withinPowers

def motionDispositionCompliant (referred reported explained : Bool) : Bool :=
  referred || reported || explained

theorem unreferredMotionRequiresExplanationWithoutReport (explained : Bool)
    (h : motionDispositionCompliant false false explained = true) : explained = true := by
  simpa [motionDispositionCompliant] using h

example : jointMotionAllowed 5 true = true := by decide
example : jointMotionAllowed 4 true = false := by decide
example : jointMotionAllowed 5 false = false := by decide
example : motionDispositionCompliant false true false = true := by decide
example : motionDispositionCompliant false false false = false := by decide

/- 原文
第三十一条　常委会根据年度工作计划和需要听取专项工作报告、计划执行情况报告、预算执行情况报告、审计工作报告、执法检查报告、备案审查工作情况报告等各类报告。
市人民政府、市监察委员会、市高级人民法院、市人民检察院应当在常委会举行会议二十日前，由其办事机构将报告先送交有关专门委员会或者常委会有关工作机构征求意见，有关专门委员会或者常委会有关工作机构可以提出意见；修改后的报告，在常委会举行会议十日前送交常委会。
-/

/- 指定机关工作报告的两阶段提交。有关办事机构至少提前二十日向相应机构送征求意见稿，修改稿至少提前十日送常委会。 -/
def reportDeadlinesMet (consultationLead finalLead : Nat) : Bool :=
  decide (20 ≤ consultationLead) && decide (10 ≤ finalLead)

theorem finalDeadlineDoesNotCureLateConsultation (days : Nat) (h : days < 20) :
    reportDeadlinesMet days 10 = false := by
  simp [reportDeadlinesMet, Nat.not_le_of_lt h]

example : reportDeadlinesMet 20 10 = true := by decide
example : reportDeadlinesMet 19 10 = false := by decide
example : reportDeadlinesMet 20 9 = false := by decide

/- 原文
第四十三条　常委会组成人员和列席会议人员，在常委会全体会议、分组会议和联组会议上的发言应当围绕议题进行。
在全体会议和联组会议上的发言，不超过十分钟；在分组会议上，第一次发言不超过十五分钟，第二次对同一问题的发言不超过十分钟。经会议主持人同意的，可以延长发言时间。
在常委会会议上的发言，由工作人员记录，经发言人核对签字后，编印会议简报并存档。会议简报可以为纸质版，也可以为电子版。
-/

/- 发言议题及明定的发言时长。全体会议和联组会议发言至多十分钟，分组会议首次发言至多十五分钟、第二次对同一问题发言至多十分钟。主持人同意可延长适用的时限，发言仍应围绕议题。 -/
inductive TimedSpeechKind where
  | plenary | jointGroup | firstInGroup | secondOnSameIssueInGroup

def speechLimit : TimedSpeechKind → Nat
  | .firstInGroup => 15
  | .plenary | .jointGroup | .secondOnSameIssueInGroup => 10

def timedSpeechCompliant (kind : TimedSpeechKind) (minutes : Nat)
    (onTopic chairApprovedExtension : Bool) : Bool :=
  onTopic && (decide (minutes ≤ speechLimit kind) || chairApprovedExtension)

theorem extensionDoesNotWaiveRelevance (kind : TimedSpeechKind) (minutes : Nat) :
    timedSpeechCompliant kind minutes false true = false := by
  simp [timedSpeechCompliant]

example : timedSpeechCompliant .firstInGroup 15 true false = true := by decide
example : timedSpeechCompliant .secondOnSameIssueInGroup 11 true false = false := by decide
example : timedSpeechCompliant .jointGroup 11 true true = true := by decide

end LocalLaw.«重庆市».«重庆市人民代表大会常务委员会议事规则»


/- 《重庆市人民代表大会常务委员会议事规则》
重庆市人民代表大会常务委员会 · 索引公布日 2023-03-30，施行日 2023-03-30
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民代表大会常务委员会议事规则».Extra4

/- 原文
第四条　常委会主任、副主任、秘书长和委员为常委会组成人员。
-/

/- 常委会组成。主任、副主任、秘书长和委员为组成人员。 -/
inductive StandingCommitteeRole where
  | chair | deputyChair | secretaryGeneral | member | other
  deriving DecidableEq
def standingCommitteeMember (role : StandingCommitteeRole) : Bool := role != .other
theorem standingCommitteeCompositionIff (role : StandingCommitteeRole) :
    standingCommitteeMember role = true ↔ role = .chair ∨ role = .deputyChair ∨
      role = .secretaryGeneral ∨ role = .member := by
  cases role <;> decide
example : standingCommitteeMember .secretaryGeneral = true := by decide
example : standingCommitteeMember .other = false := by decide

/- 原文
第十五条　常委会举行会议的时候，先通过会议议程，然后按议程逐项进行。
-/

/- 会议议程顺序。会议议程须先通过，再按议程逐项进行。 -/
def mayProceedWithAgendaItem (approvedAgenda pendingItems : List Nat) (agendaAlreadyApproved : Bool) (item : Nat) : Bool :=
  agendaAlreadyApproved && (pendingItems.head? == some item) && approvedAgenda.contains item
theorem agendaSequenceBeforeAnyItem (agenda pendingItems : List Nat) (item : Nat) :
    mayProceedWithAgendaItem agenda pendingItems false item = false := by rfl
example : mayProceedWithAgendaItem [1, 2] [2] true 2 = true := by decide
example : mayProceedWithAgendaItem [1, 2] [1, 2] true 2 = false := by decide

/- 原文
第三十九条　质询案经主任会议决定交受质询机关答复，或者先交市人大有关专门委员会审议，提出意见，再决定交受质询机关答复。
-/

/- 质询答复程序。主任会议直接交答复，或者先交专委会审议提意见再交答复。 -/
def questionReferralComplies (usesPriorCommitteeReview reviewCompleted opinionGiven chairsDecided referredForReply : Bool) : Bool :=
  (!usesPriorCommitteeReview || (reviewCompleted && opinionGiven)) && chairsDecided && referredForReply
theorem questionCommitteeReviewIff (reviewCompleted opinionGiven : Bool) :
    questionReferralComplies true reviewCompleted opinionGiven true true = true ↔
    reviewCompleted = true ∧ opinionGiven = true := by
  simp [questionReferralComplies, Bool.and_eq_true]
example : questionReferralComplies false false false true true = true := by decide
example : questionReferralComplies true false true true true = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民代表大会常务委员会议事规则».Extra4

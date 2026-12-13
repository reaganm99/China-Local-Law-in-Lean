import Std

/-
《北京市人民代表大会常务委员会议事规则》 · 2022年11月25日修订并施行
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
-/

namespace LocalLaw.«北京市».«人大常委会议事»

/- 原文
第六条　常务委员会会议有常务委员会全体组成人员的过半数出席，始得举行。
常务委员会组成人员应当按时出席常务委员会会议，因健康或者特殊原因不能出席常务委员会会议的，应当按规定请假。
遇有特殊情况，经市人民代表大会常务委员会主任会议（以下简称主任会议）决定，常务委员会组成人员可以通过网络视频方式出席会议。
-/

/- 出席者按现场与视频去重计数，二者之和须在全体组成人员人数以内。 -/
def standingQuorum (total inPerson byVideo : Nat)
    (specialCircumstances videoAuthorized : Bool) : Prop :=
  inPerson + byVideo ≤ total ∧
    total < 2 * (inPerson + if specialCircumstances && videoAuthorized then byVideo else 0)

theorem videoAttendanceRequiresAuthorization (total inPerson byVideo : Nat) (special : Bool) :
    standingQuorum total inPerson byVideo special false ↔
      inPerson + byVideo ≤ total ∧ total < 2 * inPerson := by
  simp [standingQuorum]

example : standingQuorum 60 30 1 true true := by simp [standingQuorum]
example : ¬ standingQuorum 60 30 1 true false := by simp [standingQuorum]
example : ¬ standingQuorum 60 30 1 false true := by simp [standingQuorum]

/- 原文
第八条　常务委员会举行会议，应当在会议举行七日前，将开会日期、建议会议讨论的主要事项通知常务委员会组成人员和列席会议的人员，同时将准备审议的主要文件发给常务委员会组成人员。
临时召集的会议不适用前款规定。
-/

/- daysAhead 为发出通知时距举行会议的日数。通知须覆盖组成人员及列席人员。 -/
def standingNoticeCompliant (extraordinary : Bool) (daysAhead : Nat)
    (dateAndMainItemsNotified documentsSentAtSameTime : Bool) : Prop :=
  extraordinary = true ∨
    (7 ≤ daysAhead ∧ dateAndMainItemsNotified = true ∧ documentsSentAtSameTime = true)

theorem regularNoticeConditions (daysAhead : Nat) (notified documents : Bool) :
    standingNoticeCompliant false daysAhead notified documents ↔
      7 ≤ daysAhead ∧ notified = true ∧ documents = true := by
  simp [standingNoticeCompliant]

example : standingNoticeCompliant false 7 true true := by simp [standingNoticeCompliant]
example : ¬ standingNoticeCompliant false 6 true true := by simp [standingNoticeCompliant]
example : ¬ standingNoticeCompliant false 7 true false := by simp [standingNoticeCompliant]
example : standingNoticeCompliant true 0 false false := by simp [standingNoticeCompliant]

/- 原文
第二十三条　主任会议、市人民代表大会各专门委员会、提议案的机关或者常务委员会组成人员五人以上联名，可以对拟提请常务委员会全体会议表决的议案提出修正案。
修正案应当采用书面形式，在议案交付表决至少一日前提出，并附有修正案草案。
-/

inductive AmendmentProposer where
  | councilOfChairs
  | specialCommittee
  | originalProposingBody
  | members (signers : Nat)

/- 议案已拟提请常务委员会全体会议表决，signers 只计组成人员。 -/
def amendmentSubmissionValid (proposer : AmendmentProposer) (daysAhead : Nat)
    (written draftAttached : Bool) : Prop :=
  (match proposer with
    | .councilOfChairs | .specialCommittee | .originalProposingBody => True
    | .members signers => 5 ≤ signers) ∧
  1 ≤ daysAhead ∧ written = true ∧ draftAttached = true

theorem fourMembersCannotAmend :
    ¬ amendmentSubmissionValid (.members 4) 1 true true := by simp [amendmentSubmissionValid]

example : amendmentSubmissionValid (.members 5) 1 true true := by simp [amendmentSubmissionValid]
example : amendmentSubmissionValid .specialCommittee 1 true true := by simp [amendmentSubmissionValid]
example : ¬ amendmentSubmissionValid .councilOfChairs 0 true true := by simp [amendmentSubmissionValid]
example : ¬ amendmentSubmissionValid .originalProposingBody 1 true false := by simp [amendmentSubmissionValid]

/- 原文
第四十条　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以向主任会议提出由受质询机关再作答复的要求。必要时，常务委员会可以作出决议，由受质询机关执行。
-/

/- 以原质询案的全体提出者为分母，只计算其中对答复不满意的人数。 -/
def mayRequestAnotherAnswer (originalProposers dissatisfied : Nat) : Prop :=
  dissatisfied ≤ originalProposers ∧ originalProposers < 2 * dissatisfied

theorem halfOfProposersCannotRequestAnotherAnswer (half : Nat) :
    ¬ mayRequestAnotherAnswer (2 * half) half := by
  simp [mayRequestAnotherAnswer]

example : mayRequestAnotherAnswer 6 4 := by simp [mayRequestAnotherAnswer]
example : ¬ mayRequestAnotherAnswer 6 3 := by simp [mayRequestAnotherAnswer]

/- 原文
第四十五条　常务委员会会议表决议案和决议，由常务委员会以全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
出席会议的常务委员会组成人员应当参加表决。表决时，常务委员会组成人员可以表示赞成，可以表示反对，也可以表示弃权。
-/

/- 适用于本条所定的议案和决议表决票数门槛。法规案的专门程序见第二十条。 -/
def standingMotionPasses (total yesVotes : Nat) : Prop :=
  yesVotes ≤ total ∧ total < 2 * yesVotes

theorem votesAtOrBelowHalfDoNotPass (total yesVotes : Nat)
    (insufficient : 2 * yesVotes ≤ total) :
    ¬ standingMotionPasses total yesVotes := by
  unfold standingMotionPasses
  omega

example : standingMotionPasses 60 31 := by simp [standingMotionPasses]
example : ¬ standingMotionPasses 60 30 := by simp [standingMotionPasses]

end LocalLaw.«北京市».«人大常委会议事»


/- 《北京市人民代表大会常务委员会议事规则》
北京市人民代表大会常务委员会 · 索引公布日 2022-11-25，施行日 2022-11-25
https://flk.npc.gov.cn/detail?id=ff80818185e7f939018601ecb0cb47a9
-/

namespace LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会议事规则».Extra44

/- 原文
第四十四条　会议主持人宣布议案交付表决后，常务委员会组成人员不再对议案发表意见，但与表决有关的程序问题不受此限。
-/

/- 表决宣布后发言规则及例外。主持人交付表决后常委会成员不得再就议案发言，但可发表与表决有关的程序意见 -/
def committeePostVoteAnnouncementSpeechRule (standingCommitteeMember votingAnnounced opinionOnMotion voteProcedureIssue : Bool) : Bool :=
  standingCommitteeMember && votingAnnounced && opinionOnMotion && !voteProcedureIssue

theorem committeePostVoteAnnouncementSpeechRuleBoundary :
    committeePostVoteAnnouncementSpeechRule true true true false = true ∧ committeePostVoteAnnouncementSpeechRule true true true true = false := by decide

example : committeePostVoteAnnouncementSpeechRule true true true false = true := by decide
example : committeePostVoteAnnouncementSpeechRule true true true true = false := by decide

end LocalLaw.«北京市».«本级».«北京市人民代表大会常务委员会议事规则».Extra44

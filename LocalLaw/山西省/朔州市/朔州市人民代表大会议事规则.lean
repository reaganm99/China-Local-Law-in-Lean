import Std

/- 《朔州市人民代表大会议事规则》
朔州市人民代表大会 · 索引公布日 2017-05-22，施行日 2017-05-22
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会议事规则»

/- 原文
第四条　市人民代表大会会议每年至少举行一次。一般在省人民代表大会会议之后召开。
市人民代表大会常务委员会（以下简称常务委员会）认为必要，或者有五分之一以上市人大代表提议，可以临时召开代表大会会议。
-/

/- 临时会议。常委会认为必要或者五分之一以上市人大代表提议，可以临时召开。 -/
def temporaryMeeting (necessary : Bool) (proposers total : Nat) : Prop :=
  necessary = true ∨ (0 < total ∧ total ≤ 5 * proposers)

theorem temporaryMeetingWithoutCommitteeDecision (proposers total : Nat) :
    temporaryMeeting false proposers total ↔ 0 < total ∧ total ≤ 5 * proposers := by
  simp [temporaryMeeting]

example : temporaryMeeting false 20 100 := by unfold temporaryMeeting; decide
example : ¬ temporaryMeeting false 19 100 := by unfold temporaryMeeting; decide

/- 原文
第十条　市人民代表大会会议举行前，市人大代表按照县（区）组成代表团，驻本市的部队代表编入所在县（区）代表团。
各代表团应当做好市人大代表和列席人员的报到工作。
各代表团全体会议推选代表团团长一人、副团长一至二人。代表团推选代表团团长、副团长会议，由主任会议确定的临时召集人主持。
各代表团可以分设若干代表小组，小组召集人由代表小组会议推选。
-/

/- 代表团团长及副团长。代表团全体会议推选一名团长和一至两名副团长。 -/
def delegationLeadership (heads deputies : Nat) : Prop :=
  heads = 1 ∧ 1 ≤ deputies ∧ deputies ≤ 2

theorem deputyCountWithOneHead (deputies : Nat) :
    delegationLeadership 1 deputies ↔ deputies = 1 ∨ deputies = 2 := by
  unfold delegationLeadership
  omega

example : delegationLeadership 1 2 := by unfold delegationLeadership; decide
example : ¬ delegationLeadership 1 3 := by unfold delegationLeadership; decide

/- 原文
第十八条　主席团会议应当有三分之二以上的主席团成员出席，方可举行。
主席团的决定，采用电子表决器表决或者举手表决的方式进行，以主席团全体成员的过半数通过。
-/

/- 主席团会议和决定。出席人数至少达到全体成员的三分之二，决定以电子表决或举手表决获得全体成员过半数同意。 -/
def presidiumDecision (electronic showOfHands : Bool) (present votes total : Nat) : Prop :=
  0 < total ∧ 2 * total ≤ 3 * present ∧
    (electronic = true ∨ showOfHands = true) ∧ total < 2 * votes

theorem exactHalfDoesNotPass (electronic showOfHands : Bool) (present votes : Nat) :
    ¬ presidiumDecision electronic showOfHands present votes (2 * votes) := by
  simp [presidiumDecision]

example : presidiumDecision false true 8 7 12 := by unfold presidiumDecision; decide
example : ¬ presidiumDecision true false 7 7 12 := by unfold presidiumDecision; decide

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会议事规则»


/- 《朔州市人民代表大会议事规则》
朔州市人民代表大会 · 索引公布日 2017-05-22，施行日 2017-05-22
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市人民代表大会议事规则».Extra6

/- 原文
第六条　市人民代表大会会议有三分之二以上的市人大代表出席，方可举行。
-/

/- 会议出席门槛。实际出席人数达到全体代表人数三分之二才达到门槛 -/
def meetsMeetingQuorum (present total : Nat) : Bool :=
  decide (2 * total ≤ 3 * present)
theorem meetingQuorumIff (present total : Nat) :
    meetsMeetingQuorum present total = true ↔ 2 * total ≤ 3 * present := by
  simp [meetsMeetingQuorum]
example : meetsMeetingQuorum 8 12 = true := by decide
example : meetsMeetingQuorum 7 12 = false := by decide

/- 原文
第二十条　主席团常务主席召集并主持主席团会议。
-/

/- 主席团会议职责。主席团常务主席召集并主持会议 -/
inductive PresidiumRole where
  | standingChair | otherMember
def article20Assignments : PresidiumRole → List String
  | .standingChair => ["convene", "preside"]
  | .otherMember => []
theorem standingChairDuties :
    "convene" ∈ article20Assignments .standingChair ∧
    "preside" ∈ article20Assignments .standingChair := by decide
example : "preside" ∈ article20Assignments .standingChair := by decide
example : "convene" ∉ article20Assignments .otherMember := by decide

/- 原文
第二十五条　在举行市人民代表大会会议时，主席团成员在主席台就座，市长、副市长、市中级人民法院院长、市人民检察院检察长也在主席台就座，经主席团同意的其他有关人士，也可在主席台就座。
担任每次代表大会全体会议的执行主席，在主席台前排就座。
-/

/- 主席台就座和前排安排。规定职务就座主席台，其他有关人士须经主席团同意，全体会议执行主席就座前排 -/
inductive PlatformRole where
  | presidiumMember | mayor | deputyMayor | courtPresident | chiefProcurator
  | plenaryExecutiveChair | otherRelevantPerson
inductive PlatformSeat where
  | platform | frontRow
  deriving DecidableEq
def platformSeat (approved : Bool) : PlatformRole → Option PlatformSeat
  | .presidiumMember | .mayor | .deputyMayor | .courtPresident | .chiefProcurator =>
      some .platform
  | .plenaryExecutiveChair => some .frontRow
  | .otherRelevantPerson => if approved then some .platform else none
theorem platformSeatingRules (approved : Bool) :
    platformSeat approved .plenaryExecutiveChair = some .frontRow ∧
    (platformSeat approved .otherRelevantPerson = some .platform ↔ approved = true) := by
  cases approved <;> decide
example : platformSeat false .courtPresident = some .platform := by decide
example : platformSeat false .otherRelevantPerson = none := by decide

/- 原文
第六十二条　代表团或市人大代表联名提出质询案的范围主要是：有关实施宪法、法律、行政法规和地方性法规方面的问题；有关贯彻国家方针、政策方面的问题；有关失职、渎职及决策方面的问题；有关执行上级和本级人民代表大会及其常务委员会的决议、决定方面的问题；其他需要质询的事项。
-/

/- 质询主体与事项范围。代表团或联名代表可以提出列举事项和其他需要质询的事项 -/
inductive InquirySubmitter where
  | delegation | jointMembers | singleMember
inductive InquiryTopic where
  | legalImplementation | nationalPolicies | derelictionOrDecisionMaking
  | congressResolutions | other (requiresInquiry : Bool)
def withinInquiryScope (who : InquirySubmitter) (topic : InquiryTopic) : Bool :=
  match who, topic with
  | .singleMember, _ => false
  | _, .other needed => needed
  | _, _ => true
theorem jointInquiryOtherIssue (needed : Bool) :
    withinInquiryScope .jointMembers (.other needed) = true ↔ needed = true := by
  cases needed <;> decide
example : withinInquiryScope .delegation .congressResolutions = true := by decide
example : withinInquiryScope .singleMember .nationalPolicies = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市人民代表大会议事规则».Extra6

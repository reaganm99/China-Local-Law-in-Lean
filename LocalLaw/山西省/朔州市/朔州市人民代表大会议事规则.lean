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

import Std

/- 《云南省乡镇人民代表大会主席团工作条例》
云南省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127e090971f77
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
-/

namespace LocalLaw.«云南省».«本级».«云南省乡镇人民代表大会主席团工作条例»

/- 原文
第四条　乡、民族乡、镇的人民代表大会主席团由五至十一人组成。
主席团成员由上届人民代表大会主席团在新一届人民代表大会代表中提出候选人建议名单，由新一届本级人民代表大会第一次会议的第一次全体会议选举产生。
主席团成员不得担任本级人民政府的职务。
-/

/- 主席团人数与兼职。主席团人数为五至十一人，成员不得担任本级人民政府职务。 -/
def rosterMeetsSizeAndOfficeRules (members : Nat) (holdsLocalGovernmentOffice : Bool) : Prop :=
  5 ≤ members ∧ members ≤ 11 ∧ holdsLocalGovernmentOffice = false

theorem presidiumHasAtLeastFive {members : Nat} {holdsOffice : Bool}
    (h : rosterMeetsSizeAndOfficeRules members holdsOffice) : 5 ≤ members :=
  h.1

example : rosterMeetsSizeAndOfficeRules 11 false := by unfold rosterMeetsSizeAndOfficeRules; decide
example : ¬ rosterMeetsSizeAndOfficeRules 12 false := by unfold rosterMeetsSizeAndOfficeRules; decide
example : ¬ rosterMeetsSizeAndOfficeRules 5 true := by unfold rosterMeetsSizeAndOfficeRules; decide

/- 原文
第九条　乡、民族乡、镇的人民代表大会主席团在本级人民代表大会闭会期间，每三个月至少举行一次会议。
主席团会议，必须有主席团全体成员的过半数出席，才能举行。
主席团决定问题，以全体成员的过半数通过。
-/

/- 闭会期间主席团会议及表决。每三个月至少开会一次，出席与赞成票分别须超过全体成员半数。 -/
def meetsMeetingAndVoteRules (meetingsInThreeMonths total attending inFavor : Nat) : Prop :=
  1 ≤ meetingsInThreeMonths ∧ total < 2 * attending ∧ total < 2 * inFavor

theorem decisionReceivesMajorityOfAllMembers {meetings total attending inFavor : Nat}
    (h : meetsMeetingAndVoteRules meetings total attending inFavor) : total < 2 * inFavor :=
  h.2.2

example : meetsMeetingAndVoteRules 1 8 6 5 := by unfold meetsMeetingAndVoteRules; decide
example : ¬ meetsMeetingAndVoteRules 1 8 6 4 := by unfold meetsMeetingAndVoteRules; decide
example : ¬ meetsMeetingAndVoteRules 0 8 6 5 := by unfold meetsMeetingAndVoteRules; decide

end LocalLaw.«云南省».«本级».«云南省乡镇人民代表大会主席团工作条例»

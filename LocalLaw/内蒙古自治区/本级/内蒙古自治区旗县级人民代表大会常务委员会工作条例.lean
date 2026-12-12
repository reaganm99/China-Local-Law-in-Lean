import Std

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-11-30，施行日 2023-11-30
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旗县级人民代表大会常务委员会工作条例»

/- 原文
第二十八条　常务委员会会议必须有全体组成人员过半数出席，始得举行。
-/

/- 常务委员会会议出席门槛。举行会议要求出席人数超过全体组成人员的一半。 -/
def hasMeetingQuorum (total attending : Nat) : Bool :=
  decide (total < 2 * attending)

theorem exactlyHalfInsufficient (attending : Nat) :
    hasMeetingQuorum (2 * attending) attending = false := by simp [hasMeetingQuorum]

example : hasMeetingQuorum 11 6 = true := by decide
example : hasMeetingQuorum 10 5 = false := by decide

/- 原文
第二十九条　常务委员会会议议程草案，由主任会议拟定，提交常务委员会全体会议通过。
常务委员会举行会议，应当在会议举行十五日前，将开会日期、建议会议议程草案通知常务委员会组成人员和有关机关，对重大问题要组织常务委员会组成人员或者办事机构进行调查研究，做好会议准备工作。
-/

/- 会议议程和会前准备。要求主任会议拟定议程草案，由全体会议通过，至少提前十五天向规定对象通知日期及议程草案。重大问题还需组织调查研究。 -/
def meetingPreparationReady (daysBefore : Nat)
    (draftByChairMeeting approvedByPlenary notifiedMembersAndOrgans
      dateIncluded draftIncluded majorIssue researchOrganized : Bool) : Bool :=
  decide (15 ≤ daysBefore) && draftByChairMeeting && approvedByPlenary &&
    notifiedMembersAndOrgans && dateIncluded && draftIncluded &&
    (!majorIssue || researchOrganized)

theorem majorIssueRequiresResearch (days : Nat) (a b c d e : Bool) :
    meetingPreparationReady days a b c d e true false = false := by
  simp [meetingPreparationReady]

example : meetingPreparationReady 15 true true true true true true true = true := by decide
example : meetingPreparationReady 14 true true true true true false false = false := by decide
example : meetingPreparationReady 15 true true true true false false false = false := by decide

/- 原文
第三十四条　主任会议或者五分之一以上的常务委员会组成人员书面联名，可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，由全体会议决定。
调查委员会由主任委员、副主任委员和委员组成，由主任会议在常务委员会组成人员和其他代表中提名，提请全体会议通过。
调查委员会应当向本级人民代表大会常务委员会提出调查报告。常务委员会根据调查委员会的报告，可以作出相应的决议。
-/

/- 特定问题调查委员会提议和决定。主任会议或五分之一以上常务委员会组成人员书面联名可以提议组织调查委员会，再由全体会议决定。 -/
def investigationCommitteeMayOrganize (total signers : Nat)
    (chairMeetingProposal writtenJointSignature plenaryDecision : Bool) : Bool :=
  (chairMeetingProposal || (writtenJointSignature && decide (total ≤ 5 * signers))) &&
    plenaryDecision

theorem memberProposalRequiresWrittenJointSignature (total signers : Nat) (decision : Bool) :
    investigationCommitteeMayOrganize total signers false false decision = false := by
  simp [investigationCommitteeMayOrganize]

example : investigationCommitteeMayOrganize 20 4 false true true = true := by decide
example : investigationCommitteeMayOrganize 21 4 false true true = false := by decide
example : investigationCommitteeMayOrganize 20 0 true false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区旗县级人民代表大会常务委员会工作条例»

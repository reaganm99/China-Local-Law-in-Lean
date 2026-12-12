import Std

/- 《新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-10-07，施行日 2022-10-07
https://flk.npc.gov.cn/detail?id=ff80818186024df301861136b9ee6913
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第九条　下列机关或者人员可以依法向常务委员会提出有关重大事项的议案：
（一）常务委员会主任会议；
（二）自治区人民政府；
（三）自治区人民代表大会专门委员会；
（四）常务委员会组成人员五人以上联名。
-/

/- 重大事项议案提案主体。主任会议、自治区人民政府、自治区人大专门委员会和至少五名常委会组成人员联名可依法提出议案。 -/
inductive ProposalSponsor where
  | chairMeeting
  | regionalGovernment
  | specialCommittee
  | jointMembers (count : Nat)
  | other

def eligibleSponsor : ProposalSponsor → Prop
  | .chairMeeting | .regionalGovernment | .specialCommittee => True
  | .jointMembers count => 5 ≤ count
  | .other => False

theorem fewerThanFiveMembersCannotPropose (count : Nat) (insufficient : count < 5) :
    ¬ eligibleSponsor (.jointMembers count) := by
  exact Nat.not_le_of_gt insufficient

example : eligibleSponsor (.jointMembers 5) := by unfold eligibleSponsor; decide
example : ¬ eligibleSponsor (.jointMembers 4) := by unfold eligibleSponsor; decide

/- 原文
第十三条　重大事项议案、报告一般应当在常务委员会会议举行的二十日前报常务委员会办事机构。因特殊情况需要临时报告的除外。
-/

/- 重大事项议案、报告送达期限。议案、报告一般须至少提前二十日送达，因特殊情况需要临时报告的适用例外。 -/
def meetsSubmissionDeadline (daysBefore : Nat) (specialTemporaryReport : Bool) : Prop :=
  20 ≤ daysBefore ∨ specialTemporaryReport = true

theorem shortNoticeRequiresSpecialReport (daysBefore : Nat) (short : daysBefore < 20)
    (specialTemporaryReport : Bool)
    (timely : meetsSubmissionDeadline daysBefore specialTemporaryReport) :
    specialTemporaryReport = true := by
  exact timely.resolve_left (Nat.not_le_of_gt short)

example : meetsSubmissionDeadline 20 false := by unfold meetsSubmissionDeadline; decide
example : meetsSubmissionDeadline 19 true := by unfold meetsSubmissionDeadline; decide
example : ¬ meetsSubmissionDeadline 19 false := by unfold meetsSubmissionDeadline; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区人民代表大会常务委员会讨论决定重大事项的规定»

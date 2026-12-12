import Std

/- 《海南省人民代表大会常务委员会讨论、决定重大事项的规定》
海南省人民代表大会常务委员会 · 索引公布日 1999-08-05
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f927fb39d6
-/

namespace LocalLaw.«海南省».«本级».«海南省人民代表大会常务委员会讨论、决定重大事项的规定»

/- 原文
第四条　下列机关或者人员可以向省人大常委会提出讨论、决定重大事项的议案：
(一)省人大常委会主任会议；
(二)省人民政府；
(三)省高级人民法院；
(四)省人民检察院；
(五)省人大常委会组成人员5人以上联名。
-/

/- 议案提出主体。列明的四个机关可以提出议案，常委会组成人员须至少五人联名。 -/
inductive ProposalOrigin where
  | directors | government | highCourt | procuratorate | members (count : Nat)

def eligibleProposal : ProposalOrigin → Prop
  | .directors | .government | .highCourt | .procuratorate => True
  | .members count => 5 ≤ count

theorem membersBelowThreshold {count : Nat} (below : count < 5) :
    ¬ eligibleProposal (.members count) :=
  Nat.not_le_of_lt below

example : eligibleProposal (.members 5) := by unfold eligibleProposal; decide
example : ¬ eligibleProposal (.members 4) := by unfold eligibleProposal; decide

/- 原文
第七条　对依照本规定第二条规定提请讨论决定的重大事项，省人大常委会应当在2个月内审议，并作出决定。省人大常委会审议时，认为不需要作出决定的，可以交由有关部门办理，有关部门应当在2个月内报告办理结果。
本规定第二条所列重大事项，依照法律规定需报国务院及有关部门审批的，应当经省人大常委会讨论，再按照国家有关规定办理。
省人大常委会听取审议重大事项报告，认为必要时，可以作出相应的决定。
-/

/- 第一款转交办理分支。常委会审议认为无需作出决定时可以转交有关部门办理，部门须在两个月内报告结果。 -/
def referralComplies (noDecisionNeeded : Prop) (reportMonths : Nat) : Prop :=
  noDecisionNeeded ∧ reportMonths ≤ 2

theorem referralRequiresNoDecision {noDecisionNeeded : Prop} {reportMonths : Nat}
    (needsDecision : ¬ noDecisionNeeded) :
    ¬ referralComplies noDecisionNeeded reportMonths := by
  intro referral
  exact needsDecision referral.1

example : referralComplies True 2 := by unfold referralComplies; decide
example : ¬ referralComplies True 3 := by unfold referralComplies; decide

end LocalLaw.«海南省».«本级».«海南省人民代表大会常务委员会讨论、决定重大事项的规定»

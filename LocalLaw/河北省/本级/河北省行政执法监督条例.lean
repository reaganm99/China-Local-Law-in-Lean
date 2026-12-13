import Std

/- 《河北省行政执法监督条例》
河北省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc106f8142d74
-/

namespace LocalLaw.«河北省».«本级».«河北省行政执法监督条例»

/- 原文
第二十二条　被监督机关逾期不改正或者拒不改正的，行政执法监督机关可以根据行政执法行为的性质、程度等情况，分别作出责令限期履行、责令补正或者改正、撤销、确认违法或者无效的决定，并制发《行政执法监督决定书》，但当事人已对该具体行政执法行为申请行政复议或者提起行政诉讼的除外。
-/

/- 监督决定的适用条件。逾期不改正或者拒不改正时，监督机关可以依行为性质和程度等情况决定处理；当事人已就同一行为申请复议或起诉的，适用例外 -/
def canIssueSupervisionDecision (overdueUncorrected refusesCorrection
    reviewRequested suitFiled : Bool) : Bool :=
  (overdueUncorrected || refusesCorrection) && !(reviewRequested || suitFiled)

theorem pendingChallengeBarsDecision (overdueUncorrected refusesCorrection reviewRequested
    suitFiled : Bool) (challenge : (reviewRequested || suitFiled) = true) :
    canIssueSupervisionDecision overdueUncorrected refusesCorrection reviewRequested suitFiled =
      false := by
  unfold canIssueSupervisionDecision
  rw [challenge]
  simp

example : canIssueSupervisionDecision false true false false = true := by decide
example : canIssueSupervisionDecision true false true false = false := by decide
example : canIssueSupervisionDecision false false false false = false := by decide

/- 原文
第二十六条　行政执法监督机关可以将行政执法监督工作中的有关情况予以通报，发现行政执法问题突出、造成重大影响的，可以约谈被监督机关的负责人。
-/

/- 约谈被监督机关负责人。发现行政执法问题突出并造成重大影响的，监督机关可以约谈负责人 -/
def canMeetAgencyHead (prominentEnforcementProblem majorImpact : Bool) : Bool :=
  prominentEnforcementProblem && majorImpact

theorem majorImpactRequiredForMeeting (prominentEnforcementProblem : Bool) :
    canMeetAgencyHead prominentEnforcementProblem false = false := by
  simp [canMeetAgencyHead]

example : canMeetAgencyHead true true = true := by decide
example : canMeetAgencyHead true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省行政执法监督条例»

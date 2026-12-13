import Std

/- 《长春市人民代表大会议事规则》
长春市人民代表大会 · 索引公布日 2023-04-14，施行日 2023-04-14
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
-/

namespace LocalLaw.«吉林省».«长春市».«长春市人民代表大会议事规则»

/- 原文
第三十五条　对于确定为大会议案，但不列入大会议程的，有关机关应当根据大会通过的关于议案的处理决定办理，在市人民代表大会后，向市人民代表大会常务委员会提出议案办理方案的报告，并在市人民代表大会下次会议举行前，向常务委员会报告议案办理情况，经常务委员会审议通过后，向市人民代表大会下次会议作出书面报告。
-/

/- 确认属于大会议案但未列入大会议程的报告程序。办理机关应按大会处理决定办理，向常委会报告办理方案及进度，经常委会审议通过后向下次大会书面报告。 -/
def deferredMotionWrittenReportReady (recognized omittedFromAgenda followsDecision planReportedAfterMeeting progressReportedBeforeNextMeeting approvedByStandingCommittee : Bool) : Bool :=
  recognized && omittedFromAgenda && followsDecision && planReportedAfterMeeting &&
    progressReportedBeforeNextMeeting && approvedByStandingCommittee

theorem deferredMotionWrittenReportNeedsPriorSteps (decision plan progress approved : Bool)
    (ready : deferredMotionWrittenReportReady true true decision plan progress approved = true) :
    plan = true ∧ progress = true ∧ approved = true := by
  cases decision <;> cases plan <;> cases progress <;> cases approved <;>
    simp_all [deferredMotionWrittenReportReady]

example : deferredMotionWrittenReportReady true true true true true true = true := rfl
example : deferredMotionWrittenReportReady true true true true false true = false := rfl
example : deferredMotionWrittenReportReady true true true true true false = false := rfl

/- 原文
第五十二条　补选市人民代表大会常务委员会主任、副主任、秘书长、委员，市长、副市长，市监察委员会主任，市中级人民法院院长，市人民检察院检察长时，候选人数可以多于应选人数，也可以同应选人数相等。
-/

/- 本条所列职位补选的候选人数下限。候选人数与应选人数相等或更多均符合本条人数条件。 -/
def byElectionCandidateCountAllowed (candidates seats : Nat) : Prop :=
  seats ≤ candidates

theorem tooFewCandidatesFailByElectionCount (candidates seats : Nat) (h : candidates < seats) :
    ¬ byElectionCandidateCountAllowed candidates seats := by
  exact Nat.not_le_of_gt h

example : byElectionCandidateCountAllowed 2 2 := by
  unfold byElectionCandidateCountAllowed
  decide
example : byElectionCandidateCountAllowed 3 2 := by
  unfold byElectionCandidateCountAllowed
  decide
example : ¬ byElectionCandidateCountAllowed 1 2 := by
  unfold byElectionCandidateCountAllowed
  decide

end LocalLaw.«吉林省».«长春市».«长春市人民代表大会议事规则»

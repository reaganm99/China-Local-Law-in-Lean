import Std

/- 《呼和浩特市人民代表大会常务委员会议事规则》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ef26ed7062
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会议事规则»

/- 原文
第十三条　常务委员会会议公开举行。常务委员会会议会期、议程、日程和会议情况予以公开。必要时，经主任会议决定，可以暂不公开有关议程。
-/

/- 常委会会议有关议程的暂不公开。必要时经主任会议决定，可以暂不公开有关议程。 -/
def agendaWithholding (necessary directorsDecided : Bool) : Bool :=
  necessary && directorsDecided

theorem agendaWithholding_requiresDecision {necessary directorsDecided : Bool}
    (h : agendaWithholding necessary directorsDecided = true) :
    directorsDecided = true := (Bool.and_eq_true_iff.mp h).2

example : agendaWithholding true true = true := by decide
example : agendaWithholding true false = false := by decide
example : agendaWithholding false true = false := by decide

/- 原文
第十六条　在常务委员会会议举行时，常务委员会组成人员一人提出的对议案的修正案，获得常务委员会组成人员四人以上附议的，由主任会议决定是否提请常务委员会会议审议，或者先交有关专门委员会审议，提出报告，再决定是否提请常务委员会会议审议。
-/

/- 常委会会议期间一名组成人员提出的议案修正案。会议期间由一名组成人员提出且至少四名组成人员附议时，主任会议可以直接决定是否提请审议，也可先请专门委员会审议并报告，再作决定。 -/
inductive AmendmentReviewRoute where
  | directDecision
  | committeeReview (reportSubmitted : Bool)

def amendmentReviewRoute (inSession individualMemberProposed : Bool)
    (memberSeconders : Nat) (route : AmendmentReviewRoute) : Prop :=
  inSession = true ∧ individualMemberProposed = true ∧ 4 ≤ memberSeconders ∧
    match route with
    | .directDecision => True
    | .committeeReview reportSubmitted => reportSubmitted = true

theorem amendmentReviewRoute_committeeReport {inSession memberProposed : Bool}
    {seconders : Nat} {reportSubmitted : Bool}
    (h : amendmentReviewRoute inSession memberProposed seconders
      (.committeeReview reportSubmitted)) :
    reportSubmitted = true := h.2.2.2

example : amendmentReviewRoute true true 4 .directDecision := by
  unfold amendmentReviewRoute
  decide

example : amendmentReviewRoute true true 4 (.committeeReview true) := by
  unfold amendmentReviewRoute
  decide

example : ¬ amendmentReviewRoute true true 3 .directDecision := by
  unfold amendmentReviewRoute
  decide

example : ¬ amendmentReviewRoute true true 4 (.committeeReview false) := by
  unfold amendmentReviewRoute
  decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会议事规则»

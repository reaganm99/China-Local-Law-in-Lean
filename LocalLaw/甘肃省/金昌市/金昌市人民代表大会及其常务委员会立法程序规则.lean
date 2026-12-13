import Std

/- 《金昌市人民代表大会及其常务委员会立法程序规则》
金昌市人民代表大会 · 索引公布日 2025-06-05，施行日 2025-06-05
https://flk.npc.gov.cn/detail?id=ff808181971b89730197a5e46cac13c1
-/

namespace LocalLaw.«甘肃省».«金昌市».«金昌市人民代表大会及其常务委员会立法程序规则»

/- 原文
第三十二条　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，并听取有关专门委员会的审议意见或者常务委员会有关工作机构的审查意见，再由分组会议或者全体会议就法规案的必要性、可行性和有关专门性问题以及法规案中的主要问题进行审议。
-/

/- 常委会会议首次审议。先由全体会议听说明及审议或审查意见，再由分组或全体会议审议。 -/
def firstReviewProcedure (plenaryHearsExplanation specialCommitteeOpinion workingBodyOpinion groupReview plenaryReview hearingPrecedesReview : Bool) : Bool :=
  plenaryHearsExplanation && (specialCommitteeOpinion || workingBodyOpinion) && (groupReview || plenaryReview) && hearingPrecedesReview

theorem firstReviewProcedureBoundary (plenaryHearsExplanation specialCommitteeOpinion workingBodyOpinion groupReview plenaryReview hearingPrecedesReview : Bool) :
    firstReviewProcedure plenaryHearsExplanation specialCommitteeOpinion workingBodyOpinion groupReview plenaryReview hearingPrecedesReview = (plenaryHearsExplanation && (specialCommitteeOpinion || workingBodyOpinion) && (groupReview || plenaryReview) && hearingPrecedesReview) := by
  rfl

example : firstReviewProcedure true false true true false true = true := by decide
example : firstReviewProcedure true true false false true false = false := by decide

/- 原文
第五十一条　市人民代表大会常务委员会的地方性法规解释同地方性法规具有同等效力。
-/

/- 法规解释效力。市人大常委会作出的地方性法规解释与地方性法规同等效力。 -/
def interpretationEqualForce (cityStandingCommittee interpretsLocalRegulation : Bool) : Bool :=
  cityStandingCommittee && interpretsLocalRegulation

theorem interpretationEqualForceBoundary (cityStandingCommittee interpretsLocalRegulation : Bool) :
    interpretationEqualForce cityStandingCommittee interpretsLocalRegulation = (cityStandingCommittee && interpretsLocalRegulation) := by
  rfl

example : interpretationEqualForce true true = true := by decide
example : interpretationEqualForce true false = false := by decide

end LocalLaw.«甘肃省».«金昌市».«金昌市人民代表大会及其常务委员会立法程序规则»

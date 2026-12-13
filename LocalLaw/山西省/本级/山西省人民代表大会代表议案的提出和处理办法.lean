import Std

/- 《山西省人民代表大会代表议案的提出和处理办法》
山西省人民代表大会 · 索引公布日 2021-01-23，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d9a7ba0696
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会代表议案的提出和处理办法»

/- 原文
第二条　本办法所称代表议案，是指省人民代表大会会议期间代表团或者代表十人以上联名，向省人民代表大会提出属于省人民代表大会职权范围内的议事原案。
-/

/- 省人民代表大会代表议案的构成条件。会议期间向省人大提出其职权范围内的议事原案，提出主体为代表团或至少十人联名的代表。 -/
def isRepresentativeMotion (duringSession submittedToCongress withinAuthority byDelegation : Bool)
    (jointSigners : Nat) : Bool :=
  duringSession && submittedToCongress && withinAuthority &&
    (byDelegation || decide (10 ≤ jointSigners))

theorem belowTenWithoutDelegation (a b c : Bool) (n : Nat) (h : n < 10) :
    isRepresentativeMotion a b c false n = false := by
  have insufficient : ¬ 10 ≤ n := Nat.not_le_of_lt h
  simp [isRepresentativeMotion, insufficient]

example : isRepresentativeMotion true true true false 10 = true := by decide
example : isRepresentativeMotion true true true false 9 = false := by decide
example : isRepresentativeMotion false true true true 0 = false := by decide

/- 原文
第二十三条　主席团审议决定作为议案但不列入本次会议议程的，交省人民代表大会专门委员会在本次会议闭会后审议，或者由常务委员会交有关工作机构和办事机构处理。省人民代表大会专门委员会、常务委员会工作机构和办事机构应当在闭会后六个月内提出审议结果报告或者处理情况报告。
-/

/- 议案已决定作为议案但未列入本次会议议程后的报告期限。由专门委员会审议或常务委员会交其相关机构处理，闭会后六个月内出具相应报告。以已过去的月数表示期限。 -/
inductive Article23Route where
  | committeeReview
  | standingCommitteeReferral
  deriving DecidableEq

def article23ReportMeetsRequirement (route : Article23Route)
    (reviewReport handlingReport : Bool) (monthsAfterClosure : Nat) : Bool :=
  decide (monthsAfterClosure ≤ 6) && (match route with
    | .committeeReview => reviewReport
    | .standingCommitteeReferral => handlingReport)

theorem lateReportFails (route : Article23Route) (review handling : Bool)
    (months : Nat) (h : 6 < months) :
    article23ReportMeetsRequirement route review handling months = false := by
  have late : ¬ months ≤ 6 := Nat.not_le_of_lt h
  simp [article23ReportMeetsRequirement, late]

example : article23ReportMeetsRequirement .committeeReview true false 6 = true := by decide
example : article23ReportMeetsRequirement .standingCommitteeReferral false true 7 = false := by decide
example : article23ReportMeetsRequirement .standingCommitteeReferral true false 5 = false := by decide

end LocalLaw.«山西省».«本级».«山西省人民代表大会代表议案的提出和处理办法»

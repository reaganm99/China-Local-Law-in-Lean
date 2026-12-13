import Std

/- 《山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例》
山西省人民代表大会常务委员会 · 索引公布日 2021-05-28，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff8081817b338069017b37d26446067b
-/

namespace LocalLaw.«山西省».«本级».«山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第二条　不设区的市、市辖区人民代表大会常务委员会（以下简称常务委员会）可以在街道设立人大街道工委。
人大街道工委是常务委员会的工作机构，在常务委员会的领导下开展工作，对常务委员会负责，并向其报告工作。
-/

/- 街道人大工作机构。不设区的市或市辖区人大常委会可在街道设立工委。工委对常委会承担领导关系、负责和报告要求。 -/
def streetCommitteeRequirements (countyLevelCity cityDistrict underLeadership accountable reports : Bool) : Prop :=
  (countyLevelCity = true ∨ cityDistrict = true) ∧
    underLeadership = true ∧ accountable = true ∧ reports = true

theorem qualifyingCommitteeReports {city district leadership accountable reports : Bool}
    (h : streetCommitteeRequirements city district leadership accountable reports) :
    reports = true := h.2.2.2

example : streetCommitteeRequirements false true true true true := by
  unfold streetCommitteeRequirements
  decide

example : ¬ streetCommitteeRequirements true false true true false := by
  unfold streetCommitteeRequirements
  decide

/- 原文
第四条　人大街道工委由主任、副主任和若干名委员组成，至少配备一名专职工作人员。
人大街道工委的组成人员由常务委员会主任会议提名，常务委员会任免；其中主任应当专职配备，从不设区的市、市辖区的人大代表中提名。
-/

/- 街道人大工委人员要求。工委至少配备一名专职工作人员。组成人员由常委会主任会议提名、常委会任免，主任专职并从本级人大代表中提名。 -/
def committeeStaffing (fullTimeStaff : Nat)
    (nominatedByChairMeeting appointedByStandingCommittee chairFullTime chairLocalDeputy : Bool) : Prop :=
  1 ≤ fullTimeStaff ∧ nominatedByChairMeeting = true ∧
    appointedByStandingCommittee = true ∧ chairFullTime = true ∧ chairLocalDeputy = true

theorem committeeRequiresFullTimeStaff {staff : Nat} {nomination appointment chair deputy : Bool}
    (h : committeeStaffing staff nomination appointment chair deputy) : 1 ≤ staff := h.1

example : committeeStaffing 1 true true true true := by
  unfold committeeStaffing
  decide

example : ¬ committeeStaffing 0 true true true true := by
  unfold committeeStaffing
  decide

end LocalLaw.«山西省».«本级».«山西省不设区的市和市辖区人民代表大会常务委员会街道工作委员会工作条例»

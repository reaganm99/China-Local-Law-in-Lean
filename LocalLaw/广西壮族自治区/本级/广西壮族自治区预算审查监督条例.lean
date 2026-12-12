import Std

/- 《广西壮族自治区预算审查监督条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-03-28，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e9d053b25b9a
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预算审查监督条例»

/- 原文
第三十三条　县级以上人民政府财政部门应当在本级人民代表大会常务委员会举行会议审查和批准预算调整方案的三十日前，将预算调整初步方案送交本级人民代表大会财政经济委员会进行初步审查。
县级以上人民代表大会财政经济委员会应当在本级人民代表大会常务委员会举行会议的十五日前，对预算调整初步方案提出初步审查意见，交由本级人民政府财政部门处理。本级人民政府财政部门应当在收到初步审查意见十日内向本级人民代表大会财政经济委员会书面报告处理情况。
-/

/- 预算调整初审时限与反馈。送交初步方案距会议至少三十日，提出初审意见距会议至少十五日，收到意见后十日内向财经委员会书面反馈。 -/
def adjustmentReview (submissionLead opinionLead responseElapsed : Nat) (writtenToCommittee : Bool) : Bool :=
  decide (30 ≤ submissionLead) && decide (15 ≤ opinionLead) &&
    decide (responseElapsed ≤ 10) && writtenToCommittee

theorem late_adjustment_response_fails (submission opinion elapsed : Nat) (written : Bool)
    (h : 10 < elapsed) : adjustmentReview submission opinion elapsed written = false := by
  simp [adjustmentReview, Nat.not_le_of_gt h]

example : adjustmentReview 30 15 10 true = true := by decide
example : adjustmentReview 30 14 10 true = false := by decide
example : adjustmentReview 35 16 10 false = false := by decide

/- 原文
第五十三条　县级以上人民政府制定事关本行政区域内经济社会发展全局、涉及群众切身利益的重大财税政策前，应当向本级人民代表大会常务委员会报告；政策制定后，应当在十五日内报送本级人民代表大会常务委员会备案。
-/

/- 重大财税政策制定前报告与制定后备案。符合条文所述范围的重大财税政策须在制定前向本级人大常委会报告，制定后十五日内报本级人大常委会备案。 -/
def majorTaxPolicyProcedure (reportedBeforeToStandingCommittee filedWithStandingCommittee : Bool)
    (filingElapsed : Nat) : Bool :=
  reportedBeforeToStandingCommittee && filedWithStandingCommittee && decide (filingElapsed ≤ 15)

theorem major_policy_filing_deadline (days : Nat) :
    majorTaxPolicyProcedure true true days = true ↔ days ≤ 15 := by
  simp [majorTaxPolicyProcedure]

example : majorTaxPolicyProcedure true true 15 = true := by decide
example : majorTaxPolicyProcedure true true 16 = false := by decide
example : majorTaxPolicyProcedure false true 5 = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区预算审查监督条例»

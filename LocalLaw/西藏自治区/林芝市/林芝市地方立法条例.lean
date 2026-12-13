import Std

/- 《林芝市地方立法条例》
林芝市人民代表大会 · 索引公布日 2024-12-06，施行日 2024-12-06
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市地方立法条例»

/- 原文
第十条　市人民代表大会常务委员会通过立法规划和年度立法计划等形式，加强对立法工作的统筹安排。
-/

/- 地方立法统筹形式。常委会通过立法规划、年度计划等形式统筹立法。 -/
def legislativeCoordinationCondition (planning : Bool) (annualPlan : Bool) (otherForm : Bool) : Bool :=
  planning || annualPlan || otherForm

theorem legislativeCoordination_iff (planning : Bool) (annualPlan : Bool) (otherForm : Bool) :
    legislativeCoordinationCondition planning annualPlan otherForm = true ↔ (planning = true ∨ annualPlan = true) ∨ otherForm = true := by
  simp [legislativeCoordinationCondition, Bool.or_eq_true]

example : legislativeCoordinationCondition false true false = true := by decide
example : legislativeCoordinationCondition false false false = false := by decide

/- 原文
第十九条　在市人民代表大会闭会期间，向市人民代表大会提出的法规案，可以先向市人民代表大会常务委员会提出，经市人民代表大会常务委员会依据本条例的有关程序审议后，决定提请市人民代表大会会议审议的，由市人民代表大会常务委员会或者提案人向大会全体会议作说明。
-/

/- 闭会期间法规案的说明程序。常委会依程序审议并决定提请大会会议审议后，由常委会或提案人向大会全体会议说明。 -/
def billExplanationCondition (recess : Bool) (reviewed : Bool) (referred : Bool) (committeeExplains : Bool) (sponsorExplains : Bool) : Bool :=
  recess && reviewed && referred && (committeeExplains || sponsorExplains)

theorem billExplanation_iff (recess : Bool) (reviewed : Bool) (referred : Bool) (committeeExplains : Bool) (sponsorExplains : Bool) :
    billExplanationCondition recess reviewed referred committeeExplains sponsorExplains = true ↔ ((recess = true ∧ reviewed = true) ∧ referred = true) ∧ (committeeExplains = true ∨ sponsorExplains = true) := by
  simp [billExplanationCondition, Bool.and_eq_true, Bool.or_eq_true]

example : billExplanationCondition true true true false true = true := by decide
example : billExplanationCondition true true false false true = false := by decide

/- 原文
第二十条　市人民代表大会常务委员会依照前款规定审议法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。
-/

/- 征求代表意见及反馈。常委会依前条程序审议时，须通过多种形式征求代表意见并反馈。 -/
def representativeFeedbackCondition (coveredReview : Bool) (multipleForms : Bool) (feedback : Bool) : Bool :=
  !coveredReview || (multipleForms && feedback)

theorem representativeFeedback_iff (coveredReview : Bool) (multipleForms : Bool) (feedback : Bool) :
    representativeFeedbackCondition coveredReview multipleForms feedback = true ↔ coveredReview = false ∨ (multipleForms = true ∧ feedback = true) := by
  simp [representativeFeedbackCondition, Bool.and_eq_true, Bool.or_eq_true]

example : representativeFeedbackCondition true true true = true := by decide
example : representativeFeedbackCondition true true false = false := by decide

/- 原文
第四十五条　列入市人民代表大会常务委员会审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧，搁置审议满两年的，或者因暂不交付表决经过两年没有再列入市人民代表大会常务委员会会议议程审议的，市人民代表大会常务委员会主任会议可以决定终止审议，并向市人民代表大会常务委员会报告，必要时，市人民代表大会常务委员会主任会议也可以决定延期审议。
-/

/- 主任会议终止审议权限。因重大分歧搁置满两年，或者因暂不表决满两年且未再列入议程，主任会议可决定终止审议并报告。 -/
def terminateDeliberationCondition (listed : Bool) (majorDisagreement : Bool) (voteDeferred : Bool) (neverRelisted : Bool) (shelvedYears : Nat) (deferredYears : Nat) : Bool :=
  listed && ((majorDisagreement && decide (2 ≤ shelvedYears)) || ((voteDeferred && neverRelisted) && decide (2 ≤ deferredYears)))

theorem terminateDeliberation_iff (listed : Bool) (majorDisagreement : Bool) (voteDeferred : Bool) (neverRelisted : Bool) (shelvedYears : Nat) (deferredYears : Nat) :
    terminateDeliberationCondition listed majorDisagreement voteDeferred neverRelisted shelvedYears deferredYears = true ↔ listed = true ∧ ((majorDisagreement = true ∧ 2 ≤ shelvedYears) ∨ ((voteDeferred = true ∧ neverRelisted = true) ∧ 2 ≤ deferredYears)) := by
  simp [terminateDeliberationCondition, Bool.and_eq_true, Bool.or_eq_true]

example : terminateDeliberationCondition true true false false 2 0 = true := by decide
example : terminateDeliberationCondition true true true false 1 2 = false := by decide

/- 原文
第四十六条　市人民代表大会及其常务委员会制定地方性法规，应当在拟审议通过三十日前，书面征求自治区人民代表大会有关专门委员会或常委会有关工作机构的意见。
-/

/- 书面征求自治区人大有关机构意见。市人大及其常委会应在拟审议通过三十日前书面征求自治区人大有关专门委员会或常委会有关工作机构意见。 -/
def consultationDeadlineCondition (written : Bool) (properBody : Bool) (daysBefore : Nat) : Bool :=
  written && properBody && decide (30 ≤ daysBefore)

theorem consultationDeadline_iff (written : Bool) (properBody : Bool) (daysBefore : Nat) :
    consultationDeadlineCondition written properBody daysBefore = true ↔ (written = true ∧ properBody = true) ∧ 30 ≤ daysBefore := by
  simp [consultationDeadlineCondition, Bool.and_eq_true]

example : consultationDeadlineCondition true true 30 = true := by decide
example : consultationDeadlineCondition true true 29 = false := by decide

/- 原文
第五十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由市人民代表大会主席团或者常务委员会主任会议决定是否列入会议议程。
-/

/- 未获通过法规案重新提出。全体会议表决未通过的法规案，提案人认为必须制定的，可依规定程序重新提出。 -/
def resubmitBillCondition (failedVote : Bool) (sponsorDeemsNecessary : Bool) (procedureFollowed : Bool) : Bool :=
  failedVote && sponsorDeemsNecessary && procedureFollowed

theorem resubmitBill_iff (failedVote : Bool) (sponsorDeemsNecessary : Bool) (procedureFollowed : Bool) :
    resubmitBillCondition failedVote sponsorDeemsNecessary procedureFollowed = true ↔ (failedVote = true ∧ sponsorDeemsNecessary = true) ∧ procedureFollowed = true := by
  simp [resubmitBillCondition, Bool.and_eq_true]

example : resubmitBillCondition true true true = true := by decide
example : resubmitBillCondition true false true = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市地方立法条例»

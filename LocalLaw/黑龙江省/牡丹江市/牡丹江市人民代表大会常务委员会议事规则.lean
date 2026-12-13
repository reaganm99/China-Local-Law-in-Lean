import Std

/- 《牡丹江市人民代表大会常务委员会议事规则》
牡丹江市人民代表大会常务委员会 · 索引公布日 2025-09-29，施行日 2025-09-29
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
-/

namespace LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市人民代表大会常务委员会议事规则»

/- 原文
第十九条　提请常务委员会会议审议的议案，应当在会议召开十五日前提交常务委员会。
临时召集的常务委员会会议不适用前款规定。
向常务委员会提出议案，应当同时提出议案文本和说明。
-/

/- 提请常委会会议审议的议案提交。普通会议审议的议案至少提前十五日提交，临时召集的会议免除该期限，两类会议均需同时提交文本和说明。 -/
def motionSubmissionOK (temporary hasText hasExplanation : Bool) (daysBefore : Nat) : Bool :=
  hasText && hasExplanation && (temporary || decide (15 ≤ daysBefore))

theorem temporaryMeetingWaivesDeadline (daysBefore : Nat) :
    motionSubmissionOK true true true daysBefore = true := by
  rfl

example : motionSubmissionOK false true true 15 = true := by decide
example : motionSubmissionOK false true true 14 = false := by decide
example : motionSubmissionOK true true false 0 = false := by decide

/- 原文
第二十四条　提请批准国民经济和社会发展规划纲要、计划、预算的调整方案和决算的议案，交财政经济委员会审查，也可以同时交其他有关专门委员会审查，由财政经济委员会向常务委员会会议提出审查结果的报告。有关专门委员会的审查意见印发常务委员会会议。
-/

/- 预算等调整方案和决算议案的审查程序。财政经济委员会审查并向常委会会议提出审查结果报告，其他有关专门委员会可以同时审查，其审查意见须印发会议。 -/
def reviewProcedureOK (financeReviewed financeReported otherReviewed opinionsCirculated : Bool) : Bool :=
  financeReviewed && financeReported && (!otherReviewed || opinionsCirculated)

theorem otherCommitteeReviewOptional (opinionsCirculated : Bool) :
    reviewProcedureOK true true false opinionsCirculated = true := by
  rfl

example : reviewProcedureOK true true true true = true := by decide
example : reviewProcedureOK true true true false = false := by decide
example : reviewProcedureOK true false false false = false := by decide

end LocalLaw.«黑龙江省».«牡丹江市».«牡丹江市人民代表大会常务委员会议事规则»

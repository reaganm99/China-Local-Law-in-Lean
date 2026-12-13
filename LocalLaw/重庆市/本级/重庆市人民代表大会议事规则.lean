import Std

/- 《重庆市人民代表大会议事规则》
重庆市人民代表大会 · 索引公布日 2022-01-21，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
-/

namespace LocalLaw.«重庆市».«本级».«重庆市人民代表大会议事规则»

/- 原文
第二十八条　市人民代表大会会议期间提出的议案，应当在主席团规定的议案截止时间之前提出，由各代表团送交大会秘书处，议案内容不属于市人民代表大会职权范围的，经主席团决定不作为议案处理，符合建议、批评和意见要求的，可以转为建议、批评和意见处理。
-/

/- 会议期间提出的议案。提出时间应早于主席团规定的截止时间，并由各代表团送交大会秘书处。 -/
def motionSubmission (submitted deadline : Nat) (sentByDelegation : Bool) : Prop :=
  submitted < deadline ∧ sentByDelegation = true

theorem timelyMotionFiledBeforeDeadline (submitted deadline : Nat) (sentByDelegation : Bool)
    (h : motionSubmission submitted deadline sentByDelegation) : submitted < deadline :=
  h.1

example : motionSubmission 4 5 true := by unfold motionSubmission; decide
example : ¬ motionSubmission 5 5 true := by unfold motionSubmission; decide

/- 原文
第四十五条　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人大常委会审查和批准。
-/

/- 已获批准的计划或预算在执行中部分调整。市人大已经批准且执行过程中必须部分调整时，由市政府将方案提请市人大常委会审查和批准。 -/
def adjustmentSubmissionRequired (approved needsPartialAdjustmentDuringExecution : Bool) : Bool :=
  approved && needsPartialAdjustmentDuringExecution

theorem approvedPlanAdjustmentRequiresSubmission (approved needsPartialAdjustmentDuringExecution : Bool)
    (ha : approved = true) (hn : needsPartialAdjustmentDuringExecution = true) :
    adjustmentSubmissionRequired approved needsPartialAdjustmentDuringExecution = true := by
  simp [adjustmentSubmissionRequired, ha, hn]

example : adjustmentSubmissionRequired true true = true := by decide
example : adjustmentSubmissionRequired true false = false := by decide

/- 原文
第六十一条　质询案以书面形式答复的，应当由受质询机关的负责人签署，由主席团决定印发提质询案的代表和有关部门。
-/

/- 质询案书面答复。书面答复由受质询机关负责人签署，并由主席团决定向提案代表和有关部门印发。 -/
def writtenReplyProcedure (signedByHead distributionDecidedByPresidium : Bool) : Bool :=
  signedByHead && distributionDecidedByPresidium

theorem writtenReplyNeedsDistributionDecision (signedByHead distributionDecidedByPresidium : Bool)
    (h : distributionDecidedByPresidium = false) :
    writtenReplyProcedure signedByHead distributionDecidedByPresidium = false := by
  simp [writtenReplyProcedure, h]

example : writtenReplyProcedure true true = true := by decide
example : writtenReplyProcedure true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市人民代表大会议事规则»

import Std

/- 《新疆维吾尔自治区发展规划条例》
新疆维吾尔自治区人民代表大会常务委员会 · 施行日 2012-03-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281476ed550e
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区发展规划条例»

/- 原文
第二十一条　发展规划草案在报送审核或者批准前，发展规划编制部门应当将发展规划草案送有关部门征求衔接协调的意见。有关部门收到发展规划草案后，在二十个工作日内书面反馈衔接意见。
-/

/- 草案送审前衔接意见及书面反馈期限。草案报送前须送有关部门征求衔接意见，相关部门收件后须在二十个工作日内书面反馈。 -/
def coordinationFeedback (sentBeforeSubmission writtenReply : Bool) (workdays : Nat) : Bool :=
  sentBeforeSubmission && writtenReply && decide (workdays ≤ 20)

theorem coordinationFeedbackWithinTwenty {sent written : Bool} {days : Nat}
    (h : coordinationFeedback sent written days = true) : days ≤ 20 := by
  cases sent <;> cases written <;> simp_all [coordinationFeedback]

example : coordinationFeedback true true 20 = true := by decide
example : coordinationFeedback true true 21 = false := by decide
example : coordinationFeedback true false 8 = false := by decide

/- 原文
第二十九条　发展规划草案在报送审核或者批准时，发展规划编制部门应当将发展规划草案编制说明和规划论证报告一并报送。
发展规划草案编制说明包括征求意见以及与其他相关规划衔接的情况，对未采纳的意见应当说明理由。
-/

/- 草案报送所附文件及未采纳意见说明。送审或报批时一并报送编制说明和论证报告。编制说明载明征求意见、规划衔接情况，并对未采纳意见说明理由。 -/
def submissionAttachments (compilationNote evaluationReport consultation coordination
    hasUnadoptedComments reasonsGiven : Bool) : Bool :=
  compilationNote && evaluationReport && consultation && coordination &&
    (!hasUnadoptedComments || reasonsGiven)

theorem submissionRequiresReasonsForUnadoptedComments
    {note report consultation coordination reasons : Bool}
    (h : submissionAttachments note report consultation coordination true reasons = true) :
    reasons = true := by
  cases reasons <;> simp_all [submissionAttachments]

example : submissionAttachments true true true true false false = true := by decide
example : submissionAttachments true true true true true false = false := by decide
example : submissionAttachments true false true true false false = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区发展规划条例»

import Std

/- 《宁夏回族自治区教育督导条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2004-07-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区教育督导条例»

/- 原文
第八条　教育督导人员应当具备下列条件：
（一）坚持党的基本路线，热爱社会主义教育事业；
（二）熟悉教育法律、法规和方针、政策，有较高的理论水平和实际工作能力；
（三）具有大学本科以上学历或者高级专业技术职务，有七年以上教育工作经历；
（四）坚持原则、作风正派、办事公道、身体健康。
-/

/- 教育督导人员任职条件。任职条件包括政治与职业要求、专业能力、学历或职务、工作经历及品行健康。 -/
def supervisorEligible (politicalAndProfessionalCommitment legalPolicyKnowledge
    theoryAndPractice bachelorOrAbove seniorTechnicalPosition
    integrityFairnessAndHealth : Bool) (educationYears : Nat) : Bool :=
  politicalAndProfessionalCommitment && legalPolicyKnowledge && theoryAndPractice &&
    (bachelorOrAbove || seniorTechnicalPosition) &&
    integrityFairnessAndHealth && decide (7 ≤ educationYears)

theorem eligibilityFailsBelowSevenYears (educationYears : Nat)
    (h : educationYears < 7) :
    supervisorEligible true true true true true true educationYears = false := by
  simp [supervisorEligible, Nat.not_le_of_gt h]

example : supervisorEligible true true true false true true 7 = true := by decide
example : supervisorEligible true true true false false true 10 = false := by decide

/- 原文
第二十条　被督导单位应当自收到督导结论之日起30日内，将整改措施和整改情况书面报告教育督导机构。
被督导单位对督导结论有异议的，可以自收到督导结论之日起15日内，向作出督导结论的教育督导机构或者上一级教育督导机构提出申诉。教育督导机构应当自收到申诉之日起30日内，作出答复，并通知被督导单位。
-/

/- 督导结论的整改报告和申诉。整改书面报告须在收到结论后三十日内提交督导机构。对结论有异议时，可在十五日内向作出结论的机构或其上一级机构申诉。收到申诉的机构须在三十日内答复并通知。 -/
def rectificationReportTimely (daysSinceReceipt : Nat)
    (writtenToSupervisionAgency includesMeasures includesStatus : Bool) : Bool :=
  decide (daysSinceReceipt ≤ 30) && writtenToSupervisionAgency &&
    includesMeasures && includesStatus

def supervisionAppealTimely (daysSinceReceipt : Nat)
    (disagrees toIssuingAgency toNextHigherAgency : Bool) : Bool :=
  disagrees && (toIssuingAgency || toNextHigherAgency) &&
    decide (daysSinceReceipt ≤ 15)

def supervisionAppealReplyTimely (daysSinceAppealReceipt : Nat)
    (replyMade supervisedUnitNotified : Bool) : Bool :=
  decide (daysSinceAppealReceipt ≤ 30) && replyMade && supervisedUnitNotified

theorem daySixteenReportButNoAppeal :
    rectificationReportTimely 16 true true true = true ∧
    supervisionAppealTimely 16 true true false = false := by decide

example : supervisionAppealTimely 15 true false true = true := by decide
example : rectificationReportTimely 30 true false true = false := by decide
example : supervisionAppealReplyTimely 30 true true = true := by decide
example : supervisionAppealReplyTimely 31 true true = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区教育督导条例»

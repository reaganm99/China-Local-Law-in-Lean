import Std

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
辽宁省人民代表大会常务委员会 · 索引公布日 2018-05-31，施行日 2018-05-31
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会讨论、决定重大事项的规定»

/- 原文
第七条　除省人民代表大会交付审议的外，下列国家机关、机构和人员可以依法向省人民代表大会常务委员会提出有关重大事项的议案、报告:
（一）省人民代表大会常务委员会主任会议；
（二）省人民政府，省监察委员会，省高级人民法院，省人民检察院；
（三）省人民代表大会专门委员会；
（四）省人民代表大会常务委员会组成人员五人以上联名。
-/

/- 省人大未交付审议的重大事项。各列举机关、机构可依法提出议案或报告，常委会组成人员联名须至少五人。 -/
def jointProposalEligible (outsideReferral lawful : Bool) (members : Nat) : Bool :=
  outsideReferral && lawful && decide (5 ≤ members)

theorem jointProposalThreshold (members : Nat) :
    jointProposalEligible true true members = decide (5 ≤ members) := rfl

example : jointProposalEligible true true 5 = true := by decide
example : jointProposalEligible true true 4 = false := by decide
example : jointProposalEligible false true 6 = false := by decide

/- 原文
第八条　常务委员会会议闭会期间，对于省人民政府提出重大事项报告需要及时处理的，可以由省人民代表大会有关专门委员会审查、提出意见，必要时由省人民代表大会常务委员会主任会议讨论、提出意见，及时反馈省人民政府，并向下次省人民代表大会常务委员会会议报告。
-/

/- 闭会期间省政府提出的重大事项报告。闭会、报告由省政府提出且需及时处理时，可由有关专门委员会审查并提出意见。 -/
def specialCommitteeReviewAvailable
    (inRecess provincialGovernmentReport urgent : Bool) : Bool :=
  inRecess && provincialGovernmentReport && urgent

theorem urgentReviewCondition (urgent : Bool) :
    specialCommitteeReviewAvailable true true urgent = urgent := rfl

example : specialCommitteeReviewAvailable true true true = true := by decide
example : specialCommitteeReviewAvailable false true true = false := by decide
example : specialCommitteeReviewAvailable true true false = false := by decide

/- 原文
第九条　拟提请省人民代表大会常务委员会讨论、决定的重大事项的建议议题一般应当于每年年初提出，经省人民代表大会常务委员会主任会议讨论通过，列入省人民代表大会常务委员会年度工作计划。特殊情况可以临时提请并经省人民代表大会常务委员会主任会议讨论通过。
省人民代表大会常务委员会主任会议讨论确定讨论、决定重大事项的议题前，可以责成省人民代表大会有关专门委员会或者常务委员会有关工作机构提前介入，对相关工作进行专题调研。
-/

/- 重大事项建议议题的常规和临时提请条件。常规路径一般于年初提出，经主任会议讨论通过后列入年度工作计划。特殊情况可临时提请，仍需主任会议讨论通过。 -/
def agendaSubmissionMeetsConditions
    (atStartOfYear temporarySubmission specialCase approved : Bool) : Bool :=
  approved && ((atStartOfYear && !temporarySubmission) ||
    (temporarySubmission && specialCase))

theorem agendaApprovalRequired (atStartOfYear temporarySubmission specialCase : Bool) :
    agendaSubmissionMeetsConditions atStartOfYear temporarySubmission specialCase false =
      false := rfl

example : agendaSubmissionMeetsConditions true false false true = true := by decide
example : agendaSubmissionMeetsConditions false true true true = true := by decide
example : agendaSubmissionMeetsConditions false true false true = false := by decide
example : agendaSubmissionMeetsConditions false true true false = false := by decide

/- 原文
第十三条　省人民代表大会常务委员会关于重大事项的决定、决议，有关国家机关应当认真执行，并在决定、决议规定的时间内或者决定、决议生效后六个月内向省人民代表大会常务委员会报告执行情况。\
省人民代表大会常务委员会可以运用执法检查、听取审议工作报告、专题询问以及代表视察、专题调研等形式，监督决定、决议的实施情况，也可以责成省人民代表大会有关专门委员会或者常务委员会有关工作机构对决定、决议的执行情况进行跟踪检查并报告检查结果。 
-/

/- 有关国家机关就常委会重大事项决定、决议的执行情况向常委会报告。有规定时间时核对报告是否在所规定时间内。未规定时核对是否在生效后六个月内，实际日期核算作为输入。 -/
def executionReportTimely
    (specifiedDeadline withinSpecifiedDeadline withinSixMonthsOfEffect : Bool) : Bool :=
  if specifiedDeadline then withinSpecifiedDeadline else withinSixMonthsOfEffect

theorem specifiedDeadlineControls (withinSpecifiedDeadline withinSixMonthsOfEffect : Bool) :
    executionReportTimely true withinSpecifiedDeadline withinSixMonthsOfEffect =
      withinSpecifiedDeadline := rfl

example : executionReportTimely true true false = true := by decide
example : executionReportTimely true false true = false := by decide
example : executionReportTimely false false true = true := by decide
example : executionReportTimely false false false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省人民代表大会常务委员会讨论、决定重大事项的规定»

import Std

/- 《呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-04-12，施行日 2024-04-12
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f51f2093514ee
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第八条　本市建立讨论、决定重大事项议题协调机制，沟通协商重大事项议题。
提请市人大常委会讨论、决定的重大事项议题，应当在每年年底向市人大常委会提出，由市人大常委会主任会议决定列入常委会年度工作计划。
未列入市人大常委会年度工作计划，确需提请市人大常委会讨论、决定的重大事项议题，有关国家机关可以向市人大常委会提出，由市人大常委会主任会议决定列入常委会会议议题。
-/

/- 年度工作计划外议题。未列入年度工作计划且确需提请的重大事项议题，可由有关国家机关提出；列入会议议题由主任会议决定。 -/
def offPlanSubmission (outsidePlan necessary relevantAgency : Bool) : Bool :=
  outsidePlan && necessary && relevantAgency

def offPlanAgenda (outsidePlan necessary relevantAgency directorsDecision : Bool) : Bool :=
  offPlanSubmission outsidePlan necessary relevantAgency && directorsDecision

theorem offPlanAgendaNeedsDirectorsDecision (outsidePlan necessary relevantAgency : Bool) :
    offPlanAgenda outsidePlan necessary relevantAgency false = false := by
  simp [offPlanAgenda]

example : offPlanAgenda true true true true = true := by decide
example : offPlanAgenda true false true true = false := by decide
example : offPlanAgenda true true true false = false := by decide

/- 原文
第九条　提请市人大常委会审议的重大事项议案或者报告，包括以下主要内容：
（一）该重大事项的基本情况和需要解决的问题；
（二）与该重大事项有关的法律、法规、规章和政策依据；
（三）决策方案及其可行性说明；
（四）与该重大事项有关的统计数据、调查论证报告等资料。
-/

/- 重大事项议案或报告的主要内容。提请审议的议案或报告须包括基本情况和待解决问题、相关依据、方案与可行性说明以及相关资料。 -/
def reportComplete
    (facts problems grounds proposal feasibility materials : Bool) : Bool :=
  facts && problems && grounds && proposal && feasibility && materials

theorem missingFeasibilityMakesReportIncomplete
    (facts problems grounds proposal materials : Bool) :
    reportComplete facts problems grounds proposal false materials = false := by
  simp [reportComplete]

example : reportComplete true true true true true true = true := by decide
example : reportComplete true true true true true false = false := by decide

/- 原文
第十三条　依照本规定应当提请市人大常委会讨论、决定的重大事项，有关国家机关自行作出决定的，由市人大常委会责令其纠正或者依法予以撤销。
依照本规定应当向市人大常委会报告的重大事项，有关国家机关未按照要求报告的应当作出说明，并由市人大常委会责令其限期报告。
-/

/- 违反提请或报告要求的处理。依法须提请却自行决定的，应责令纠正或依法撤销；依法须报告却未按要求报告的，应作说明并被责令限期报告。 -/
def correctionOrLawfulRevocation (submissionRequired agencyDecidedItself : Bool) : Bool :=
  submissionRequired && agencyDecidedItself

def explanationAndDeadlineOrder (reportRequired failedToReportAsRequired : Bool) : Bool :=
  reportRequired && failedToReportAsRequired

theorem noRequiredReportNoReportingRemedy (failedToReportAsRequired : Bool) :
    explanationAndDeadlineOrder false failedToReportAsRequired = false := by rfl

example : correctionOrLawfulRevocation true true = true := by decide
example : correctionOrLawfulRevocation true false = false := by decide
example : explanationAndDeadlineOrder true true = true := by decide
example : explanationAndDeadlineOrder false true = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会常务委员会讨论决定重大事项的规定»

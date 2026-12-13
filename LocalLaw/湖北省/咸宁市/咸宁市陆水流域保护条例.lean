import Std

/- 《咸宁市陆水流域保护条例》
咸宁市人民代表大会常务委员会 · 索引公布日 2021-04-22，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
-/

namespace LocalLaw.«湖北省».«咸宁市».«咸宁市陆水流域保护条例»

/- 原文
第二十二条　在陆水流域河道管理范围内禁止制（洗）砂；其他区域从事制（洗）砂活动的，应当依法办理审批手续、进行环境影响评价，不得对生态环境造成污染和破坏。
4.  水污染防治
-/

/- 陆水流域内制（洗）砂活动。河道管理范围内禁止制（洗）砂；其他区域须依法办理审批、进行环境影响评价且不污染、不破坏生态环境 -/
def MeetsSandProcessingRule
    (inManagementArea approved assessed pollutes damages : Bool) : Bool :=
  !inManagementArea && approved && assessed && !pollutes && !damages

theorem riverManagementAreaBarsSandProcessing :
    MeetsSandProcessingRule true true true false false = false := rfl

example : MeetsSandProcessingRule false true true false false = true := by decide
example : MeetsSandProcessingRule false true false false false = false := by decide

/- 原文
第四十九条　市、流域县（市）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告陆水流域生态环境保护和修复工作等情况，依法接受监督。
7.  法律责任
-/

/- 政府年度环境报告中的流域内容。市、流域县（市）政府向本级人大或其常委会作年度环境报告时，应报告陆水流域生态环境保护和修复工作等情况 -/
def RequiresBasinContent
    (coveredGovernment annualEnvironmentReport toSameLevelCongress
      toSameLevelStandingCommittee : Bool) : Bool :=
  coveredGovernment && annualEnvironmentReport &&
    (toSameLevelCongress || toSameLevelStandingCommittee)

theorem standingCommitteeReportRequiresBasinContent :
    RequiresBasinContent true true false true = true := rfl

example : RequiresBasinContent true true true false = true := by decide
example : RequiresBasinContent false true true false = false := by decide

end LocalLaw.«湖北省».«咸宁市».«咸宁市陆水流域保护条例»

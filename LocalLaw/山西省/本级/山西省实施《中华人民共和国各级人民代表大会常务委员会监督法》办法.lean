import Std

/- 《山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2010-05-27，施行日 2010-10-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128079dc04976
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»

/- 原文
第九条　专项工作报告由人民政府、人民法院或者人民检察院负责人向常务委员会报告。人民政府可以委托有关部门主要负责人报告，但涉及全局性、综合性的工作除外。
负有行政执法和社会管理职能的垂直管理部门的专项工作报告，由其主要负责人向常务委员会报告。
常务委员会会议审议专项工作报告时，可以邀请参加视察或者专题调查研究的代表列席会议，提出意见。
-/

/- 人民政府委托报告。政府可以委托有关部门主要负责人报告，涉及全局性、综合性的工作除外 -/
def permitsGovernmentDelegation
    (isRelevantDepartmentPrincipal involvesOverallWork involvesComprehensiveWork : Bool) : Bool :=
  isRelevantDepartmentPrincipal && !involvesOverallWork && !involvesComprehensiveWork

theorem overallWorkExcludedFromDelegation
    (isRelevantDepartmentPrincipal involvesComprehensiveWork : Bool) :
    permitsGovernmentDelegation isRelevantDepartmentPrincipal true involvesComprehensiveWork = false := by
  cases isRelevantDepartmentPrincipal <;> cases involvesComprehensiveWork <;> decide

example : permitsGovernmentDelegation true false false = true := by decide
example : permitsGovernmentDelegation true false true = false := by decide

/- 原文
第四十条　人民政府、人民法院和人民检察院应当自收到审议意见之日起三个月内，向常务委员会书面报告研究处理情况。
研究处理情况报告应当事先送人民代表大会有关专门委员会或者常务委员会有关工作机构征求意见。
-/

/- 审议意见书面处理报告。收到审议意见后三个月内向常委会书面报告，报告事先送相关专门委员会或工作机构征求意见 -/
def meetsProcessingReportRequirements
    (withinThreeMonths writtenToStandingCommittee
      consultedSpecialCommittee consultedWorkingBody : Bool) : Bool :=
  withinThreeMonths && writtenToStandingCommittee &&
    (consultedSpecialCommittee || consultedWorkingBody)

theorem priorConsultationCannotCureLateReport
    (writtenToStandingCommittee consultedSpecialCommittee consultedWorkingBody : Bool) :
    meetsProcessingReportRequirements false writtenToStandingCommittee
      consultedSpecialCommittee consultedWorkingBody = false := by
  rfl

example : meetsProcessingReportRequirements true true false true = true := by decide
example : meetsProcessingReportRequirements true true false false = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法»

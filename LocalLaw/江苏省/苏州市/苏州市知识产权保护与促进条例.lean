import Std

/- 《苏州市知识产权保护与促进条例》
苏州市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3131d0d747a
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市知识产权保护与促进条例»

/- 原文
第十二条　市场监管（知识产权）部门受理专利侵权纠纷行政裁决请求后，对于事实清楚、证据确凿、权利义务关系明确的纠纷应当在口头审理结束后即时作出行政裁决。
在实用新型、外观设计专利侵权纠纷行政裁决过程中，市场监管（知识产权）部门可以主动对涉案专利的稳定性进行评估，对专利权稳定、基本事实清楚的案件应当适用简易程序，进行快速审理。
-/

/- 专利侵权行政裁决快速审理。实用新型或外观设计专利侵权行政裁决案件中，专利权稳定且基本事实清楚时应适用简易程序。 -/
def summaryProcedureRequired (eligiblePatentDispute stablePatent clearBasicFacts : Bool) : Bool :=
  eligiblePatentDispute && stablePatent && clearBasicFacts

theorem summaryProcedureRequiresStabilityAndClarity
    (eligiblePatentDispute stablePatent clearBasicFacts : Bool) :
    summaryProcedureRequired eligiblePatentDispute stablePatent clearBasicFacts = true ↔
      eligiblePatentDispute = true ∧ stablePatent = true ∧ clearBasicFacts = true := by
  simp [summaryProcedureRequired, Bool.and_eq_true, and_assoc]

example : summaryProcedureRequired true true true = true := by decide
example : summaryProcedureRequired true false true = false := by decide

/- 原文
第二十条　负有知识产权管理职责的部门、人民法院、人民检察院和公安机关等单位可以通过购买服务等方式，从国家知识产权局专利局专利审查协作江苏中心、高等学校、科研院所、企业、社会组织等相关单位中选聘技术调查员，为知识产权执法、司法、仲裁、调解等工作提供技术支持。
-/

/- 知识产权技术调查员选聘。相关单位可从相关来源单位选聘技术调查员，为知识产权执法、司法、仲裁、调解等工作提供技术支持。 -/
def technicalInvestigatorAppointmentAuthorized
    (eligibleAuthority relevantSource technicalSupportPurpose : Bool) : Bool :=
  eligibleAuthority && relevantSource && technicalSupportPurpose

theorem technicalInvestigatorAppointmentNeedsEligibleScope
    (eligibleAuthority relevantSource technicalSupportPurpose : Bool) :
    technicalInvestigatorAppointmentAuthorized eligibleAuthority relevantSource technicalSupportPurpose = true ↔
      eligibleAuthority = true ∧ relevantSource = true ∧ technicalSupportPurpose = true := by
  simp [technicalInvestigatorAppointmentAuthorized, Bool.and_eq_true, and_assoc]

example : technicalInvestigatorAppointmentAuthorized true true true = true := by decide
example : technicalInvestigatorAppointmentAuthorized true true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市知识产权保护与促进条例»

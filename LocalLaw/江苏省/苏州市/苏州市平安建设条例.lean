import Std

/- 《苏州市平安建设条例》
苏州市人民代表大会常务委员会 · 索引公布日 2025-04-09，施行日 2025-04-09
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市平安建设条例»

/- 原文
第四十二条　健全完善有事好商量等多方议事协商机制，开展基层援法议事等活动，广泛听取意见建议并及时反馈采纳情况。
-/

/- 基层议事的意见办理。多方议事协商工作包括广泛听取意见建议及及时反馈其采纳情况 -/
def handlesConsultationOpinions (heardBroadly reportedAdoptionPromptly : Bool) : Bool :=
  heardBroadly && reportedAdoptionPromptly

theorem consultationRequiresTimelyFeedback (heardBroadly reportedAdoptionPromptly : Bool)
    (complies : handlesConsultationOpinions heardBroadly reportedAdoptionPromptly = true) :
    reportedAdoptionPromptly = true := by
  exact (Bool.and_eq_true_iff.mp complies).2

example : handlesConsultationOpinions true true = true := by decide
example : handlesConsultationOpinions true false = false := by decide

/- 原文
第四十六条　深化公共法律服务体系建设，整合律师、公证、司法鉴定、仲裁、人民调解、法律援助等法律服务资源，通过公共法律服务中心提供综合性、一站式公共法律服务，为平安建设提供法律服务保障。
-/

/- 公共法律服务体系建设。整合法律服务资源，并通过公共法律服务中心提供综合性、一站式公共法律服务 -/
def deliversIntegratedPublicLegalService
    (resourcesIntegrated centerProvidesComprehensiveOneStopService : Bool) : Bool :=
  resourcesIntegrated && centerProvidesComprehensiveOneStopService

theorem integratedResourcesStillRequireCenterService (centerService : Bool) :
    deliversIntegratedPublicLegalService true centerService = centerService := by
  rfl

example : deliversIntegratedPublicLegalService true true = true := by decide
example : deliversIntegratedPublicLegalService true false = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市平安建设条例»

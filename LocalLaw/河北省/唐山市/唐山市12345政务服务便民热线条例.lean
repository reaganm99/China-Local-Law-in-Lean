import Std

/- 《唐山市12345政务服务便民热线条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市12345政务服务便民热线条例»

/- 原文
第十六条　诉求事项属于咨询且根据热线知识库信息可以即时答复的，热线工作人员应当直接答复诉求人或者联动驻场人员、政策专员等方式予以专业解答。
-/

/- 热线即时答复方式。咨询事项能依据知识库即时答复时，工作人员须直接答复或联动相关人员专业解答 -/
def immediateAnswerDutyMet (isInquiry knowledgeBaseEnablesImmediateAnswer
    answeredDirectly coordinatedProfessionalAnswer : Bool) : Bool :=
  !(isInquiry && knowledgeBaseEnablesImmediateAnswer) ||
    answeredDirectly || coordinatedProfessionalAnswer

theorem eligibleInquiryWithoutAnswerFails :
    immediateAnswerDutyMet true true false false = false := by decide

example : immediateAnswerDutyMet true true true false = true := by decide

example : immediateAnswerDutyMet true true false true = true := by decide

example : immediateAnswerDutyMet false true false false = true := by decide

/- 原文
第二十二条　建立完善12345热线平台与网格化服务管理平台对接直通模式，对权责明确、管辖清晰的诉求事项，可以直接派发诉求工单专属网格员，提高诉求工单流转时效。
-/

/- 直通模式向专属网格员派发工单。权责明确并且管辖清晰时，可以直接派发 -/
def directGridDispatchAllowed (dutiesClear jurisdictionClear : Bool) : Bool :=
  dutiesClear && jurisdictionClear

theorem unclearJurisdictionPrecludesDirectDispatch (dutiesClear : Bool) :
    directGridDispatchAllowed dutiesClear false = false := by
  simp [directGridDispatchAllowed]

example : directGridDispatchAllowed true true = true := by decide

example : directGridDispatchAllowed false true = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市12345政务服务便民热线条例»


/- 《唐山市12345政务服务便民热线条例》
唐山市人民代表大会常务委员会 · 索引公布日 2025-09-30，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
-/

namespace LocalLaw.«河北省».«唐山市».«唐山市12345政务服务便民热线条例».Extra35

/- 原文
第三十五条　开发12345热线平台的政策推送和信息订阅服务功能，向企业和群众精准推送相关政策文件、政策解读等实用信息，提供增值化服务。
-/

/- 热线政策推送功能。开发政策推送和订阅，向企业群众推送政策文件及解读等实用信息。 -/
def governmentHotlineValueAddedServices (policyPush informationSubscription reachesBusinesses reachesResidents targetedPracticalInformation policyDocumentsAndExplanations : Bool) : Bool :=
  policyPush && informationSubscription && reachesBusinesses && reachesResidents && targetedPracticalInformation && policyDocumentsAndExplanations

theorem governmentHotlineValueAddedServicesIff (policyPush informationSubscription reachesBusinesses reachesResidents targetedPracticalInformation policyDocumentsAndExplanations : Bool) :
    governmentHotlineValueAddedServices policyPush informationSubscription reachesBusinesses reachesResidents targetedPracticalInformation policyDocumentsAndExplanations = true ↔ policyPush = true ∧ informationSubscription = true ∧ reachesBusinesses = true ∧ reachesResidents = true ∧ targetedPracticalInformation = true ∧ policyDocumentsAndExplanations = true := by
  simp [governmentHotlineValueAddedServices, Bool.and_eq_true, and_assoc]

example : governmentHotlineValueAddedServices true true true true true true = true := by decide
example : governmentHotlineValueAddedServices false true true true true true = false := by decide
example : governmentHotlineValueAddedServices true false true true true true = false := by decide
example : governmentHotlineValueAddedServices true true false true true true = false := by decide
example : governmentHotlineValueAddedServices true true true false true true = false := by decide
example : governmentHotlineValueAddedServices true true true true false true = false := by decide
example : governmentHotlineValueAddedServices true true true true true false = false := by decide

end LocalLaw.«河北省».«唐山市».«唐山市12345政务服务便民热线条例».Extra35

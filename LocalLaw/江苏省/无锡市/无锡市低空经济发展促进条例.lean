import Std

/- 《无锡市低空经济发展促进条例》
无锡市人民代表大会常务委员会 · 索引公布日 2025-08-05，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市低空经济发展促进条例»

/- 原文
第二十条　低空航空器实名登记和操控员身份识别按照国家有关规定执行。市低空飞行服务平台可以依托国家无人驾驶航空器一体化综合监管服务平台获取有关信息的，不得要求重复登记。
-/

/- 市级平台避免重复登记。市低空飞行服务平台可依托国家无人驾驶航空器一体化综合监管服务平台获取有关信息时，不得要求重复登记。 -/
def violatesDuplicateRegistrationBan (canRetrieveNationalInformation requestsDuplicateRegistration : Bool) : Bool :=
  canRetrieveNationalInformation && requestsDuplicateRegistration

theorem retrievableNationalInformationBarsDuplicateRegistration (canRetrieveNationalInformation : Bool) :
    violatesDuplicateRegistrationBan canRetrieveNationalInformation true = canRetrieveNationalInformation := by
  simp [violatesDuplicateRegistrationBan]

example : violatesDuplicateRegistrationBan true true = true := by decide
example : violatesDuplicateRegistrationBan true false = false := by decide

/- 原文
第二十一条　单位或者个人开展低空飞行活动，依法需要提出飞行计划申报的，应当依照法律、法规的规定向有权部门提出。飞行计划申报的材料和时限，按照国家有关规定执行。
通过市低空飞行服务平台提出飞行计划申报的，平台应当及时反馈有权部门的审批结果。
-/

/- 第二款市级平台审批结果反馈。通过市低空飞行服务平台提出申报时，平台应当及时反馈有权部门的审批结果。 -/
def violatesDecisionFeedbackDuty (submittedViaCityPlatform competentAuthorityDecisionIssued timelyFeedback : Bool) : Bool :=
  submittedViaCityPlatform && competentAuthorityDecisionIssued && !timelyFeedback

theorem cityPlatformTimelyFeedbackSatisfiesDuty (submittedViaCityPlatform competentAuthorityDecisionIssued : Bool) :
    violatesDecisionFeedbackDuty submittedViaCityPlatform competentAuthorityDecisionIssued true = false := by
  simp [violatesDecisionFeedbackDuty]

example : violatesDecisionFeedbackDuty true true false = true := by decide
example : violatesDecisionFeedbackDuty false true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市低空经济发展促进条例»

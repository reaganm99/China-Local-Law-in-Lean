import Std

/- 《河北省网络虚假信息治理若干规定》
河北省人民代表大会常务委员会 · 索引公布日 2025-07-29，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181987f0dd70198838fb9c124d1
-/

namespace LocalLaw.«河北省».«本级».«河北省网络虚假信息治理若干规定»

/- 原文
第十一条　网络用户注册和使用账号，应当按照法律法规规定和用户协议约定，在网络信息内容生产或者使用中履行相应义务，维护网络秩序。
-/

/- 账号注册和使用中的义务。在信息内容生产或者使用中，同时履行法律法规及用户协议规定的相应义务。 -/
def accountDutiesMet (accountActivity contentActivity legalDuties agreementDuties : Bool) : Bool :=
  !(accountActivity && contentActivity) || (legalDuties && agreementDuties)

theorem accountDutiesRequireBothSources (legalDuties agreementDuties : Bool) :
    accountDutiesMet true true legalDuties agreementDuties =
      (legalDuties && agreementDuties) := rfl

example : accountDutiesMet true true true true = true := by decide
example : accountDutiesMet true true true false = false := by decide

/- 原文
第十五条　网络信息服务提供者应当自觉接受社会监督，在服务显著位置设置便捷的网络虚假信息投诉、举报入口，公布处理流程，及时受理、处理公众投诉、举报并反馈处理结果。
网络信息服务提供者应当优先处理涉及未成年人网络虚假信息的投诉、举报。
网络信息服务提供者应当为投诉、举报人保密，不得泄露投诉、举报人的相关信息。
-/

/- 投诉举报处理与个人信息保密。将便捷显著的入口、公开流程、及时受理处理、反馈、未成年人事项优先和投诉举报人保密建模。 -/
def complaintHandlingMet
    (accessibleEntry publishedProcess timelyHandling feedback confidential involvesMinor priority : Bool) : Bool :=
  (accessibleEntry && publishedProcess && timelyHandling && feedback && confidential) &&
    (!involvesMinor || priority)

theorem minorComplaintRequiresPriority
    (accessibleEntry publishedProcess timelyHandling feedback confidential priority : Bool)
    (h : complaintHandlingMet accessibleEntry publishedProcess timelyHandling feedback confidential true priority = true) :
    priority = true := by
  simpa [complaintHandlingMet] using (Bool.and_eq_true_iff.mp h).2

example : complaintHandlingMet true true true true true true true = true := by decide
example : complaintHandlingMet true true true true true true false = false := by decide
example : complaintHandlingMet true true true true false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省网络虚假信息治理若干规定»

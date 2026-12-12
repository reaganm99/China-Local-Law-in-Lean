import Std

/- 《宿迁市社会信用条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2021-12-13，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市社会信用条例»

/- 原文
第二十三条　依法公开的公共信用信息，由公共信用信息工作机构通过公共信用信息共享平台、政府门户网站等向社会公开。
公共信用信息提供单位可以通过自身的信息系统向社会公示应当依法公开的本行业、本领域公共信用信息。
依法公开自然人的个人信息，应当进行脱敏处理，并采取安全保护措施。法律、行政法规和司法解释另有规定的除外。
-/

/- 公开自然人个人信息的保护措施。本条通常要求脱敏和安全保护，法律、行政法规或司法解释另有规定时转由其规定处理。 -/
def meetsDefaultPublicDisclosureSafeguards (lawfullyPublic naturalPersonInfo
    contraryProvision desensitized hasSafetyMeasures : Bool) : Bool :=
  !(lawfullyPublic && naturalPersonInfo && !contraryProvision) || (desensitized && hasSafetyMeasures)

theorem ordinaryDisclosureRequiresBothSafeguards (desensitized hasSafetyMeasures : Bool)
    (meets : meetsDefaultPublicDisclosureSafeguards true true false desensitized hasSafetyMeasures = true) :
    desensitized = true ∧ hasSafetyMeasures = true := by
  simpa [meetsDefaultPublicDisclosureSafeguards] using meets

example : meetsDefaultPublicDisclosureSafeguards true true false true true = true := by decide
example : meetsDefaultPublicDisclosureSafeguards true true false true false = false := by decide

/- 原文
第五十三条　经社会信用主体和公共信用信息提供单位授权，公共信用信息工作机构可以向符合规定条件的社会信用服务机构提供公共信用信息。
-/

/- 向信用服务机构提供公共信用信息。工作机构提供信息须有信用主体与信息提供单位的授权，接收机构须符合规定条件。 -/
def mayProvidePublicCreditInformation (subjectAuthorization providerAuthorization
    recipientEligible : Bool) : Bool :=
  subjectAuthorization && providerAuthorization && recipientEligible

theorem provisionRequiresBothAuthorizationsAndEligibility
    (subject provider recipient : Bool)
    (allowed : mayProvidePublicCreditInformation subject provider recipient = true) :
    subject = true ∧ provider = true ∧ recipient = true := by
  simp [mayProvidePublicCreditInformation] at allowed
  exact ⟨allowed.1.1, allowed.1.2, allowed.2⟩

example : mayProvidePublicCreditInformation true true true = true := by decide
example : mayProvidePublicCreditInformation true false true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市社会信用条例»

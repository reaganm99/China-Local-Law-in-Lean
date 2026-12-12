import Std

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农业机械安全监督管理条例»

/- 原文
第十七条　农业机械安全监督管理执法人员应当依法经培训考核，取得行政执法证件。
-/

/- 行政执法人员资格。农业机械安全监督管理执法人员须依法经过培训考核并取得行政执法证件。 -/
def enforcementQualification (lawfulTrainingAndAssessment certificate : Bool) : Bool :=
  lawfulTrainingAndAssessment && certificate

theorem certificateAloneInsufficient :
    enforcementQualification false true = false := rfl

example : enforcementQualification true true = true := rfl
example : enforcementQualification true false = false := rfl

/- 原文
第二十七条　因农机事故造成损害的，由责任人按所负责任依法承担损害赔偿。当事人对农业机械事故损害赔偿有争议，共同请求调解的，农业机械安全监督管理机构应在查明原因、认定责任、确定造成的损失情况后，对损害赔偿进行调解。
经调解未达成协议或协议生效后一方不履行的，当事人可以向人民法院提起诉讼。
-/

/- 农机事故损害赔偿调解及诉讼。存在损害赔偿争议且当事人共同请求时，机构应在查明原因、认定责任并确定损失情况后调解。调解未达成协议或生效协议一方不履行时，当事人可以起诉。 -/
def compensationMediationRequired
    (dispute jointRequest causeEstablished liabilityDetermined lossDetermined : Bool) : Bool :=
  dispute && jointRequest && causeEstablished && liabilityDetermined && lossDetermined

def maySueAfterMediation (noAgreement effectiveAgreement onePartyDefaults : Bool) : Bool :=
  noAgreement || (effectiveAgreement && onePartyDefaults)

theorem mediationRequiresDeterminedLiability (lossDetermined : Bool) :
    compensationMediationRequired true true true false lossDetermined = false := by
  cases lossDetermined <;> rfl

example : compensationMediationRequired true true true true true = true := rfl
example : compensationMediationRequired true false true true true = false := rfl
example : maySueAfterMediation false true true = true := rfl
example : maySueAfterMediation false false true = false := rfl

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区农业机械安全监督管理条例»

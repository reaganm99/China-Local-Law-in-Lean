import Std

/- 《广西壮族自治区知识产权保护和促进条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01910bda2d971c46
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区知识产权保护和促进条例»

/- 原文
第二十四条　负有知识产权管理职责的部门应当采取措施，防止不以真实发明创造活动为基础的非正常专利申请、不以使用为目的的恶意商标注册申请、违反诚实信用原则的作品登记申请等行为。
知识产权服务机构知道或者应当知道委托人存在前款规定行为的，不得接受委托。
知识产权权利人和利害关系人维护自身合法权益，应当遵循诚实信用原则，不得滥用权利。
-/

/- 第二款服务机构受托限制。实际知道或应当知道委托人存在第一款所列行为的，服务机构不得接受委托。 -/
def acceptanceProhibited (listedConduct actualKnowledge constructiveKnowledge : Bool) : Bool :=
  listedConduct && (actualKnowledge || constructiveKnowledge)

theorem acceptanceProhibitedWithActualKnowledge (constructiveKnowledge : Bool) :
    acceptanceProhibited true true constructiveKnowledge = true := rfl

example : acceptanceProhibited true false true = true := by decide
example : acceptanceProhibited true false false = false := by decide

/- 原文
第三十四条　政府投资项目、政府采购和招标投标、政府资金扶持活动等涉及知识产权的，有关部门应当要求参与人提交未侵犯他人知识产权的书面承诺，并约定违背承诺的责任。
-/

/- 列举的政府活动及其书面承诺义务。列举的政府活动涉及知识产权时，有关部门应当要求参与人提交未侵权书面承诺并约定违诺责任。 -/
def writtenUndertakingAndLiabilityRequired
    (listedGovernmentActivity involvesIp : Bool) : Bool :=
  listedGovernmentActivity && involvesIp

theorem listedActivitiesTriggerUndertakingIffIpInvolved (involvesIp : Bool) :
    writtenUndertakingAndLiabilityRequired true involvesIp = involvesIp := by
  cases involvesIp <;> rfl

example : writtenUndertakingAndLiabilityRequired true true = true := by decide
example : writtenUndertakingAndLiabilityRequired true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区知识产权保护和促进条例»

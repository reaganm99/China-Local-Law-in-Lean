import Std

/- 《宁波市企业技术秘密保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市企业技术秘密保护条例»

/- 原文
第五条　企业可以与负有保密义务的员工签订竞业限制协议，并就竞业限制的范围、地域、期限、补偿费等进行约定，但不得违反法律、法规的规定。
-/

/- 竞业限制约定的适用条件。企业可与负有保密义务的员工约定竞业限制，约定内容须符合法律和法规 -/
def noncompeteWithinArticle (hasConfidentialityDuty termsComplyWithLaws : Bool) : Bool :=
  hasConfidentialityDuty && termsComplyWithLaws

theorem noncompete_fails_if_terms_unlawful :
    noncompeteWithinArticle true false = false := rfl

example : noncompeteWithinArticle true true = true := rfl
example : noncompeteWithinArticle false true = false := rfl

/- 原文
第六条　企业在引进人才、接受技术转让、接受技术许可或者技术入股等涉及技术秘密的活动中，可以先行开展技术秘密分析评价，防范侵权风险。
企业在交易、投资、合作等市场活动中，可以与合同相对方在合同中订立保密条款或者另行签订保密协议，要求合同相对方作出不侵犯他人技术秘密的承诺，并约定相应的违约责任。
-/

/- 先行分析评价的适用活动。引进人才、接受技术转让、接受技术许可和技术入股属于条文列举活动，涉及技术秘密时可以先行开展分析评价 -/
inductive ListedTechnicalActivity where
  | recruitment | transfer | license | equityContribution

def priorAssessmentWithinArticle (_activity : ListedTechnicalActivity)
    (involvesTechnicalSecret : Bool) : Bool :=
  involvesTechnicalSecret

theorem listed_activity_requires_technical_secret
    (activity : ListedTechnicalActivity) :
    priorAssessmentWithinArticle activity false = false := rfl

example : priorAssessmentWithinArticle .license true = true := rfl
example : priorAssessmentWithinArticle .equityContribution false = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市企业技术秘密保护条例»

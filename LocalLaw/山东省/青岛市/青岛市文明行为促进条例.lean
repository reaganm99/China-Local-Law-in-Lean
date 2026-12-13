import Std

/- 《青岛市文明行为促进条例》
青岛市人民代表大会常务委员会 · 索引公布日 2016-11-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市文明行为促进条例»

/- 原文
第十一条　文明上网，不通过发帖、评论等方式攻击、谩骂他人，不利用网络发布、传播虚假信息、低俗淫秽信息和损害他人合法权利的信息，自觉维护网络安全和网络秩序。
-/

/- 全文。禁止网络攻击谩骂及传播虚假淫秽或损害权益的信息。 -/
def civilInternetConduct11 (onlineConduct attacksOthers spreadsFalseInfo spreadsObscenity harmsLegalRights : Bool) : Bool := onlineConduct && (attacksOthers || spreadsFalseInfo || spreadsObscenity || harmsLegalRights)
theorem civilInternetConduct11Positive : civilInternetConduct11 true false false false true = true := rfl
example : civilInternetConduct11 true false false false true = true := rfl
example : civilInternetConduct11 true false false false false = false := rfl

/- 原文
第十五条　关怀、尊重军人及其家属，自觉遵守、执行军人及其家属优待规定。增强国防意识，保护军事设施。
-/

/- 军人家庭优待。尊重军人及其家属并执行法定优待规定。 -/
def militaryFamilyBenefits15 (serviceMember familyMember preferentialRules followsRules : Bool) : Bool := (serviceMember || familyMember) && preferentialRules && followsRules
theorem militaryFamilyBenefits15Positive : militaryFamilyBenefits15 false true true true = true := rfl
example : militaryFamilyBenefits15 false true true true = true := rfl
example : militaryFamilyBenefits15 false true true false = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市文明行为促进条例»

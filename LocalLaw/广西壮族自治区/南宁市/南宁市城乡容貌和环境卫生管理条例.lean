import Std

/- 《南宁市城乡容貌和环境卫生管理条例》
南宁市人民代表大会常务委员会 · 索引公布日 2016-12-30
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128430686027f
-/

namespace LocalLaw.«广西壮族自治区».«南宁市».«南宁市城乡容貌和环境卫生管理条例»

/- 原文
第三条　城乡容貌和环境卫生工作实行统一领导、分级负
责、属地管理、公众参与的原则。
-/

/- 城乡容貌和环境卫生工作的管理原则。同时考察统一领导、分级负责、属地管理和公众参与四项原则。 -/
def managementPrinciples (unifiedLeadership tieredResponsibility territorialManagement
    publicParticipation : Bool) : Bool :=
  unifiedLeadership && tieredResponsibility && territorialManagement && publicParticipation

theorem managementPrinciplesRequirePublicParticipation (participation : Bool) :
    managementPrinciples true true true participation = participation := by
  cases participation <;> rfl

example : managementPrinciples true true true true = true := rfl
example : managementPrinciples true true false true = false := rfl

end LocalLaw.«广西壮族自治区».«南宁市».«南宁市城乡容貌和环境卫生管理条例»

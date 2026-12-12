import Std

/- 《无锡市促进行业协会发展条例》
无锡市人民代表大会常务委员会 · 索引公布日 2014-05-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市促进行业协会发展条例»

/- 原文
第七条　行业协会实行自愿入会原则。
行业协会应当设定统一的入会标准，保证不同区域、部门、经济类型、经营规模的经济组织享有平等的入会权利。
同一行业内依法成立，承认本行业协会章程并愿意交纳会费的经济组织，经申请批准均可成为行业协会会员；个体工商户、农村承包经营户、合伙人以及与这一行业有关的高等院校、科研院所等单位也可以依照章程的规定申请加入该行业协会。
-/

/- 第二款。行业协会须设定统一入会标准，并保证经济组织不因区域、部门、经济类型或经营规模而在入会权利上受到差别对待。 -/
def admissionDutyMet
    (uniformStandard regionalEquality departmentEquality economicTypeEquality sizeEquality : Bool) : Bool :=
  uniformStandard && regionalEquality && departmentEquality && economicTypeEquality && sizeEquality

theorem sizeBasedInequalityFailsAdmissionDuty
    (uniformStandard regionalEquality departmentEquality economicTypeEquality : Bool) :
    admissionDutyMet uniformStandard regionalEquality departmentEquality economicTypeEquality false = false := by
  simp [admissionDutyMet]

example : admissionDutyMet true true true true true = true := by decide
example : admissionDutyMet false true true true true = false := by decide

/- 原文
第二十条　行业协会会员不得利用其经营规模、市场份额等优势，限制其他会员在行业协会中发挥作用。
-/

/- 全文。行业协会会员不得利用经营规模、市场份额等优势限制其他会员在协会中发挥作用。 -/
def associationMemberConductProhibited
    (isMember usedScaleAdvantage usedMarketShareAdvantage usedOtherAdvantage
     therebyRestrictedOtherMemberParticipation : Bool) : Bool :=
  isMember && (usedScaleAdvantage || usedMarketShareAdvantage || usedOtherAdvantage) &&
    therebyRestrictedOtherMemberParticipation

theorem marketShareUsedToRestrictParticipationIsProhibited
    (usedScaleAdvantage usedOtherAdvantage : Bool) :
    associationMemberConductProhibited true usedScaleAdvantage true usedOtherAdvantage true = true := by
  simp [associationMemberConductProhibited]

example : associationMemberConductProhibited true false false true true = true := by decide
example : associationMemberConductProhibited true true true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市促进行业协会发展条例»

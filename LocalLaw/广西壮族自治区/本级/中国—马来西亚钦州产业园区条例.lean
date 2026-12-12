import Std

/- 《中国—马来西亚钦州产业园区条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2017-07-28，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d53777090
-/

namespace LocalLaw.«广西壮族自治区».«本级».«中国—马来西亚钦州产业园区条例»

/- 原文
第四十二条　产业园区承担国务院、自治区人民政府批准的先行先试任务。自治区及相关部门承担的创新试点工作，有利于产业园区发展的，优先在产业园区先行先试。
国务院、自治区人民政府未规定，但有利于促进产业结构优化升级，加快经济发展方式转变的创新业务与政策，可以在产业园区试行。
产业园区内企业可以自行确定创新业务的服务范围，但国家另有规定的除外。
激发市场主体活力，鼓励公民、法人和其他组织在产业园区积极开展创新业务。
公共服务与社会治理
-/

/- 第二款的创新业务与政策试行。国务院及自治区人民政府均未规定，且创新业务与政策有利于促进产业结构优化升级和加快经济发展方式转变时，可以在园区试行。 -/
def parkPilotConditions (stateRule regionalRule upgradesIndustry speedsTransition : Bool) : Bool :=
  !stateRule && !regionalRule && upgradesIndustry && speedsTransition

theorem parkPilotBlockedByRegionalRules (stateRule upgradesIndustry speedsTransition : Bool) :
    parkPilotConditions stateRule true upgradesIndustry speedsTransition = false := by
  cases stateRule <;> rfl

example : parkPilotConditions false false true true = true := by decide
example : parkPilotConditions false false true false = false := by decide

/- 原文
第五十五条　在产业园区开放开发中改革创新、先行先试未达到预期效果甚至失败，但符合以下条件的，可以减轻或者免除有关人员的责任：
（一）决策和实施程序符合规定的；
（二）个人和所在单位未牟取非法利益的；
（三）未与其他单位或者个人恶意串通，损害公共利益的。
法律、行政法规另有规定的，从其规定。
-/

/- 改革创新及先行先试责任减免。未达预期效果时，可以在程序合规、个人及单位均未牟取非法利益、未恶意串通损害公共利益且无优先适用的法律或行政法规另行规定时考虑减免。 -/
def parkReliefConditions
    (outcomeFellShort procedureCompliant personalIllegalGain unitIllegalGain
      maliciousCollusionHarmingPublicInterest overridingRule : Bool) : Bool :=
  outcomeFellShort && procedureCompliant && !personalIllegalGain && !unitIllegalGain &&
    !maliciousCollusionHarmingPublicInterest && !overridingRule

theorem parkReliefBlockedByUnitGain
    (outcomeFellShort procedureCompliant personalIllegalGain collusion overridingRule : Bool) :
    parkReliefConditions outcomeFellShort procedureCompliant personalIllegalGain true
      collusion overridingRule = false := by
  cases outcomeFellShort <;> cases procedureCompliant <;> cases personalIllegalGain <;> rfl

example : parkReliefConditions true true false false false false = true := by decide
example : parkReliefConditions true true false false false true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«中国—马来西亚钦州产业园区条例»

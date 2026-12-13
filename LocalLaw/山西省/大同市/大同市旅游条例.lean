import Std

/- 《大同市旅游条例》
大同市人民代表大会常务委员会 · 索引公布日 2020-01-22，施行日 2020-03-01
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d304b21655cc
-/

namespace LocalLaw.«山西省».«大同市».«大同市旅游条例»

/- 原文
第二十条　旅行社应当投保旅行社责任保险；组织旅游活动时应当向旅游者介绍相关的旅游者个人保险，但不得捆绑强售。
-/

/- 旅行社责任保险及组织旅游活动时的个人保险。旅行社须投保责任保险，组织旅游活动时须介绍相关个人保险并不得捆绑强售 -/
def meetsTravelInsuranceDuties
    (holdsLiabilityInsurance organizesTour introducesPersonalInsurance forcedBundle : Bool) : Bool :=
  holdsLiabilityInsurance &&
    (!organizesTour || (introducesPersonalInsurance && !forcedBundle))

theorem bundlingFailsDuringOrganizedTour :
    meetsTravelInsuranceDuties true true true true = false := by decide

example : meetsTravelInsuranceDuties true true true false = true := by decide
example : meetsTravelInsuranceDuties true true false false = false := by decide
example : meetsTravelInsuranceDuties false false false false = false := by decide

/- 原文
第二十一条　旅行社不得以不合理的低价组织旅游活动诱骗旅游者，并通过安排购物或者另行付费旅游项目获取回扣等不正当利益。
-/

/- 以不合理低价诱骗并借购物或另行付费项目获取不正当利益。识别不合理低价组织旅游并诱骗旅游者，且借购物安排或另行付费旅游项目获取不正当利益的组合 -/
def prohibitedLowPriceScheme
    (unreasonableLowPrice deceivesTourists improperShoppingGain improperPaidProjectGain : Bool) : Bool :=
  unreasonableLowPrice && deceivesTourists && (improperShoppingGain || improperPaidProjectGain)

theorem paidProjectSufficesWithLowPriceDeception :
    prohibitedLowPriceScheme true true false true = true := by decide

example : prohibitedLowPriceScheme true true true false = true := by decide
example : prohibitedLowPriceScheme true false true true = false := by decide
example : prohibitedLowPriceScheme true true false false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市旅游条例»

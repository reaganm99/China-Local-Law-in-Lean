import Std

/- 《西宁市城市园林绿化条例》
西宁市人民代表大会常务委员会 · 索引公布日 2020-10-27，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
-/

namespace LocalLaw.«青海省».«西宁市».«西宁市城市园林绿化条例»

/- 原文
第二十条　园林绿化企业纳入本市诚信管理体系。
-/

/- 园林绿化企业的诚信管理归属。园林绿化企业应纳入本市诚信管理体系 -/
def article20InclusionSatisfied (landscapingEnterprise includedInCityIntegritySystem : Bool) : Bool :=
  !landscapingEnterprise || includedInCityIntegritySystem

theorem article20_landscaping_enterprise_must_be_included (includedInCityIntegritySystem : Bool) :
    article20InclusionSatisfied true includedInCityIntegritySystem = true ↔
      includedInCityIntegritySystem = true := by
  rfl

example : article20InclusionSatisfied true true = true := rfl
example : article20InclusionSatisfied true false = false := rfl

end LocalLaw.«青海省».«西宁市».«西宁市城市园林绿化条例»

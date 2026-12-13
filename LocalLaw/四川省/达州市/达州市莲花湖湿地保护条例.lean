import Std

/- 《达州市莲花湖湿地保护条例》
达州市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a55db7705
-/

namespace LocalLaw.«四川省».«达州市».«达州市莲花湖湿地保护条例»

/- 原文
第一条　为了加强莲花湖湿地保护，维护湿地生态功能和生物多样性，满足人民群众休闲休憩和科普教育需求，促进人与自然协调发展，根据有关法律、法规的规定，结合莲花湖实际，制定本条例。
-/

/- 立法目的。休闲休憩与科普教育均纳入公众需求目标 -/
def wetlandPublicPurpose (recreation education : Bool) : Bool := recreation && education
theorem wetlandPublicPurposeIncludesEducation (recreation education : Bool)
    (h : wetlandPublicPurpose recreation education = true) : education = true := by
  cases recreation <;> cases education <;> simp_all [wetlandPublicPurpose]
example : wetlandPublicPurpose true true = true := by decide
example : wetlandPublicPurpose true false = false := by decide

/- 原文
第十四条　开发利用莲花湖湿地资源，不得超出湿地资源环境承载力，并兼顾防洪、抗旱等功能需要。
-/

/- 资源开发利用。开发利用不得超出承载力，并应兼顾防洪抗旱 -/
def resourceUseMeetsLimits (load capacity : Nat) (floodAndDrought : Bool) : Bool :=
  decide (load ≤ capacity) && floodAndDrought
theorem useAboveCapacityFails (load capacity : Nat) (floodAndDrought : Bool)
    (h : capacity < load) : resourceUseMeetsLimits load capacity floodAndDrought = false := by
  simp [resourceUseMeetsLimits, Nat.not_le_of_lt h]
example : resourceUseMeetsLimits 10 10 true = true := by decide
example : resourceUseMeetsLimits 11 10 true = false := by decide

/- 原文
第十六条　核心保护区内只能修建与湿地保护和利用配套的功能性设施和景观设施，且符合相关法律、法规的规定。
-/

/- 核心保护区设施。模型检验设施是否属于功能性或景观设施、是否配套及合法 -/
def coreFacilityAllowed (functional landscape supporting lawful : Bool) : Bool :=
  (functional || landscape) && supporting && lawful
theorem unrelatedFacilityFails (functional landscape lawful : Bool) :
    coreFacilityAllowed functional landscape false lawful = false := by
  cases functional <;> cases landscape <;> cases lawful <;> decide
example : coreFacilityAllowed false true true true = true := by decide
example : coreFacilityAllowed true false false true = false := by decide

/- 原文
第二十三条　达州市人民政府公安机关可以根据保护范围内的具体情况，对车辆采取疏导、限制通行、禁止通行措施。
-/

/- 保护范围内车辆交通。市政府公安机关可根据具体情况采取条文所列车辆通行措施 -/
inductive VehicleMeasure where
  | diversion | restrictedPassage | prohibitedPassage

def trafficMeasureInScope (cityPublicSecurity withinArea circumstancesSupport : Bool)
    (_measure : VehicleMeasure) : Bool :=
  cityPublicSecurity && withinArea && circumstancesSupport
theorem trafficAuthorityRequired (withinArea circumstancesSupport : Bool) (measure : VehicleMeasure) :
    trafficMeasureInScope false withinArea circumstancesSupport measure = false := by
  rfl
example : trafficMeasureInScope true true true .diversion = true := by decide
example : trafficMeasureInScope false true true .restrictedPassage = false := by decide

/- 原文
第二十四条　保护范围内从事经营、服务的单位和个人应当依法文明经营，不得擅自搭建经营设施、摆摊设点，不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧固体废物，排放废水废气。
-/

/- 经营服务管理。保护范围内经营服务不得擅自搭建设施或摆摊设点 -/
def businessSetupProhibited (withinArea commercialActivity unauthorizedFacility unauthorizedStall : Bool) : Bool :=
  withinArea && commercialActivity && (unauthorizedFacility || unauthorizedStall)
theorem unauthorizedStallProhibited (unauthorizedFacility : Bool) :
    businessSetupProhibited true true unauthorizedFacility true = true := by
  cases unauthorizedFacility <;> decide
example : businessSetupProhibited true true false true = true := by decide
example : businessSetupProhibited true true false false = false := by decide

end LocalLaw.«四川省».«达州市».«达州市莲花湖湿地保护条例»

import Std

/- 《杭州市河湖保护治理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-09-28，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b32583f613c
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市河湖保护治理条例»

/- 原文
第十五条　河湖管理范围由市和区、县（市）人民政府按照下列规定划定并公布：
（一）河道、湖泊、水库的管理范围按照省有关规定划定；
（二）山塘的库区管理范围为设计洪水位以下范围；
（三）池塘、塘坝的管理范围为护岸及护岸内的水域。
-/

/- 山塘、池塘和塘坝的管理范围。山塘库区按设计洪水位划定，池塘和塘坝包括护岸及护岸内水域 -/
inductive WaterbodyLocation where
  | hillPondReservoir (atOrBelowDesignFloodLevel : Bool)
  | pondOrDamPond (onBankProtection insideBankWater : Bool)

def inManagedArea : WaterbodyLocation → Bool
  | .hillPondReservoir atOrBelowDesignFloodLevel => atOrBelowDesignFloodLevel
  | .pondOrDamPond onBankProtection insideBankWater => onBankProtection || insideBankWater

theorem aboveDesignFloodLevelOutside (site : WaterbodyLocation)
    (above : site = .hillPondReservoir false) : inManagedArea site = false := by
  rw [above]
  rfl

example : inManagedArea (.pondOrDamPond false true) = true := by decide
example : inManagedArea (.pondOrDamPond false false) = false := by decide
example : inManagedArea (.hillPondReservoir true) = true := by decide

/- 原文
第二十二条　建设单位应当按照经批准的工程建设方案、作业方案在河湖管理范围内开展建设、作业活动，工程出渣、物资堆放等应当符合防洪要求，落实安全度汛措施，承担防汛安全责任。
-/

/- 河湖管理范围内建设和作业的执行要求。遵循经批准的方案，工程出渣及物资堆放等符合防洪要求，落实安全度汛措施并承担防汛安全责任 -/
def meetsConstructionRequirements
    (followsApprovedPlans floodConformity floodMeasures assumesResponsibility : Bool) : Bool :=
  followsApprovedPlans && floodConformity && floodMeasures && assumesResponsibility

theorem floodConformityDoesNotReplaceMeasures (followsApprovedPlans assumesResponsibility : Bool) :
    meetsConstructionRequirements followsApprovedPlans true false assumesResponsibility = false := by
  simp [meetsConstructionRequirements]

example : meetsConstructionRequirements true true true true = true := by decide
example : meetsConstructionRequirements false true true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市河湖保护治理条例»

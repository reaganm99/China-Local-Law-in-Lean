import Std

/- 《上海市职工代表大会条例》
上海市人民代表大会常务委员会 · 索引公布日 2017-11-23，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161ff7c13ad2fa4
-/

namespace LocalLaw.«上海市».«本级».«上海市职工代表大会条例»

/- 原文
第二条　本市行政区域内的企业、事业单位以及民办非企业单位等组织(以下统称"企事业单位")建立和实施职工代表大会制度，适用本条例。
-/

/- 职工代表大会制度的适用范围。本市行政区域内的有关组织建立或实施职工代表大会制度，适用本条例。以布尔值表示地域与制度活动，以开放的类别记录组织范围。 -/
inductive OrganizationKind where
  | enterprise | publicInstitution | civilNonEnterprise | otherCovered | outsideScope
  deriving DecidableEq

def representativeCongressApplies (kind : OrganizationKind)
    (inShanghai establishes implements : Bool) : Bool :=
  inShanghai && (establishes || implements) && decide (kind ≠ .outsideScope)

theorem localCivilNonEnterpriseEstablishmentApplies :
    representativeCongressApplies .civilNonEnterprise true true false = true := by decide

example : representativeCongressApplies .publicInstitution true false true = true := by decide
example : representativeCongressApplies .enterprise false true true = false := by decide

end LocalLaw.«上海市».«本级».«上海市职工代表大会条例»

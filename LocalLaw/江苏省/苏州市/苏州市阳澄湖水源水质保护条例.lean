import Std

/- 《苏州市阳澄湖水源水质保护条例》
苏州市人民代表大会常务委员会 · 索引公布日 2026-10-16，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a1ce82f7c95
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市阳澄湖水源水质保护条例»

/- 原文
第二十六条　禁止将保护区内的土地、建筑物、构筑物以及其他设施出租给单位或者个人，从事违反本条例的开发建设、生产经营或者其他活动。
-/

/- 保护区内设施及用地出租。不得将保护区内土地、建筑物、构筑物或其他设施出租给单位或个人用于违反本条例的活动 -/
def protectedAreaLeaseProhibited (inArea leased forViolatingActivity : Bool) : Bool :=
  inArea && leased && forViolatingActivity

theorem violatingProtectedAreaLeaseIsProhibited :
    protectedAreaLeaseProhibited true true true = true := rfl

example : protectedAreaLeaseProhibited true true true = true := by decide
example : protectedAreaLeaseProhibited true true false = false := by decide
example : protectedAreaLeaseProhibited false true true = false := by decide

/- 原文
第二十九条　保护区内的池塘养殖尾水排放执行国家、省有关标准。
建立和实行规模以上池塘养殖尾水排放、清塘污泥备案制度。
-/

/- 池塘养殖尾水排放和清塘污泥备案。保护区内池塘养殖尾水排放适用国家及省有关标准，并对规模以上池塘养殖尾水排放和清塘污泥实行备案 -/
inductive PondActivity where
  | tailwaterDischarge
  | pondCleaningSludge

def tailwaterStandardsApply (inArea : Bool) : PondActivity → Bool
  | .tailwaterDischarge => inArea
  | .pondCleaningSludge => false

def pondFilingApplies (inArea meetsScale : Bool) (_ : PondActivity) : Bool :=
  inArea && meetsScale

theorem smallPondTailwaterRemainsSubjectToStandards :
    tailwaterStandardsApply true .tailwaterDischarge = true ∧
    pondFilingApplies true false .tailwaterDischarge = false := by decide

example : pondFilingApplies true true .pondCleaningSludge = true := by decide
example : pondFilingApplies true false .pondCleaningSludge = false := by decide
example : tailwaterStandardsApply false .tailwaterDischarge = false := by decide

end LocalLaw.«江苏省».«苏州市».«苏州市阳澄湖水源水质保护条例»

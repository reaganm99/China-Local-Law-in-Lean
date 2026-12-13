import Std

/- 《河北省节约能源条例》
河北省人民代表大会常务委员会 · 索引公布日 2017-03-30，施行日 2017-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df21a444e
-/

namespace LocalLaw.«河北省».«本级».«河北省节约能源条例»

/- 原文
第四十九条　本省实行有利于节能的价格政策，引导用能单位和个人节能。实行峰谷分时电价、季节性电价、可中断负荷电价制度，提高用电效率。对能源消耗超过国家和本省能耗限额标准的用能单位，实行惩罚性电价；对主要耗能行业的用能单位，分淘汰、限制、允许和鼓励类实行差别电价。
实行居民用电阶梯电价，引导合理、节约用电。
-/

/- 惩罚性电价。用能单位的能源消耗同时超过国家和本省能耗限额标准时，实行惩罚性电价。 -/
def PunitiveTariffApplies (energyUser : Bool) (consumption nationalLimit provincialLimit : Nat) : Prop :=
  energyUser = true ∧ nationalLimit < consumption ∧ provincialLimit < consumption

theorem bothLimitsExceededTriggersTariff (consumption nationalLimit provincialLimit : Nat)
    (nationalExceeded : nationalLimit < consumption)
    (provincialExceeded : provincialLimit < consumption) :
    PunitiveTariffApplies true consumption nationalLimit provincialLimit :=
  ⟨rfl, nationalExceeded, provincialExceeded⟩

example : PunitiveTariffApplies true 101 100 98 := by
  unfold PunitiveTariffApplies
  decide

example : ¬ PunitiveTariffApplies true 100 100 98 := by
  unfold PunitiveTariffApplies
  decide

/- 原文
第五十八条　违反本条例规定，公共机构未优先采购列入政府采购目录的节能产品、设备，或者采购国家明令淘汰的用能产品、设备的，由政府采购监督管理部门给予警告，可以并处采购金额百分之一的罚款；对直接负责的主管人员和其他直接责任人员依法给予行政处分。
-/

/- 公共机构采购监管。公共机构未优先采购目录内节能产品设备或采购国家明令淘汰的用能产品设备，政府采购监督管理部门给予警告，可并处采购金额百分之一的罚款。 -/
def ProcurementWarningRequired (publicInstitution failedCatalogPriority purchasedEliminated : Bool) : Prop :=
  publicInstitution = true ∧ (failedCatalogPriority = true ∨ purchasedEliminated = true)

def ProcurementFinePermitted (publicInstitution failedCatalogPriority purchasedEliminated : Bool)
    (purchaseAmount fine : Nat) : Prop :=
  ProcurementWarningRequired publicInstitution failedCatalogPriority purchasedEliminated ∧
    fine * 100 = purchaseAmount

theorem optionalFineRequiresWarning (publicInstitution failedCatalogPriority purchasedEliminated : Bool)
    (purchaseAmount fine : Nat)
    (permitted : ProcurementFinePermitted publicInstitution failedCatalogPriority purchasedEliminated
      purchaseAmount fine) :
    ProcurementWarningRequired publicInstitution failedCatalogPriority purchasedEliminated :=
  permitted.1

example : ProcurementFinePermitted true false true 30000 300 := by
  unfold ProcurementFinePermitted ProcurementWarningRequired
  decide

example : ¬ ProcurementFinePermitted true true false 30000 301 := by
  unfold ProcurementFinePermitted ProcurementWarningRequired
  decide

end LocalLaw.«河北省».«本级».«河北省节约能源条例»

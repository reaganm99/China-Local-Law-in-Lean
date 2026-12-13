import Std

/- 《辽宁省市政公用设施保护条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288c126942af
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省市政公用设施保护条例»

/- 原文
第二条　本省城市规划内的城市市政公用设施受本条例保护。
-/

/- 本省城市规划内的城市市政公用设施。本条保护范围同时要求属于城市市政公用设施且位于本省城市规划内 -/
def inProtectionScope (inProvincialUrbanPlan isMunicipalPublicFacility : Bool) : Bool :=
  inProvincialUrbanPlan && isMunicipalPublicFacility

theorem outsideMunicipalFacilityScope (inPlan : Bool) :
    inProtectionScope inPlan false = false := by
  cases inPlan <;> rfl

example : inProtectionScope true true = true := rfl
example : inProtectionScope false true = false := rfl

/- 原文
第三十六条　实施本条例规定的罚没款处罚，应使用财政部门统一印制的收据，罚没款全部上交财政。
-/

/- 本条例罚没款处罚的收据及款项上交。使用财政部门统一印制的收据并将罚没款全部上交财政 -/
def collectionComplies (uniformFiscalReceipt : Bool) (collected remitted : Nat) : Bool :=
  uniformFiscalReceipt && decide (remitted = collected)

theorem shortRemittanceFails (receipt : Bool) (collected remitted : Nat)
    (shortfall : remitted < collected) :
    collectionComplies receipt collected remitted = false := by
  simp [collectionComplies, Nat.ne_of_lt shortfall]

example : collectionComplies true 200 200 = true := rfl
example : collectionComplies true 200 199 = false := rfl
example : collectionComplies false 200 200 = false := rfl

end LocalLaw.«辽宁省».«本级».«辽宁省市政公用设施保护条例»

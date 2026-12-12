import Std

/- 《镇江市工业固体废物管理规定》
镇江市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市工业固体废物管理规定»

/- 原文
第十三条　从事收集、贮存、利用、处置工业危险废物经营活动的单位，贮存工业危险废物不得超过一年；确需延长的，应当在期满前三十日内报请颁发许可证的生态环境部门批准，延长期限不得超过一年；法律、行政法规另有规定的除外。
-/

/- 工业危险废物经营单位的贮存延期。在没有法律或行政法规另行规定时，确需延期的，应在到期前一日至三十日内向发证部门报请批准，延长期限不超过一年。 -/
def storageExtensionAllowed (otherRule needed issuerApproval : Bool)
    (daysBeforeExpiry extensionYears : Nat) : Bool :=
  otherRule || (needed && issuerApproval && decide (0 < daysBeforeExpiry ∧
    daysBeforeExpiry ≤ 30 ∧ extensionYears ≤ 1))

theorem lateStorageExtensionRejected (needed issuerApproval : Bool) (days years : Nat)
    (late : 30 < days) :
    storageExtensionAllowed false needed issuerApproval days years = false := by
  have outside : ¬(days ≤ 30) := Nat.not_le_of_gt late
  simp [storageExtensionAllowed, outside]

example : storageExtensionAllowed false true true 30 1 = true := by decide
example : storageExtensionAllowed false true true 31 1 = false := by decide
example : storageExtensionAllowed false true true 12 2 = false := by decide

/- 原文
第十九条　市、县级市（区）人民政府应当根据国家绿色发展政策措施，加大对工业固体废物减量、利用、污染治理的财政、金融扶持和支持力度，逐步构建有利于清洁生产和循环经济发展的绿色金融体系。
-/

/- 市、县级市（区）人民政府加大扶持和支持力度。依国家绿色发展政策，对工业固体废物减量、利用、污染治理加大财政和金融支持。 -/
structure IndustrialWasteSupport where
  followsNationalPolicy : Bool
  reductionFiscal : Bool
  reductionFinance : Bool
  utilizationFiscal : Bool
  utilizationFinance : Bool
  pollutionFiscal : Bool
  pollutionFinance : Bool

def coversStatutorySupport (support : IndustrialWasteSupport) : Bool :=
  support.followsNationalPolicy && support.reductionFiscal && support.reductionFinance &&
    support.utilizationFiscal && support.utilizationFinance && support.pollutionFiscal &&
    support.pollutionFinance

theorem missingPollutionFinanceFailsCoverage (support : IndustrialWasteSupport)
    (missing : support.pollutionFinance = false) :
    coversStatutorySupport support = false := by
  simp [coversStatutorySupport, missing]

example : coversStatutorySupport ⟨true, true, true, true, true, true, true⟩ = true := by decide
example : coversStatutorySupport ⟨true, true, true, true, true, true, false⟩ = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市工业固体废物管理规定»

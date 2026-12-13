import Std

/- 《白山市西北岔水库饮用水水源保护条例》
白山市人民代表大会常务委员会 · 索引公布日 2017-08-08，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
-/

namespace LocalLaw.«吉林省».«白山市».«白山市西北岔水库饮用水水源保护条例»

/- 原文
第十五条　本条例实施前，在水源一级保护区内经依法取得的承包经营权，合同期满后发包单位不得续签或重新发包；未经依法取得的承包经营权，由发包单位予以解除并清退，妥善解决后续相关问题。
-/

/- 一级保护区承包合同。条例施行前依法取得的一级保护区承包经营权，合同期满后发包单位不得续签或者重新发包 -/
structure ProtectedContract where
  predatesOrdinance : Bool
  primaryZone : Bool
  lawfullyAcquired : Bool
  expired : Bool

def cannotRenewOrReaward (contract : ProtectedContract) : Bool :=
  contract.predatesOrdinance && contract.primaryZone &&
    contract.lawfullyAcquired && contract.expired

theorem expiredProtectedAreaContract (contract : ProtectedContract)
    (pre : contract.predatesOrdinance = true) (zone : contract.primaryZone = true)
    (lawful : contract.lawfullyAcquired = true) (expired : contract.expired = true) :
    cannotRenewOrReaward contract = true := by
  simp [cannotRenewOrReaward, pre, zone, lawful, expired]

example : cannotRenewOrReaward ⟨true, true, true, true⟩ = true := by decide
example : cannotRenewOrReaward ⟨true, true, true, false⟩ = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市西北岔水库饮用水水源保护条例»

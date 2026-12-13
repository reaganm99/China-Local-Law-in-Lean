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


/- 《白山市西北岔水库饮用水水源保护条例》
白山市人民代表大会常务委员会 · 索引公布日 2017-08-08，施行日 2017-10-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dcd13711f
-/

namespace LocalLaw.«吉林省».«白山市».«白山市西北岔水库饮用水水源保护条例».Extra23

/- 原文
第二十三条　市人民政府交通运输部门负责对通过水源保护区边界公路危险品运输车辆的监管；负责设立、维修本路段的标志及安全设施。
-/

/- 全文。市交通运输部门监管通过保护区边界公路的危险品运输车，并负责该路段标志和安全设施设立维护。 -/
def waterBoundaryTransportDuty23 (cityTransportDepartment boundaryRoad dangerousGoodsVehicle : Bool) : Bool := cityTransportDepartment && boundaryRoad && dangerousGoodsVehicle
theorem waterBoundaryTransportDuty23Positive : waterBoundaryTransportDuty23 true true true = true := rfl
example : waterBoundaryTransportDuty23 true true true = true := rfl
example : waterBoundaryTransportDuty23 true false true = false := rfl
def boundaryRoadFacilities23 (cityTransportDepartment boundaryRoad : Bool) : Bool :=
  cityTransportDepartment && boundaryRoad
example : boundaryRoadFacilities23 true true = true := rfl
example : boundaryRoadFacilities23 false true = false := rfl

end LocalLaw.«吉林省».«白山市».«白山市西北岔水库饮用水水源保护条例».Extra23

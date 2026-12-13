import Std

/- 《晋城市全民健身场地设施条例》
晋城市人民代表大会常务委员会 · 索引公布日 2026-04-21，施行日 2026-06-01
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e6db260e345a4
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市全民健身场地设施条例»

/- 原文
第八条　市、县（市、区）人民政府及其有关部门应当定期梳理更新可以用于建设全民健身场地设施的城市空闲地、边角地、公园绿地、城市路桥附属用地、厂房、建筑屋顶等空间资源，以及可以复合利用的城市其他设施资源，制定并向社会公布可以用于建设健身场地设施的非体育用地、非体育建筑目录或者指引。
-/

/- 资源梳理和目录公布。记录定期更新、制定和向社会公布目录或指引 -/
def resourceInventoryComplete (updatedPeriodically adopted published : Bool) : Bool :=
  updatedPeriodically && adopted && published

theorem unpublished_resource_inventory_incomplete (updated adopted : Bool) :
    resourceInventoryComplete updated adopted false = false := by
  simp [resourceInventoryComplete]

example : resourceInventoryComplete true true true = true := by decide
example : resourceInventoryComplete false true true = false := by decide

/- 原文
第十六条　公共体育场地设施应当免费或者低收费向公众开放。管理维护责任单位在提供服务过程中确有服务成本开支的，可以适当收取成本费用，但是应当对未成年人、老年人、残疾人等群体实行减免，收费收入应当专项用于公共体育场地设施的日常维修、保养和管理，不得挪作他用。具体收费标准应当报经价格行政主管部门批准。
-/

/- 低收费开放。开放采用低收费时须核对实际成本、适当收费、减免、收入专用及标准获批 -/
structure OpeningFee where
  actualServiceCost : Bool
  appropriateCostCharge : Bool
  protectedGroupsReceiveRelief : Bool
  earmarkedForMaintenanceAndManagement : Bool
  priceAuthorityApproved : Bool

def lowFeeOpeningMeetsChargeConditions (fee : OpeningFee) : Bool :=
  fee.actualServiceCost && fee.appropriateCostCharge &&
    fee.protectedGroupsReceiveRelief && fee.earmarkedForMaintenanceAndManagement &&
    fee.priceAuthorityApproved

theorem unapproved_fee_fails (fee : OpeningFee)
    (h : fee.priceAuthorityApproved = false) :
    lowFeeOpeningMeetsChargeConditions fee = false := by
  simp [lowFeeOpeningMeetsChargeConditions, h]

example : lowFeeOpeningMeetsChargeConditions ⟨true, true, true, true, true⟩ = true := by
  decide
example : lowFeeOpeningMeetsChargeConditions ⟨true, true, false, true, true⟩ = false := by
  decide

end LocalLaw.«山西省».«晋城市».«晋城市全民健身场地设施条例»

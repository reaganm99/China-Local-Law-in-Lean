import Std

/- 《盐城市排水管理条例》
盐城市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084d992a933cc
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市排水管理条例»

/- 原文
第十六条　新建、改建住宅的阳台（平台）应当单独设置污水管道，并接入统一的污水收集系统。
已建成住宅的阳台（平台）未单独设置污水管道的，市、县（市、区）人民政府应当制定改造或者整治计划，增设污水管道。
-/

/- 住宅阳台（平台）污水管道。新建、改建住宅的阳台（平台）应单独设置污水管道，并接入统一的污水收集系统。 -/
def newOrAlteredBalconyDrainageMeetsRequirements (separateSewagePipe connectedToCollection : Bool) :
    Bool :=
  separateSewagePipe && connectedToCollection

def existingBalconyRetrofitPlanDue (separateSewagePipe : Bool) : Bool :=
  !separateSewagePipe

theorem separatePipeAloneDoesNotSatisfyBalconyRequirements :
    newOrAlteredBalconyDrainageMeetsRequirements true false = false := rfl

example : newOrAlteredBalconyDrainageMeetsRequirements true true = true := rfl
example : newOrAlteredBalconyDrainageMeetsRequirements false true = false := rfl
example : existingBalconyRetrofitPlanDue false = true := rfl
example : existingBalconyRetrofitPlanDue true = false := rfl

/- 原文
第二十一条　公共排水设施覆盖范围内从事工业、建筑、餐饮、医疗等活动的企业事业单位、个体工商户（以下简称排水户）应当按照国家有关规定，将污水排入公共排水设施。排水户向公共排水设施排放污水，应当向排水主管部门申请领取污水排入排水管网许可证（以下简称排水许可证）。
未取得排水许可证，排水户不得向公共排水设施排放污水。城镇居民排放生活污水不需要申请领取排水许可证。
-/

/- 向公共排水设施排放污水的许可。排水户向公共排水设施排放污水，应申请排水许可证，未取得许可证不得排放；城镇居民排放生活污水免于申请。 -/
inductive SewageDischargeCategory where
  | regulatedEntity
  | urbanResidentDomestic

def drainagePermitApplicationRequired (category : SewageDischargeCategory)
    (dischargeToPublicFacilities : Bool) : Bool :=
  match category with
  | .regulatedEntity => dischargeToPublicFacilities
  | .urbanResidentDomestic => false

def drainageDischargeProhibitedForMissingPermit (category : SewageDischargeCategory)
    (dischargeToPublicFacilities hasPermit : Bool) : Bool :=
  drainagePermitApplicationRequired category dischargeToPublicFacilities && !hasPermit

theorem unlicensedDischargingEntityIsProhibited :
    drainageDischargeProhibitedForMissingPermit .regulatedEntity true false = true := rfl

example : drainagePermitApplicationRequired .regulatedEntity true = true := rfl
example : drainagePermitApplicationRequired .urbanResidentDomestic true = false := rfl
example : drainageDischargeProhibitedForMissingPermit .regulatedEntity true true = false := rfl
example : drainageDischargeProhibitedForMissingPermit .regulatedEntity false false = false := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市排水管理条例»

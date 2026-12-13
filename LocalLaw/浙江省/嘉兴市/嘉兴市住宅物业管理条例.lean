import Std

/- 《嘉兴市住宅物业管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-04-02
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市住宅物业管理条例»

/- 原文
第二十七条　首套房屋交付之日起两年后尚未出售的规划用于停放汽车的车位、车库，业主提出租赁要求的，应当出租。分期开发的，以本期首套房屋交付之日起算。
-/

/- 规划用于停放汽车的未售车位、车库出租。按项目或本期首套房交付确定两年期限，期后未售且业主提出租赁要求时应当出租 -/
def mustLeaseCarParking (phased projectTwoYearsPassed phaseTwoYearsPassed
    plannedCarParking unsold requestedByOwner : Bool) : Bool :=
  (if phased then phaseTwoYearsPassed else projectTwoYearsPassed) &&
    plannedCarParking && unsold && requestedByOwner

theorem phasedParkingUsesPhaseDelivery (projectTwoYearsPassed phaseTwoYearsPassed : Bool) :
    mustLeaseCarParking true projectTwoYearsPassed phaseTwoYearsPassed true true true =
      phaseTwoYearsPassed := by
  cases phaseTwoYearsPassed <;> rfl

example : mustLeaseCarParking false true false true true true = true := by decide
example : mustLeaseCarParking true true false true true true = false := by decide
example : mustLeaseCarParking true true true true false true = false := by decide

/- 原文
第三十二条　全体业主共有的供水、供电、供气、供热、通信、有线电视等设施验收合格后，经业主共同决定可以移交给相关专业单位，相关专业单位应当接收，并承担维修、更新、养护责任。
-/

/- 全体业主共有设施移交专业单位。设施验收合格且经业主共同决定后可以移交，移交时专业单位应接收并承担维修、更新和养护责任 -/
def mayTransferCommonFacilities (allOwnersShare passedInspection jointlyDecided : Bool) : Bool :=
  allOwnersShare && passedInspection && jointlyDecided

def mustAcceptAndMaintainCommonFacilities (allOwnersShare passedInspection jointlyDecided
    submittedForTransfer : Bool) : Bool :=
  mayTransferCommonFacilities allOwnersShare passedInspection jointlyDecided &&
    submittedForTransfer

theorem acceptanceRequiresJointDecision (submittedForTransfer : Bool) :
    mustAcceptAndMaintainCommonFacilities true true false submittedForTransfer = false := by
  rfl

example : mustAcceptAndMaintainCommonFacilities true true true true = true := by decide
example : mustAcceptAndMaintainCommonFacilities true true true false = false := by decide
example : mustAcceptAndMaintainCommonFacilities true false true true = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市住宅物业管理条例»


/- 《嘉兴市住宅物业管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-04-02
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市住宅物业管理条例».Extra2

/- 原文
第二条　本条例所称住宅物业管理（以下简称物业管理），是指住宅物业业主选聘物业服务人，按照物业服务合同的约定，对建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护。
-/

/- 住宅物业管理定义。业主选聘物业服务人，并按物业服务合同维护建筑物及附属设施、环境卫生和相关秩序 -/
def qualifiesAsResidentialPropertyManagement
    (selectedByOwners pursuantToContract facilityMaintenance sanitation orderMaintenance : Bool) : Bool :=
  selectedByOwners && pursuantToContract && facilityMaintenance && sanitation && orderMaintenance

theorem propertyManagementRequiresContract :
    qualifiesAsResidentialPropertyManagement true false true true true = false := rfl
example : qualifiesAsResidentialPropertyManagement true true true true true = true := rfl
example : qualifiesAsResidentialPropertyManagement false true true true true = false := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市住宅物业管理条例».Extra2

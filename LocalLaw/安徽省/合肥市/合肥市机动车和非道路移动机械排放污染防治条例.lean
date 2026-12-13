import Std

/- 《合肥市机动车和非道路移动机械排放污染防治条例》
合肥市人民代表大会常务委员会 · 索引公布日 2026-08-10，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8bb591004
-/

namespace LocalLaw.«安徽省».«合肥市».«合肥市机动车和非道路移动机械排放污染防治条例»

/- 原文
第十一条　在本市销售的机动车和非道路移动机械的污染控制装置、车载排放诊断系统、远程排放监控设备等应当符合有关标准。
在本市销售和使用的重型柴油车和非道路移动机械应当按照国家、省有关规定安装远程排放监控设备，并与市生态环境行政主管部门联网。
安装远程排放监控设备并与市生态环境行政主管部门联网且达标排放的柴油车，在定期排放检验时免于上线检测。
-/

/- 本市机动车及非道路移动机械的销售、远程排放监管与定检。本市销售的设备须符合相关标准；本市销售和使用的重型柴油车、非道路移动机械须按国家、省有关规定安装远程排放监控设备并接入市生态环境行政主管部门。柴油车有设备、已联网且达标排放时，定期排放检验免于上线检测。 -/
inductive EquipmentClass where
  | heavyDieselVehicle | otherDieselVehicle | otherMotorVehicle | nonRoadMachinery

def compliesWithLocalSaleRule (soldInCity pollutionControlsComply onboardDiagnosticsComply
    remoteMonitoringComplies otherApplicableStandardsMet : Bool) : Bool :=
  !soldInCity || (pollutionControlsComply && onboardDiagnosticsComply &&
    remoteMonitoringComplies && otherApplicableStandardsMet)

def subjectToRemoteMonitoringDuty (category : EquipmentClass) (soldAndUsedInCity : Bool) : Bool :=
  match category with
  | .heavyDieselVehicle | .nonRoadMachinery => soldAndUsedInCity
  | _ => false

def satisfiesRemoteMonitoringDuty (category : EquipmentClass)
    (soldAndUsedInCity installedPerNationalAndProvincialRules linkedToMunicipalAuthority : Bool) :
    Bool :=
  !subjectToRemoteMonitoringDuty category soldAndUsedInCity ||
    (installedPerNationalAndProvincialRules && linkedToMunicipalAuthority)

def periodicLineTestExempt (category : EquipmentClass)
    (installed linkedToMunicipalAuthority emissionsCompliant : Bool) : Bool :=
  match category with
  | .heavyDieselVehicle | .otherDieselVehicle =>
    installed && linkedToMunicipalAuthority && emissionsCompliant
  | _ => false

theorem periodicExemptionRequiresAllConditions (installed linked compliant : Bool) :
    periodicLineTestExempt .otherDieselVehicle installed linked compliant = true ↔
      installed = true ∧ linked = true ∧ compliant = true := by
  cases installed <;> cases linked <;> cases compliant <;> decide

example : compliesWithLocalSaleRule true true true true true = true := rfl
example : compliesWithLocalSaleRule true true false true true = false := rfl
example : satisfiesRemoteMonitoringDuty .nonRoadMachinery true true true = true := rfl
example : satisfiesRemoteMonitoringDuty .heavyDieselVehicle true true false = false := rfl
example : periodicLineTestExempt .heavyDieselVehicle true true true = true := rfl
example : periodicLineTestExempt .nonRoadMachinery true true true = false := rfl

/- 原文
第二十条　机动车排放检验机构对按照规定应当配备远程排放监控设配的车辆进行定期检验时，应当检查远程排放监控设备的联网情况。
-/

/- 机动车排放检验机构在定期检验中的联网检查。定检车辆按规定应配备远程排放监控设备时，机动车排放检验机构应检查设备联网情况。 -/
def connectivityCheckRequired (periodicInspection monitoringEquipmentRequired : Bool) : Bool :=
  periodicInspection && monitoringEquipmentRequired

theorem connectivityCheckDutyRequiresBothTriggers (periodic equipmentRequired : Bool) :
    connectivityCheckRequired periodic equipmentRequired = true ↔
      periodic = true ∧ equipmentRequired = true := by
  cases periodic <;> cases equipmentRequired <;> decide

example : connectivityCheckRequired true true = true := rfl
example : connectivityCheckRequired true false = false := rfl
example : connectivityCheckRequired false true = false := rfl

end LocalLaw.«安徽省».«合肥市».«合肥市机动车和非道路移动机械排放污染防治条例»

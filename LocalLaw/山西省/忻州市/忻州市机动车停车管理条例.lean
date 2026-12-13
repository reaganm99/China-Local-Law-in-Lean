import Std

/- 《忻州市机动车停车管理条例》
忻州市人民代表大会常务委员会 · 索引公布日 2022-01-18，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd8c8e6b7580e
-/

namespace LocalLaw.«山西省».«忻州市».«忻州市机动车停车管理条例»

/- 原文
第十八条　具备安全管理条件的单位内部停车场，非工作时间可以错时向社会开放。
-/

/- 单位内部停车场错时开放。安全管理条件和非工作时间同时具备时，允许错时向社会开放。 -/
def staggeredOpeningAllowed (safeManagement outsideWorkHours : Bool) : Bool :=
  safeManagement && outsideWorkHours

theorem workHoursExcludeStaggeredOpening (safeManagement : Bool) :
    staggeredOpeningAllowed safeManagement false = false := by
  cases safeManagement <;> decide

example : staggeredOpeningAllowed true true = true := by decide
example : staggeredOpeningAllowed false true = false := by decide

/- 原文
第二十二条　各类停车场应当对消防车、救护车、应急抢险车、军警车辆、执行公务的制式执法车辆、城市管理作业车免收停车费。
-/

/- 停车费减免。消防、救护、应急抢险、军警和城市管理作业车辆免收停车费，制式执法车辆须执行公务。 -/
inductive VehicleKind where
  | fireEngine | ambulance | emergencyRescue | militaryOrPolice
  | markedEnforcement | cityManagementOperations | other

def feeExempt (vehicle : VehicleKind) (onOfficialDuty : Bool) : Bool :=
  match vehicle with
  | .markedEnforcement => onOfficialDuty
  | .other => false
  | _ => true

theorem officialDutyControlsMarkedEnforcementExemption :
    feeExempt .markedEnforcement true = true ∧
    feeExempt .markedEnforcement false = false := by decide

example : feeExempt .fireEngine false = true := by decide
example : feeExempt .other true = false := by decide

end LocalLaw.«山西省».«忻州市».«忻州市机动车停车管理条例»

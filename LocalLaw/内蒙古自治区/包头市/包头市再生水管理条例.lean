import Std

/- 《包头市再生水管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2023-12-05，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf345c332a9c
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市再生水管理条例»

/- 原文
第十七条　用水单位通过调整产业结构、改革工艺、节水等措施节约再生水的，在再生水用水权有效期和配置限额内可以有偿转让相应的再生水用水权。
-/

/- 节约再生水后的有偿转让。用水单位节约的再生水所对应的用水权，可以在有效期和配置限额内有偿转让。 -/
def mayTransferSavedEntitlement (saved withinTerm withinAllocation : Bool) : Bool :=
  saved && withinTerm && withinAllocation

theorem reclaimedWaterTransferConditions (saved withinTerm withinAllocation : Bool) :
    mayTransferSavedEntitlement saved withinTerm withinAllocation = true ↔
      saved = true ∧ withinTerm = true ∧ withinAllocation = true := by
  simp [mayTransferSavedEntitlement, and_assoc]

example : mayTransferSavedEntitlement true true true = true := rfl
example : mayTransferSavedEntitlement true false true = false := rfl
example : mayTransferSavedEntitlement true true false = false := rfl

/- 原文
第二十一条　再生水利用设施的管理和维护责任以计量器具为界，计量器具及其以外的由再生水运营单位负责管理和维护，计量器具以内的由用水单位负责管理和维护。
供用水双方对再生水利用设施的管理和维护责任另有约定的，从其约定。
-/

/- 计量器具边界与另有约定。无另行约定时，运营单位负责计量器具及其以外的设施，用水单位负责器具以内的设施。双方另有约定时适用约定。 -/
inductive FacilityPosition where
  | inside | meter | outside

inductive MaintenanceParty where
  | operator | waterUser

def maintenanceParty (position : FacilityPosition)
    (agreement : Option MaintenanceParty) : MaintenanceParty :=
  match agreement with
  | some party => party
  | none => match position with
    | .inside => .waterUser
    | .meter | .outside => .operator

theorem meterAndOutsideDefaultToOperator (position : FacilityPosition)
    (party : MaintenanceParty) :
    maintenanceParty position (some party) = party ∧
      (maintenanceParty position none = .operator ↔
        position = .meter ∨ position = .outside) := by
  cases position <;> simp [maintenanceParty]

example : maintenanceParty .meter none = .operator := rfl
example : maintenanceParty .meter (some .waterUser) = .waterUser := rfl
example : maintenanceParty .inside none = .waterUser := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市再生水管理条例»

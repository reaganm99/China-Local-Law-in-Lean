import Std

/- 《杭州市市政设施管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-10-13，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市市政设施管理条例»

/- 原文
第二十二条　城市供水、排水、供气、供热、供电、通信等地下管线突然发生故障，急需挖掘道路抢修的，可先行施工，但应当同时向市政设施主管部门和有关单位报告情况，并在故障发生后的二十四小时内办理许可手续。逾期不办理手续的，按照违法挖掘道路处理。
-/

/- 地下管线突发故障抢修。在抢修例外已适用的前提下，分别检查同时向双方报告和二十四小时内办理许可手续 -/
structure EmergencyExcavation where
  reportedToFacilitiesAuthorityAtWorkStart : Bool
  reportedToRelevantUnitsAtWorkStart : Bool
  permitCompletedAfterHours : Option Nat

def timelyEmergencyPermit (x : EmergencyExcavation) : Bool :=
  match x.permitCompletedAfterHours with
  | some hours => decide (hours ≤ 24)
  | none => false

def emergencyProcedureSatisfied (x : EmergencyExcavation) : Bool :=
  x.reportedToFacilitiesAuthorityAtWorkStart &&
  x.reportedToRelevantUnitsAtWorkStart && timelyEmergencyPermit x

def treatedAsUnlawfulExcavation (x : EmergencyExcavation) : Bool :=
  !timelyEmergencyPermit x

theorem lateEmergencyPermitTreatedAsUnlawful (x : EmergencyExcavation)
    (hours : Nat) (hCompletion : x.permitCompletedAfterHours = some hours)
    (hLate : 24 < hours) : treatedAsUnlawfulExcavation x = true := by
  simp [treatedAsUnlawfulExcavation, timelyEmergencyPermit, hCompletion,
    Nat.not_le_of_lt hLate]

example : emergencyProcedureSatisfied ⟨true, true, some 24⟩ = true := by decide
example : emergencyProcedureSatisfied ⟨true, false, some 24⟩ = false := by decide
example : treatedAsUnlawfulExcavation ⟨true, true, some 25⟩ = true := by decide

/- 原文
第二十六条　城市桥涵应当保持牢固、整洁、完好，确保安全。
产权单位负责养护、维修附设于桥涵的各种设施，保证桥涵的结构稳定和安全使用。
-/

/- 桥涵附设设施的产权单位义务。在设施附设于城市桥涵的前提下，同时检查养护、维修以及结构稳定和安全使用 -/
structure AttachedFacilityCare where
  maintained : Bool
  repaired : Bool
  structurallyStable : Bool
  safeToUse : Bool

def ownerDutySatisfied (x : AttachedFacilityCare) : Bool :=
  x.maintained && x.repaired && x.structurallyStable && x.safeToUse

theorem unsafeUseFailsOwnerDuty (x : AttachedFacilityCare)
    (h : x.safeToUse = false) : ownerDutySatisfied x = false := by
  simp [ownerDutySatisfied, h]

example : ownerDutySatisfied ⟨true, true, true, true⟩ = true := by decide
example : ownerDutySatisfied ⟨true, true, true, false⟩ = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市市政设施管理条例»

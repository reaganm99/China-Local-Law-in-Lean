import Std

/- 《抚顺市职工劳动权益保障条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2023-11-24，施行日 2023-11-24
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市职工劳动权益保障条例»

/- 原文
第十六条　禁止用人单位及其管理人员非法强迫职工劳动，限制人身自由，或者殴打、侮辱、体罚、非法搜查身体及其他侵犯人身权利的行为。
-/

/- 非法强迫职工劳动分支。用人单位及其管理人员禁止非法强迫职工劳动 -/
inductive EmploymentActor where
  | employer | employerManager | other
  deriving DecidableEq

def fallsUnderForcedLaborProhibition (actor : EmploymentActor)
    (employeeTarget unlawfulCompulsionToWork : Bool) : Bool :=
  decide (actor ≠ .other) && employeeTarget && unlawfulCompulsionToWork

theorem unlawfulForcedLaborProhibitedForEmployerAndManagers (actor : EmploymentActor)
    (employeeTarget unlawfulCompulsionToWork : Bool)
    (hActor : actor = .employer ∨ actor = .employerManager)
    (hEmployee : employeeTarget = true) (hCompulsion : unlawfulCompulsionToWork = true) :
    fallsUnderForcedLaborProhibition actor employeeTarget unlawfulCompulsionToWork = true := by
  rcases hActor with hEmployer | hManager
  · simp [fallsUnderForcedLaborProhibition, hEmployer, hEmployee, hCompulsion]
  · simp [fallsUnderForcedLaborProhibition, hManager, hEmployee, hCompulsion]

example : fallsUnderForcedLaborProhibition .employer true true = true := by decide
example : fallsUnderForcedLaborProhibition .other true true = false := by decide
example : fallsUnderForcedLaborProhibition .employerManager true false = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市职工劳动权益保障条例»

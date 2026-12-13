import Std

/- 《七台河市倭肯河流域水环境保护条例》
七台河市人民代表大会常务委员会 · 索引公布日 2026-09-22，施行日 2026-09-22
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c14f0d6413
-/

namespace LocalLaw.«黑龙江省».«七台河市».«七台河市倭肯河流域水环境保护条例»

/- 原文
第七条　倭肯河流域水环境保护实行河长制，分级分段组织领导本行政区域内倭肯河流域的水资源保护、水域岸线管理、水污染防治、水环境治理等工作。
-/

/- 第七条的河长制组织范围。对本行政区域内所负责河段的水资源保护、水域岸线管理、水污染防治、水环境治理工作，实行分级分段组织领导 -/
inductive RiverWork where
  | resourceProtection
  | shorelineManagement
  | pollutionPrevention
  | environmentManagement
  | other
  deriving DecidableEq

def leadsRiverWork (inJurisdiction assignedSegment : Bool) (work : RiverWork) : Prop :=
  inJurisdiction = true ∧ assignedSegment = true ∧ work ≠ .other

theorem assignedSegmentCoversFourDuties (inJurisdiction assignedSegment : Bool)
    (within : inJurisdiction = true) (assigned : assignedSegment = true) :
    leadsRiverWork inJurisdiction assignedSegment .resourceProtection ∧
    leadsRiverWork inJurisdiction assignedSegment .shorelineManagement ∧
    leadsRiverWork inJurisdiction assignedSegment .pollutionPrevention ∧
    leadsRiverWork inJurisdiction assignedSegment .environmentManagement := by
  simp [leadsRiverWork, within, assigned]

example : leadsRiverWork true true .shorelineManagement := by
  unfold leadsRiverWork
  decide

example : ¬ leadsRiverWork true false .resourceProtection := by
  unfold leadsRiverWork
  decide

end LocalLaw.«黑龙江省».«七台河市».«七台河市倭肯河流域水环境保护条例»

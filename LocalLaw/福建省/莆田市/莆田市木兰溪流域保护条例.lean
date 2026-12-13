import Std

/- 《莆田市木兰溪流域保护条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a055881f36350f
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市木兰溪流域保护条例»

/- 原文
第三十八条　流域保护实行河湖长制，建立市、县、乡三级河湖长责任体系，分级分段组织领导本行政区域内流域水资源保护、水域岸线保护管理、水污染防治、水环境治理、水生态修复、执法监管等工作。
河道专管员负责有关河段的日常巡查及其情况报告，配合有关主管部门现场执法和涉河涉水纠纷调处等工作。
-/

/- 河湖长责任及河道专管职责。市、县、乡三级河湖长在辖区内分级分段组织领导流域保护，河道专管员巡查和报告并配合现场执法和纠纷调处 -/
inductive ChiefLevel where
  | city | county | township

structure BasinProtectionWork where
  organizedByLevel : Bool
  organizedBySegment : Bool
  withinJurisdiction : Bool
  waterResourcesProtection : Bool
  waterAndShorelineManagement : Bool
  waterPollutionPrevention : Bool
  waterEnvironmentManagement : Bool
  aquaticEcologicalRestoration : Bool
  enforcementOversight : Bool

def chiefWorkCoversListedResponsibilities (workByLevel : ChiefLevel → BasinProtectionWork) :
    Prop :=
  ∀ level, let work := workByLevel level
    work.organizedByLevel = true ∧ work.organizedBySegment = true ∧
    work.withinJurisdiction = true ∧ work.waterResourcesProtection = true ∧
    work.waterAndShorelineManagement = true ∧ work.waterPollutionPrevention = true ∧
    work.waterEnvironmentManagement = true ∧ work.aquaticEcologicalRestoration = true ∧
    work.enforcementOversight = true

structure PatrolOfficerWork where
  dailyPatrolOfAssignedSection : Bool
  reportsPatrolFindings : Bool
  assistsOnSiteEnforcement : Bool
  assistsRiverAndWaterDisputeResolution : Bool

def patrolOfficerCoversListedResponsibilities (work : PatrolOfficerWork) : Bool :=
  work.dailyPatrolOfAssignedSection && work.reportsPatrolFindings &&
    work.assistsOnSiteEnforcement && work.assistsRiverAndWaterDisputeResolution

theorem patrolOfficerMustReport (work : PatrolOfficerWork)
    (h : patrolOfficerCoversListedResponsibilities work = true) :
    work.reportsPatrolFindings = true := by
  simp only [patrolOfficerCoversListedResponsibilities, Bool.and_eq_true] at h
  exact h.1.1.2

example : patrolOfficerCoversListedResponsibilities ⟨true, true, true, true⟩ = true := by
  decide

example : patrolOfficerCoversListedResponsibilities ⟨true, false, true, true⟩ = false := by
  decide

end LocalLaw.«福建省».«莆田市».«莆田市木兰溪流域保护条例»

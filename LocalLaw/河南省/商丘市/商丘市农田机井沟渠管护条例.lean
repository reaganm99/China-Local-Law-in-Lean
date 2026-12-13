import Std

/- 《商丘市农田机井沟渠管护条例》
商丘市人民代表大会常务委员会 · 索引公布日 2025-10-20，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a76f4bf5a2049
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市农田机井沟渠管护条例»

/- 原文
第七条　乡镇人民政府、街道办事处履行以下农田机井管护责任：
（一）明确管护主体，建立管护机制，开展管护人员培训，对机井管护主体的履约情况进行监督；
（二）确定维修员，对维修员的工作进行监督指导；
（三）指导管护主体建立机井设备储备库，储备电力设施、管件、水泵等易损配件；
（四）对辖区内机井登记造册，建立台账，及时更新机井信息，动态管理；
（五）设置机井管护公示牌和警示标志等标识。
-/

/- 乡镇和街道的农田机井台账责任。对辖区内农田机井登记造册，并建立台账、及时更新信息和动态管理。 -/
def meetsWellRegisterDuties
    (registered ledgerEstablished timelyUpdates dynamicManagement : Bool) : Bool :=
  registered && ledgerEstablished && timelyUpdates && dynamicManagement

theorem registerWithoutTimelyUpdatesFails (dynamicManagement : Bool) :
    meetsWellRegisterDuties true true false dynamicManagement = false := by
  simp [meetsWellRegisterDuties]

example : meetsWellRegisterDuties true true true true = true := by decide
example : meetsWellRegisterDuties false true true true = false := by decide

/- 原文
第十条　报废农田机井应当由县（市）、区人民政府按照规定组织专家进行认定，由乡镇人民政府、街道办事处负责处置工作，消除安全隐患，恢复地貌。
-/

/- 报废农田机井认定和处置。县级人民政府依规组织专家认定，乡镇或者街道负责处置，消除安全隐患并恢复地貌。 -/
def meetsWellRetirementDuties
    (countyOrganizedExpertDetermination townOrStreetDisposed hazardsResolved terrainRestored :
      Bool) : Bool :=
  countyOrganizedExpertDetermination && townOrStreetDisposed && hazardsResolved && terrainRestored

theorem restoringTerrainRequired (hazardsResolved : Bool) :
    meetsWellRetirementDuties true true hazardsResolved false = false := by
  simp [meetsWellRetirementDuties]

example : meetsWellRetirementDuties true true true true = true := by decide
example : meetsWellRetirementDuties false true true true = false := by decide

/- 原文
第十三条　乡镇人民政府、街道办事处履行以下沟渠管护责任：
（一）建立健全沟渠管护机制和管护队伍，组织开展日常巡查，增加汛前巡查频次；
（二）组织实施田沟、路沟、村沟和干渠、支渠、斗渠、农渠等沟渠的清淤、疏浚、边坡加固等管护工作；
（三）组织实施沟渠配套的桥涵、水闸、提灌站等设施管护工作；
（四）督促指导村民委员会落实管护责任，协调跨行政村沟渠及其配套设施管护工作。
-/

/- 乡镇和街道的沟渠巡查责任。建立健全管护机制和队伍并组织日常巡查，汛前须增加巡查频次。 -/
def meetsDitchPatrolDuties
    (mechanism team routinePatrol : Bool) (routineFrequency preFloodFrequency : Nat) : Bool :=
  mechanism && team && routinePatrol && decide (routineFrequency < preFloodFrequency)

theorem unchangedPatrolFrequencyFails (frequency : Nat) :
    meetsDitchPatrolDuties true true true frequency frequency = false := by
  simp [meetsDitchPatrolDuties]

example : meetsDitchPatrolDuties true true true 2 3 = true := by decide
example : meetsDitchPatrolDuties true true true 3 2 = false := by decide
example : meetsDitchPatrolDuties true false true 2 3 = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市农田机井沟渠管护条例»

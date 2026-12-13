import Std

/- 《怀化市扬尘污染防治条例》
怀化市人民代表大会常务委员会 · 索引公布日 2026-08-25，施行日 2026-08-25
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市扬尘污染防治条例»

/- 原文
第八条　实行监理的建设工程，监理单位应当按照有关技术标准将扬尘污染防治纳入工程监理范围，对施工单位未按扬尘污染防治实施方案施工的，应当要求施工单位立即改正，并及时报告工程建设单位和有关主管部门。
-/

/- 实行监理的建设工程中施工偏离防尘实施方案。监理单位应要求立即改正，并及时报告建设单位和主管部门。 -/
def responseDuties (supervised deviates : Bool) : Bool × Bool × Bool :=
  let triggered := supervised && deviates
  (triggered, triggered, triggered)
theorem deviationTriggersAll : responseDuties true true = (true, true, true) := rfl
example : (responseDuties true true).2.2 = true := by decide
example : responseDuties true false = (false, false, false) := by decide

/- 原文
第二十五条　对违反扬尘污染防治法律法规受到处罚的企业事业单位及其负责人，相关主管部门应当将其违法信息录入市场主体信用信息公示系统。
-/

/- 企业事业单位及其负责人受扬尘污染防治违法处罚。相关主管部门应将该违法信息录入市场主体信用信息公示系统。 -/
def creditEntryDue (coveredSubject dustViolation penalizedForViolation : Bool) : Bool :=
  coveredSubject && dustViolation && penalizedForViolation
theorem unpenalizedNoEntry (coveredSubject dustViolation : Bool) :
    creditEntryDue coveredSubject dustViolation false = false := by
  cases coveredSubject <;> cases dustViolation <;> decide
example : creditEntryDue true true true = true := by decide
example : creditEntryDue true false true = false := by decide

end LocalLaw.«湖南省».«怀化市».«怀化市扬尘污染防治条例»


/- 《怀化市扬尘污染防治条例》
怀化市人民代表大会常务委员会 · 索引公布日 2026-08-25，施行日 2026-08-25
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市扬尘污染防治条例».Extra16

/- 原文
第十六条　公路管理机构应当按照技术规范和操作规程对公路进行养护保洁，并符合下列要求：
（一）公路两侧边沟排水通畅，路肩低于路面；
（二）破损路面及时修复，路面切割、破碎等作业采取相应防尘措施；
（三）采用人工洒水、清扫或者使用高压清扫车冲刷清扫，确保路面清洁。
-/

/- 公路养护保洁的管理职责及明示要求。公路管理机构应按技术规范和操作规程养护保洁，保证边沟畅通、路肩低于路面、及时修复破损、相关作业采取防尘措施，并按所列方式保持路面清洁 -/
structure RoadMaintenance where
  conformsToTechnicalStandards : Bool
  conformsToOperatingProcedures : Bool
  sideDitchesDrain : Bool
  shouldersBelowRoadSurface : Bool
  damageRepairedTimely : Bool
  relevantWorkHasDustControls : Bool
  manualWatering : Bool
  sweeping : Bool
  highPressureSweeperCleaning : Bool
  roadSurfaceClean : Bool

def compliesWithRoadMaintenanceRule (m : RoadMaintenance) : Prop :=
  (m.conformsToTechnicalStandards = true ∧ m.conformsToOperatingProcedures = true) ∧
  (m.sideDitchesDrain = true ∧ m.shouldersBelowRoadSurface = true) ∧
  (m.damageRepairedTimely = true ∧ m.relevantWorkHasDustControls = true) ∧
  (m.manualWatering = true ∨ m.sweeping = true ∨ m.highPressureSweeperCleaning = true) ∧
  m.roadSurfaceClean = true

theorem drainageAndShoulderAreRequired {m : RoadMaintenance}
    (h : compliesWithRoadMaintenanceRule m) :
    m.sideDitchesDrain = true ∧ m.shouldersBelowRoadSurface = true := h.2.1

example : compliesWithRoadMaintenanceRule
    ⟨true, true, true, true, true, true, false, false, true, true⟩ := by
  unfold compliesWithRoadMaintenanceRule
  decide
example : ¬ compliesWithRoadMaintenanceRule
    ⟨true, true, true, false, true, true, false, false, true, true⟩ := by
  unfold compliesWithRoadMaintenanceRule
  decide

end LocalLaw.«湖南省».«怀化市».«怀化市扬尘污染防治条例».Extra16

import Std

/- 《重庆市安全生产条例》
重庆市人民代表大会常务委员会 · 索引公布日 2024-03-28，施行日 2024-07-01
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee4bd34a45efe
-/

namespace LocalLaw.«重庆市».«本级».«重庆市安全生产条例»

/- 原文
第十一条　本市加强与其他省、自治区、直辖市的安全生产工作协作，强化重大安全风险联合管控、应急救援预案衔接与应急演练、协同处置与执法联动，服务国家重大发展战略，推动区域高质量发展。
-/

/- 跨省安全生产协作。加强重大风险联合管控、预案衔接和演练、应急处置和联合执法。 -/
def crossRegionalWorkSafety (interprovincialCooperation jointMajorRiskControls alignedResponsePlans jointExercises coordinatedResponse linkedEnforcement advancesDevelopmentStrategy : Bool) : Bool :=
  interprovincialCooperation && jointMajorRiskControls && alignedResponsePlans && jointExercises && coordinatedResponse && linkedEnforcement && advancesDevelopmentStrategy

theorem crossRegionalWorkSafetyIff (interprovincialCooperation jointMajorRiskControls alignedResponsePlans jointExercises coordinatedResponse linkedEnforcement advancesDevelopmentStrategy : Bool) :
    crossRegionalWorkSafety interprovincialCooperation jointMajorRiskControls alignedResponsePlans jointExercises coordinatedResponse linkedEnforcement advancesDevelopmentStrategy = true ↔ interprovincialCooperation = true ∧ jointMajorRiskControls = true ∧ alignedResponsePlans = true ∧ jointExercises = true ∧ coordinatedResponse = true ∧ linkedEnforcement = true ∧ advancesDevelopmentStrategy = true := by
  simp [crossRegionalWorkSafety, Bool.and_eq_true, and_assoc]

example : crossRegionalWorkSafety true true true true true true true = true := by decide
example : crossRegionalWorkSafety false true true true true true true = false := by decide
example : crossRegionalWorkSafety true false true true true true true = false := by decide
example : crossRegionalWorkSafety true true false true true true true = false := by decide
example : crossRegionalWorkSafety true true true false true true true = false := by decide
example : crossRegionalWorkSafety true true true true false true true = false := by decide
example : crossRegionalWorkSafety true true true true true false true = false := by decide
example : crossRegionalWorkSafety true true true true true true false = false := by decide

/- 原文
第四十条　生产经营单位的从业人员上岗前，应当对本岗位负责的设备、设施、作业场地、安全防护装置、物品堆放等进行岗位安全检查，确认安全后方可进行操作。
当次生产活动结束后，从业人员应当再次进行岗位安全检查，防止非生产时间发生事故。
-/

/- 岗位两次检查。操作前须检查并确认安全，生产活动结束后再次检查。 -/
def workstationSafetyChecks (preOperationInspection safetyConfirmedBeforeOperating postActivityInspection : Bool) : Bool :=
  preOperationInspection && safetyConfirmedBeforeOperating && postActivityInspection

theorem workstationSafetyChecksIff (preOperationInspection safetyConfirmedBeforeOperating postActivityInspection : Bool) :
    workstationSafetyChecks preOperationInspection safetyConfirmedBeforeOperating postActivityInspection = true ↔ preOperationInspection = true ∧ safetyConfirmedBeforeOperating = true ∧ postActivityInspection = true := by
  simp [workstationSafetyChecks, Bool.and_eq_true, and_assoc]

example : workstationSafetyChecks true true true = true := by decide
example : workstationSafetyChecks false true true = false := by decide
example : workstationSafetyChecks true false true = false := by decide
example : workstationSafetyChecks true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市安全生产条例»

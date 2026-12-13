import Std

/- 《中卫市清水河流域协同保护条例》
中卫市人民代表大会常务委员会 · 索引公布日 2025-10-09，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a2afb6a00bd
-/

namespace LocalLaw.«宁夏回族自治区».«中卫市».«中卫市清水河流域协同保护条例»

/- 原文
第七条　清水河流域保护坚持山水林田湖草沙一体化保护和修复，统筹上下游、干支流、左右岸生态保护，推进水土保持和污染防治综合治理，实施退耕还林（草）、水源涵养、林木抚育等生态治理措施，维护清水河流域生态功能稳定，改善生态环境质量。
-/

/- 流域生态保护的空间统筹范围。空间统筹覆盖上下游、干支流和左右岸三项。 -/
def coordinatesWatershedProtection
    (upperAndLowerReaches mainAndTributaryStreams bothBanks : Bool) : Bool :=
  upperAndLowerReaches && mainAndTributaryStreams && bothBanks

theorem coordinationRequiresBothBanks (reaches streams : Bool) :
    coordinatesWatershedProtection reaches streams false = false := by
  simp [coordinatesWatershedProtection]

example : coordinatesWatershedProtection true true true = true := by decide
example : coordinatesWatershedProtection true true false = false := by decide

/- 原文
第八条　清水河流域依法实行河长湖长制，各级河长、湖长分级分段组织领导本行政区域内河流、湖泊、水库的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复和执法监管等工作。
-/

/- 河长、湖长组织领导工作的属地及分级分段要求。以是否在本行政区域内、是否分级及是否分段为判断条件。 -/
def meetsRiverChiefAssignmentConditions
    (withinJurisdiction assignedByLevel assignedBySection : Bool) : Bool :=
  withinJurisdiction && assignedByLevel && assignedBySection

theorem riverChiefWorkRequiresLocalJurisdiction (byLevel bySection : Bool) :
    meetsRiverChiefAssignmentConditions false byLevel bySection = false := by
  simp [meetsRiverChiefAssignmentConditions]

example : meetsRiverChiefAssignmentConditions true true true = true := by decide
example : meetsRiverChiefAssignmentConditions false true true = false := by decide

/- 原文
第二十条　市、县（区）人民政府应当与吴忠市、固原市同级人民政府建立清水河流域水环境突发事件预警和协同处置机制，发生暴雨、洪水、严重或者持续干旱等自然灾害和水污染事件等突发情况时，应当协同采取应急预防和处置措施。
-/

/- 清水河流域突发情况发生后的协同措施义务。突发自然灾害、水污染事件或其他突发情况任一发生，即触发协同采取应急预防和处置措施的义务。 -/
def requiresJointEmergencyMeasures
    (naturalDisaster waterPollutionEvent otherEmergency : Bool) : Bool :=
  naturalDisaster || waterPollutionEvent || otherEmergency

theorem waterPollutionTriggersJointMeasures (disaster otherEmergency : Bool) :
    requiresJointEmergencyMeasures disaster true otherEmergency = true := by
  simp [requiresJointEmergencyMeasures]

example : requiresJointEmergencyMeasures false true false = true := by decide
example : requiresJointEmergencyMeasures false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«中卫市».«中卫市清水河流域协同保护条例»

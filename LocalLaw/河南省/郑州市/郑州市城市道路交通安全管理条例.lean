import Std

/- 《郑州市城市道路交通安全管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2022-01-01，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市城市道路交通安全管理条例»

/- 原文
第二条　在本市中心城区规划范围内的车辆驾驶人、行人、乘车人以及与城市道路交通活动有关的单位和个人，均应遵守本条例。
-/

/- 条例遵守主体。中心城区规划范围内的车辆驾驶人、行人、乘车人及与城市道路交通活动有关的单位和个人属于遵守主体。 -/
inductive TrafficParticipant where
  | driver | pedestrian | passenger | entity | individual

def mustComply (inPlanningArea : Bool) (participant : TrafficParticipant)
    (trafficRelated : Bool) : Bool :=
  inPlanningArea && (match participant with
    | .driver | .pedestrian | .passenger => true
    | .entity | .individual => trafficRelated)

theorem driverOutsidePlanningArea (related : Bool) :
    mustComply false .driver related = false := rfl

example : mustComply true .entity true = true := rfl
example : mustComply true .individual false = false := rfl

/- 原文
第五条　根据城市道路交通安全管理工作需要聘用的道路交通安全协管员，负责协助交通警察维护城市道路交通秩序，对城市道路交通安全违法行为进行劝阻。
道路交通安全协管员应当经市公安机关交通管理部门培训合格后，方能上岗。
-/

/- 协管职责与上岗条件。受聘协管员承担协助交警维护交通秩序和劝阻交通安全违法行为的职责，且上岗前须经市公安机关交通管理部门培训合格。 -/
inductive AssistantActivity where
  | assistPoliceWithOrder | dissuadeTrafficViolation | independentEnforcement

def allowedOnDuty (hired trainedByCityDepartment passed : Bool) : Bool :=
  hired && trainedByCityDepartment && passed

def assignedActivity (activity : AssistantActivity) : Bool :=
  match activity with
  | .assistPoliceWithOrder | .dissuadeTrafficViolation => true
  | .independentEnforcement => false

theorem qualificationRequiredForDuty (training : Bool) :
    allowedOnDuty true training false = false := by
  cases training <;> rfl

example : allowedOnDuty true true true = true := rfl
example : allowedOnDuty true false true = false := rfl
example : assignedActivity .dissuadeTrafficViolation = true := rfl
example : assignedActivity .independentEnforcement = false := rfl

/- 原文
第十八条　机动车信号灯和非机动车信号灯表示：
（一）绿灯亮时，准许车辆通行，但转弯的车辆不得妨碍被放行的直行车辆、行人通行；
（二）黄灯亮时，车辆应依次停在停止线以外，但已越过停止线的可以继续通行；
（三）红灯亮时，禁止车辆通行。
-/

/- 车辆信号灯通行规则。绿灯允许通行，但转弯不得妨碍放行的直行车辆或行人。黄灯未越线时依次停在停止线外，已越线可继续通行。红灯禁止通行。 -/
inductive Signal where
  | green | yellow | red

inductive SignalInstruction where
  | mayProceed | stopInOrderBeforeLine | mayNotProceed

def signalInstruction (signal : Signal) (crossedLine turning obstructsReleased : Bool) :
    SignalInstruction :=
  match signal with
  | .green => if turning && obstructsReleased then .mayNotProceed else .mayProceed
  | .yellow => if crossedLine then .mayProceed else .stopInOrderBeforeLine
  | .red => .mayNotProceed

theorem yellowAllowsContinuationAfterLine (turning obstructs : Bool) :
    signalInstruction .yellow true turning obstructs = .mayProceed := rfl

example : signalInstruction .yellow false false false = .stopInOrderBeforeLine := rfl
example : signalInstruction .green false true false = .mayProceed := rfl
example : signalInstruction .green false true true = .mayNotProceed := rfl
example : signalInstruction .red true false false = .mayNotProceed := rfl

end LocalLaw.«河南省».«郑州市».«郑州市城市道路交通安全管理条例»

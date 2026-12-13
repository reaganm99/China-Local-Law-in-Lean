import Std

/- 《济宁市电梯安全条例》
济宁市人民代表大会常务委员会 · 索引公布日 2022-12-21，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市电梯安全条例»

/- 原文
第二十九条　特种设备安全监督管理部门负责电梯安全运行监控服务平台的日常运转维护、数据管理，开展下列电梯应急处置工作：
（一）设置专用应急求助电话并保持畅通；
（二）受理电梯困人求助，迅速指挥调度开展应急救援；
（三）对电梯困人故障信息、应急处置和事故情况等及时进行分析研判。
-/

/- 电梯监控服务平台管理和应急处置职责。特种设备安全监督管理部门负责平台运维、数据管理、专线、求助受理与调度以及分析研判 -/
structure ElevatorPlatformDuties where
  dailyOperationsAndMaintenance : Bool
  dataManagement : Bool
  dedicatedHotlineAvailable : Bool
  trappedPassengerRequestsHandled : Bool
  rescuePromptlyCoordinated : Bool
  incidentsAndResponsePromptlyAnalyzed : Bool

def elevatorPlatformDutiesFulfilled (duties : ElevatorPlatformDuties) : Bool :=
  duties.dailyOperationsAndMaintenance && duties.dataManagement &&
    duties.dedicatedHotlineAvailable && duties.trappedPassengerRequestsHandled &&
    duties.rescuePromptlyCoordinated && duties.incidentsAndResponsePromptlyAnalyzed

theorem hotlineDoesNotReplaceHandlingRequests (duties : ElevatorPlatformDuties)
    (unhandled : duties.trappedPassengerRequestsHandled = false) :
    elevatorPlatformDutiesFulfilled duties = false := by
  simp [elevatorPlatformDutiesFulfilled, unhandled]

example : elevatorPlatformDutiesFulfilled ⟨true, true, true, true, true, true⟩ = true := by decide
example : elevatorPlatformDutiesFulfilled ⟨true, true, true, false, true, true⟩ = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市电梯安全条例»

import Std

/- 《济南市院前医疗急救条例》
济南市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
-/

namespace LocalLaw.«山东省».«济南市».«济南市院前医疗急救条例»

/- 原文
第七条　本市建立由市急救中心、急救网络医院、市急救中心附设的急救站、急救网络医院附设的急救站构成的院前医疗急救体系，并逐步建立陆地、空中、水上等多种形式相结合的立体化救护网络。
-/

/- 组织构成。院前急救体系包括中心、网络医院及双方附设急救站，并逐步建立立体网络。 -/
def emergencyNetwork7 (cityCenter networkHospital centerStation hospitalStation : Bool) : Bool := cityCenter && networkHospital && centerStation && hospitalStation
theorem emergencyNetwork7Positive : emergencyNetwork7 true true true true = true := rfl
example : emergencyNetwork7 true true true true = true := rfl
example : emergencyNetwork7 true true false true = false := rfl

/- 原文
第二十二条　任何个人不得实施恶意拨打"120"号码、谎报呼救信息等非法占用"120"线路资源的行为。
-/

/- 全文。任何个人不得恶意拨打、谎报或其他非法占用120线路。 -/
def unlawfulEmergencyCall22 (individual line120 maliciousCall falseEmergency otherIllegalOccupancy : Bool) : Bool := individual && line120 && (maliciousCall || falseEmergency || otherIllegalOccupancy)
theorem unlawfulEmergencyCall22Positive : unlawfulEmergencyCall22 true true false true false = true := rfl
example : unlawfulEmergencyCall22 true true false true false = true := rfl
example : unlawfulEmergencyCall22 true false true false false = false := rfl

/- 原文
第三十条　院前医疗急救人员在急救过程中发现患者存在危害自身或者他人人身安全情形的，应当立即报警，请求公安机关依法处置并协助运送患者。 
-/

/- 报警程序。急救人员发现人身危险时应立即报警，请求公安处置并协助运送。 -/
def mustRequestPolice30 (preHospitalWorker duringRescue patientEndangersSelf patientEndangersOther : Bool) : Bool := preHospitalWorker && duringRescue && (patientEndangersSelf || patientEndangersOther)
theorem mustRequestPolice30Positive : mustRequestPolice30 true true false true = true := rfl
example : mustRequestPolice30 true true false true = true := rfl
example : mustRequestPolice30 true false true false = false := rfl

/- 原文
第三十六条　在确保交通安全的前提下，执行院前医疗急救任务的急救车在行驶过程中不受行驶路线、行驶方向、行驶速度和信号灯的限制，可以在禁停路段临时停放，可以使用高速公路应急车道、消防通道、公交车专用道。
-/

/- 全文。执行急救任务且确保交通安全的急救车享有通行限制例外、临时停放及专用通道权限。 -/
def ambulanceTrafficPriority36 (ambulance performingPreHospitalTask trafficSafe roadwayUse : Bool) : Bool := ambulance && performingPreHospitalTask && trafficSafe && roadwayUse
theorem ambulanceTrafficPriority36Positive : ambulanceTrafficPriority36 true true true true = true := rfl
example : ambulanceTrafficPriority36 true true true true = true := rfl
example : ambulanceTrafficPriority36 true true false true = false := rfl

/- 原文
第三十七条　急救车执行急救任务时，其他车辆和行人应当让行，不得阻碍急救车通行。其他车辆和行人有条件让行而拒不让行的，院前医疗急救人员可以将车辆或者行人阻碍急救车通行的情形通过视频记录固定证据，经公安交通管理部门核实后，依法进行处罚；因让行或者主动参与救护患者导致违反交通规则的，向公安交通管理部门说明情况，经核实后，可免予行政处罚。 
-/

/- 行政程序。急救任务中其他车及行人须让行；拒不让行处罚和因让行救护免罚须经核实。 -/
def mustYieldAmbulance37 (emergencyTask otherVehicle pedestrian : Bool) : Bool := emergencyTask && (otherVehicle || pedestrian)
theorem mustYieldAmbulance37Positive : mustYieldAmbulance37 true false true = true := rfl
example : mustYieldAmbulance37 true false true = true := rfl
example : mustYieldAmbulance37 false true true = false := rfl
def refusalPenalty37 (canYield refuses policeVerified : Bool) : Bool := canYield && refuses && policeVerified
def possibleExemption37 (yielded aidedRescue trafficViolation explained verified : Bool) : Bool :=
  (yielded || aidedRescue) && trafficViolation && explained && verified
example : refusalPenalty37 true true true = true := rfl
example : refusalPenalty37 true true false = false := rfl
example : possibleExemption37 false true true true true = true := rfl
example : possibleExemption37 false true true false true = false := rfl

end LocalLaw.«山东省».«济南市».«济南市院前医疗急救条例»

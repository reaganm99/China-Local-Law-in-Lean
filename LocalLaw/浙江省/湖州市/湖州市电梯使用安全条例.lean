import Std

/- 《湖州市电梯使用安全条例》
湖州市人民代表大会常务委员会 · 索引公布日 2018-04-01，施行日 2018-04-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市电梯使用安全条例»

/- 原文
第十条　本市行政区域内的乘客电梯轿厢内应当实现公共移动通信网络信号覆盖。
新安装的乘客电梯，建设单位应当配置具有安全管理运行参数采集和网络远程传输等功能的智能化装置。公众聚集场所、住宅小区新安装的乘客电梯还应当配置视频监控设施。
本条例施行前，已投入使用的乘客电梯，没有安装运行管理智能化装置或者视频监控设施的，在重大修理或者改造时，电梯管理责任人应当按照第二款规定予以加装。
-/

/- 本市行政区域内新安装乘客电梯的前两项要求。将第一款轿厢公共移动通信网络覆盖要求和第二款新装电梯智能化装置配置要求分别表示。 -/
def cabinCoverageRequired (inCity passenger : Bool) : Bool :=
  inCity && passenger

def smartDeviceRequired (inCity passenger newlyInstalled : Bool) : Bool :=
  inCity && passenger && newlyInstalled

theorem newPassengerElevatorTriggersCoverageAndDevice :
    (cabinCoverageRequired true true && smartDeviceRequired true true true) = true := by
  decide

example : cabinCoverageRequired true true = true := by decide
example : smartDeviceRequired true true false = false := by decide
example : cabinCoverageRequired false true = false := by decide

/- 原文
第二十二条　特种设备安全监督管理部门应当建立电梯分类监管制度，对下列电梯重点实施安全监督检查：
（一）公众聚集场所的电梯；
（二）超高层建筑的电梯；
（三）故障频率高的电梯；
（四）使用年限超过十五年的电梯；
（五）法律、法规规定需要重点实施安全监督检查的其他电梯。
-/

/- 电梯重点监督检查对象。五项法定情形任一成立，即属于重点监督检查对象；使用年限是否超过十五年作为独立输入。 -/
def priorityInspection (publicVenue superHighRise frequentFaults
    overFifteenYears otherwiseRequiredByLaw : Bool) : Bool :=
  publicVenue || superHighRise || frequentFaults || overFifteenYears ||
    otherwiseRequiredByLaw

theorem ageAloneTriggersPriorityInspection :
    priorityInspection false false false true false = true := by decide

example : priorityInspection false false false false true = true := by decide
example : priorityInspection false false false false false = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市电梯使用安全条例»

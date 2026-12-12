import Std

/- 《金华市电梯安全条例》
金华市人民代表大会常务委员会 · 索引公布日 2017-10-25，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
-/

namespace LocalLaw.«浙江省».«金华市».«金华市电梯安全条例»

/- 原文
第十一条　推行电梯安全管理智能化系统建设，逐步纳入智慧城市建设范围。
新安装的乘客电梯，应当配置具有安全管理运行参数采集和网络远程传输等功能的智能化装置，公众聚集场所和住宅小区使用的乘客电梯还应当配备视频监控设施。
本条例实施前已投入使用的乘客电梯，没有安装运行管理智能化装置或者视频监控设施的，应当在改造或者重大修理时予以安装。
-/

/- 第二款的新增乘客电梯配置义务。新安装的乘客电梯须配置智能化装置，在公众聚集场所或住宅小区使用的还须配备视频监控设施 -/
def requiredNewLiftEquipment (newPassengerLift publicGatheringPlace residentialComplex : Bool) :
    Bool × Bool :=
  (newPassengerLift, newPassengerLift && (publicGatheringPlace || residentialComplex))

theorem newPassengerLiftInListedLocationNeedsBoth (publicGatheringPlace residentialComplex : Bool)
    (listed : (publicGatheringPlace || residentialComplex) = true) :
    requiredNewLiftEquipment true publicGatheringPlace residentialComplex = (true, true) := by
  change (true, publicGatheringPlace || residentialComplex) = (true, true)
  rw [listed]

example : requiredNewLiftEquipment true false true = (true, true) := by decide
example : requiredNewLiftEquipment true false false = (true, false) := by decide
example : requiredNewLiftEquipment false true false = (false, false) := by decide

/- 原文
第十二条　电梯管理责任人按照下列规定确定：
（一）电梯安装后，建设单位尚未将其移交给电梯所有权人的，建设单位为电梯管理责任人；
（二）委托物业服务企业或者其他管理人的，受委托的物业服务企业或者其他管理人为电梯管理责任人；
（三）自行管理的，所有权人为电梯管理责任人；电梯属于共有的，共有人可以协商确定电梯管理责任人；
（四）以出租、出借或者其他方式转移配有电梯的场所使用权的，电梯实际使用者为电梯管理责任人；当事人另有约定的除外。
按照前款规定仍然无法确定电梯管理责任人的，由所在地乡（镇）人民政府、街道办事处会同当地特种设备安全监督管理、住房和城乡建设、安全监督管理等部门，协调确定电梯管理责任人。
未确定管理责任人的电梯，不得投入使用；已经投入使用的，应当暂停使用。
-/

/- 第三款的未确定管理责任人后果。管理责任人未确定时，尚未投入使用的不得投入，已经投入使用的应当暂停 -/
inductive UnassignedLiftUseRestriction where
  | prohibitStart
  | suspendUse
  deriving DecidableEq

def unassignedLiftUseRestriction (managerDetermined alreadyInUse : Bool) :
    Option UnassignedLiftUseRestriction :=
  if managerDetermined then none
  else if alreadyInUse then some .suspendUse
  else some .prohibitStart

theorem unassignedLiftAlreadyInUseMustPause (managerDetermined : Bool)
    (unassigned : managerDetermined = false) :
    unassignedLiftUseRestriction managerDetermined true = some .suspendUse := by
  simp [unassignedLiftUseRestriction, unassigned]

example : unassignedLiftUseRestriction false true = some .suspendUse := by decide
example : unassignedLiftUseRestriction false false = some .prohibitStart := by decide
example : unassignedLiftUseRestriction true true = none := by decide

end LocalLaw.«浙江省».«金华市».«金华市电梯安全条例»

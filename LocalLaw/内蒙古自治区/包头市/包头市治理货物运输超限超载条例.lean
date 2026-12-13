import Std

/- 《包头市治理货物运输超限超载条例》
包头市人民代表大会常务委员会 · 索引公布日 2024-12-09，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193fd73aa080350
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市治理货物运输超限超载条例»

/- 原文
第十六条　市和旗县区人民政府交通运输主管部门应当通过进驻或者巡查等方式，对重点货物装载源头单位实施监督管理；监督管理可以联合其他负有安全生产监督管理职责的部门实施。
-/

/- 重点货物装载源头单位监督管理。市和旗县区交通运输主管部门应监督重点单位，可联合负有安全生产监督管理职责的部门 -/
inductive OversightMethod where
  | onsite | inspection | other

def namedOversight (keyUnit : Bool) (method : OversightMethod)
    (joint partnerHasSafetyDuty : Bool) : Bool :=
  keyUnit && (match method with | .onsite | .inspection => true | .other => false)
    && (!joint || partnerHasSafetyDuty)

theorem inspectionMayBeIndependent (partnerHasSafetyDuty : Bool) :
    namedOversight true .inspection false partnerHasSafetyDuty = true := rfl

example : namedOversight true .onsite true true = true := by decide
example : namedOversight true .inspection true false = false := by decide

/- 原文
第二十四条　市和旗县区人民政府交通运输主管部门可以在货物运输主要通道、重要桥梁入口、普通公路、农村牧区公路等重点路段和节点设置路面动态检测技术监控设备，对货物运输车辆进行超限超载运输检测，并将货物运输车辆检测信息实时传输至治理货物运输超限超载信息平台。
-/

/- 货物运输车辆路面动态检测。可在重点路段节点设置设备，车辆检测信息须实时传输至治理信息平台 -/
def transmissionCompliant (detected realTime toGovernancePlatform : Bool) : Bool :=
  !detected || (realTime && toGovernancePlatform)

theorem detectedInformationRequiresRealTimePlatform (realTime platform : Bool) :
    transmissionCompliant true realTime platform = (realTime && platform) := rfl

example : transmissionCompliant true true true = true := by decide
example : transmissionCompliant true true false = false := by decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市治理货物运输超限超载条例»

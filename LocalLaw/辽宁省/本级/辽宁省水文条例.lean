import Std

/- 《辽宁省水文条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2020-04-01，施行日 2020-04-01
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省水文条例»

/- 原文
第二十四条　禁止在水文监测环境保护范围内从事下列活动：
（一）种植高秆作物、堆放物料、修建建筑物、停靠船只；
（二）取土、挖砂、采石、淘金、爆破和倾倒废弃物；
（三）在监测断面取水、排污或者在过河设备、气象观测场、监测断面的上空架设线路；
（四）埋设管线、设置障碍物或者渔具、锚锭、锚链以及在水尺（桩）上拴系牲畜;
（五）网箱养殖、水生植物种植、烧荒、烧窑、熏肥;
（六）其他对水文监测有影响的活动。
-/

/- 第一项。在水文监测环境保护范围内，种植高秆作物、堆放物料、修建建筑物和停靠船只均属第一项所列禁止活动。 -/
structure ProtectedAreaActivity where
  insideProtectedArea : Prop
  plantsTallCrops : Prop
  stacksMaterials : Prop
  constructsBuilding : Prop
  berthsVessel : Prop

def prohibitedUnderFirstItem (activity : ProtectedAreaActivity) : Prop :=
  activity.insideProtectedArea ∧ (activity.plantsTallCrops ∨ activity.stacksMaterials ∨
    activity.constructsBuilding ∨ activity.berthsVessel)

theorem listedActivityProhibitedInProtectedArea (activity : ProtectedAreaActivity)
    (inside : activity.insideProtectedArea) :
    prohibitedUnderFirstItem activity ↔
      activity.plantsTallCrops ∨ activity.stacksMaterials ∨
        activity.constructsBuilding ∨ activity.berthsVessel :=
  ⟨fun violation => violation.2, fun listed => ⟨inside, listed⟩⟩

example : prohibitedUnderFirstItem ⟨True, False, False, False, True⟩ :=
  ⟨trivial, Or.inr (Or.inr (Or.inr trivial))⟩
example : ¬ prohibitedUnderFirstItem ⟨False, True, False, False, False⟩ :=
  fun violation => violation.1

/- 原文
第二十六条　在通航河道中或者桥上进行水文监测作业时，应当依法设置警示标志，过往船只、车辆应当减速通行或者避让。交通运输、海事、应急管理、公安部门应当予以协助。
水文监测专用车辆、船只应当设置统一标志。
-/

/- 第一款过往船只、车辆的通行要求。在通航河道中或者桥上进行水文监测作业时，过往船只、车辆应减速通行或者避让。 -/
structure MonitoringTraffic where
  monitoringInNavigableChannel : Prop
  monitoringOnBridge : Prop
  passingVessel : Prop
  passingVehicle : Prop
  passesAtReducedSpeed : Prop
  givesWay : Prop

def violatesMonitoringTrafficDuty (traffic : MonitoringTraffic) : Prop :=
  (traffic.monitoringInNavigableChannel ∨ traffic.monitoringOnBridge) ∧
  (traffic.passingVessel ∨ traffic.passingVehicle) ∧
  ¬ (traffic.passesAtReducedSpeed ∨ traffic.givesWay)

theorem passingTrafficMustSlowOrGiveWay (traffic : MonitoringTraffic)
    (monitoring : traffic.monitoringInNavigableChannel ∨ traffic.monitoringOnBridge)
    (passing : traffic.passingVessel ∨ traffic.passingVehicle) :
    violatesMonitoringTrafficDuty traffic ↔
      ¬ traffic.passesAtReducedSpeed ∧ ¬ traffic.givesWay :=
  ⟨fun violation => ⟨fun slow => violation.2.2 (Or.inl slow),
    fun yields => violation.2.2 (Or.inr yields)⟩,
   fun missing => ⟨monitoring, passing, fun response => response.elim missing.1 missing.2⟩⟩

example : violatesMonitoringTrafficDuty ⟨False, True, False, True, False, False⟩ :=
  ⟨Or.inr trivial, Or.inr trivial, fun response => response.elim id id⟩
example : ¬ violatesMonitoringTrafficDuty ⟨True, False, True, False, False, True⟩ :=
  fun violation => violation.2.2 (Or.inr trivial)

end LocalLaw.«辽宁省».«本级».«辽宁省水文条例»

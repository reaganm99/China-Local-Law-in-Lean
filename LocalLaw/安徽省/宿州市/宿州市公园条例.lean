import Std

/- 《宿州市公园条例》
宿州市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
-/

namespace LocalLaw.«安徽省».«宿州市».«宿州市公园条例»

/- 原文
第二十九条　除下列车辆外，禁止车辆进入公园内停车场以外的区域：
（一）老、幼、病、残者专用的非机动车；
（二）公园内专用观光车辆；
（三）水、电、通信等为公园施工、养护、抢修等作业车辆；
（四）公安、消防、救护、抢险等执行公务的车辆。
设有自行车道的公园，应当允许未安装动力装置的自行车进入。
允许进入公园的车辆，应当按照公园管理单位规定的路线和速度行驶，在指定的地点熄火停放，执行紧急任务的公务车辆除外。
-/

/- 设有自行车道的公园内，无动力自行车进入。设有自行车道的公园应当允许未安装动力装置的自行车进入。 -/
def BicycleAdmissionRequired (bikeLane powerDevice : Bool) : Prop :=
  bikeLane = true ∧ powerDevice = false

theorem unpowered_bicycle_admitted_with_bike_lane
    (bikeLane powerDevice : Bool) (hl : bikeLane = true) (hp : powerDevice = false) :
    BicycleAdmissionRequired bikeLane powerDevice :=
  ⟨hl, hp⟩

example : BicycleAdmissionRequired true false := by
  unfold BicycleAdmissionRequired
  decide

example : ¬ BicycleAdmissionRequired true true := by
  unfold BicycleAdmissionRequired
  decide

end LocalLaw.«安徽省».«宿州市».«宿州市公园条例»

import Std

/- 《衢州市城市市容和环境卫生管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2026-11-02，施行日 2026-11-02
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215b03f291fbe
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市城市市容和环境卫生管理条例»

/- 原文
第十六条　在城市道路公共停车泊位连续停放三十日以上且影响市容环境卫生的废、旧车辆，公安机关交通管理部门或者综合行政执法部门可以按照法定职权责令车辆所有人、管理人在十日内移离；拒不移离或者无法通知到车辆所有人、管理人的，将车辆移至有关部门指定的地点停放，并告知车辆所有人、管理人申领。
-/

/- 第十六条责令移离。废旧车辆在城市道路公共停车泊位连续停放三十日以上且影响市容环境卫生时，有职权的部门可责令十日内移离 -/
def vehicleRemovalOrderAvailable (abandonedOrOld cityRoadPublicSpace harmsSanitation competent : Bool)
    (daysParked : Nat) : Bool :=
  abandonedOrOld && cityRoadPublicSpace && harmsSanitation && competent && decide (30 ≤ daysParked)

def vehicleRemovalOrderDays : Nat := 10

theorem abandonedVehicleThreshold (days : Nat) :
    vehicleRemovalOrderAvailable true true true true days = true ↔ 30 ≤ days := by
  simp [vehicleRemovalOrderAvailable]

example : vehicleRemovalOrderAvailable true true true true 30 = true ∧
    vehicleRemovalOrderDays = 10 := by decide
example : vehicleRemovalOrderAvailable true true true true 29 = false ∧
    vehicleRemovalOrderAvailable true true false true 30 = false := by decide

/- 原文
第二十七条　因维修、装饰、拆除房屋等产生建筑垃圾和废弃的家具、电器等大件垃圾，应当堆放到物业服务人或者居（村）民委员会指定的地点。
-/

/- 第二十七条指定堆放地点。维修、装饰、拆除房屋等产生的建筑垃圾和大件垃圾，应堆放在物业服务人或居（村）民委员会指定的地点 -/
def meetsWasteLocationRequirement (coveredWaste designatedByProperty designatedByCommittee : Bool) : Bool :=
  !coveredWaste || designatedByProperty || designatedByCommittee

theorem wasteLocationEitherDesignation (property committee : Bool) :
    meetsWasteLocationRequirement true property committee = true ↔
      property = true ∨ committee = true := by
  simp [meetsWasteLocationRequirement]

example : meetsWasteLocationRequirement true false true = true := by decide
example : meetsWasteLocationRequirement true false false = false := by decide

end LocalLaw.«浙江省».«衢州市».«衢州市城市市容和环境卫生管理条例»

import Std

/- 《怀化市促进快递业发展若干规定》
怀化市人民代表大会常务委员会 · 索引公布日 2024-06-13，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff808181907350630190820c7eee3fb3
-/

namespace LocalLaw.«湖南省».«怀化市».«怀化市促进快递业发展若干规定»

/- 原文
第五条　市、县（市、区）公安机关交通管理部门和城市管理主管部门应当会同快递业主管部门，在城市道路划定快递服务车辆临时停靠点，设置醒目标识，临时停靠时间不得超过三十分钟。
-/

/- 临时停靠时间。城市道路上划定的快递服务车辆临时停靠点适用三十分钟上限。 -/
def withinStopLimit (minutes : Nat) : Bool :=
  minutes ≤ 30

theorem thirtyMinutesWithinLimit : withinStopLimit 30 = true := rfl

example : withinStopLimit 29 = true := rfl
example : withinStopLimit 31 = false := rfl

end LocalLaw.«湖南省».«怀化市».«怀化市促进快递业发展若干规定»

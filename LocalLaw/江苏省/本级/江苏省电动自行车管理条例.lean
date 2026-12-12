import Std

/-
《江苏省电动自行车管理条例》 · 2020年5月15日通过，2020年7月1日起施行
https://www.jsrd.gov.cn/qwfb/sjfg/202005/t20200515_1221158.shtml
-/

namespace LocalLaw.«江苏省».«电动自行车»

/- 原文 · 第二十条
第二十条　电动自行车有下列情形之一的，不得上道路行驶：
（一）使用满十年；
（二）违反本条例拼装、改装或者加装；
（三）制动、鸣号、灯光及夜间反光装置等安全设备性能不符合安全要求。
-/

/- 第二十条。假定属于条例所指电动自行车，使用年限为已经过的完整年数。
altered 指违反本条例拼装、改装或加装，safe 表示安全设备性能达标。
使用起点和性能认定由外部提供。排除本条禁令不代表满足所有上路条件。 -/
def vehicleBan (years : Nat) (altered safe : Prop) : Prop :=
  10 ≤ years ∨ altered ∨ ¬ safe

theorem noVehicleBan (years : Nat) (altered safe : Prop) :
    ¬ vehicleBan years altered safe ↔ years < 10 ∧ ¬ altered ∧ safe := by
  classical
  simp [vehicleBan]

example : vehicleBan 10 False True := Or.inl (by decide)
example : vehicleBan 9 False False := Or.inr (Or.inr id)

/- 原文 · 第二十一条
第二十一条　在道路上驾驶电动自行车应当年满十六周岁。
成年人驾驶电动自行车只能搭载一名十六周岁以下的未成年人，搭载六周岁以下未成年人的应当使用安全座椅。
十六周岁以上未成年人驾驶电动自行车不得搭载人员。
驾驶电动自行车载物的，应当遵守法律、法规的规定。
-/

/- 第二十一条第一、三款。只考察已确认为未成年人的驾驶人，年龄按周岁，
passengers 是驾驶人之外的乘客总数。成年人载人及载物规则另行判断。 -/
def driverAge (age : Nat) : Prop := 16 ≤ age

def minorPassengerRule (age passengers : Nat) : Prop :=
  16 ≤ age → passengers = 0

theorem minorAlone (age passengers : Nat) :
    (driverAge age ∧ minorPassengerRule age passengers) ↔ 16 ≤ age ∧ passengers = 0 := by
  unfold driverAge minorPassengerRule
  omega

example : driverAge 16 ∧ ¬ minorPassengerRule 16 1 := by
  simp [driverAge, minorPassengerRule]

end LocalLaw.«江苏省».«电动自行车»

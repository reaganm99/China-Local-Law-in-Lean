import Std

/- 《内蒙古自治区额济纳胡杨林保护条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-06-11，施行日 2020-09-01
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174d7ea589a1061
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区额济纳胡杨林保护条例»

/- 原文
第三十八条　进入胡杨林游览区的车辆等交通工具，应当按照规定的线路行驶，在规定的地点停泊。
-/

/- 进入胡杨林游览区的交通工具。车辆应沿规定路线行驶并在规定地点停泊 -/
def compliesWithTouringRules (usesDesignatedRoute parksAtDesignatedPlace : Bool) : Bool :=
  usesDesignatedRoute && parksAtDesignatedPlace

theorem incorrectParkingFails (route : Bool) :
    compliesWithTouringRules route false = false := by
  cases route <;> decide

example : compliesWithTouringRules true true = true := by decide
example : compliesWithTouringRules false true = false := by decide

/- 原文
第四十条　违反本条例规定，损毁胡杨树根、树桩，过度修枝的，依法赔偿损失，由额济纳旗人民政府林业主管部门责令停止违法行为，补种毁坏株数一倍至三倍的树木，可以处毁坏林木价值一倍至五倍的罚款；拒不补种树木或者补种不符合国家有关规定的，依照《中华人民共和国森林法》有关规定执行。
-/

/- 损毁树根、树桩或过度修枝后的补种数量。补种树木为毁坏株数的一至三倍 -/
def replacementCountAllowed (destroyed replanted : Nat) : Prop :=
  destroyed ≤ replanted ∧ replanted ≤ 3 * destroyed

theorem replacementAtLeastDamage (destroyed replanted : Nat)
    (h : replacementCountAllowed destroyed replanted) : destroyed ≤ replanted :=
  h.1

example : replacementCountAllowed 3 9 := by
  unfold replacementCountAllowed
  decide
example : ¬ replacementCountAllowed 3 10 := by
  unfold replacementCountAllowed
  decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区额济纳胡杨林保护条例»

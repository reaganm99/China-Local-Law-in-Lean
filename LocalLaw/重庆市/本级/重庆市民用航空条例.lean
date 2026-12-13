import Std

/- 《重庆市民用航空条例》
重庆市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6d5f1ea1f26
-/

namespace LocalLaw.«重庆市».«本级».«重庆市民用航空条例»

/- 原文
第三十九条　禁止在距离航路两侧边界各三十公里以内的区域内从事下列活动：
（一）修建对空射击的靶场；
（二）修建影响飞行安全的建（构）筑物或者设施；
（三）其他可能影响飞行安全的活动。
-/

/- 航路两侧安全行政范围。距离航路任一侧边界三十公里以内，禁设影响飞行安全的建构筑物及其他可能影响飞行安全的活动。以米为单位核对区域条件。 -/
def civilFlightSafetyRestriction (distanceFromRouteBoundary : Nat) (coveredHazard : Bool) : Bool :=
  decide (distanceFromRouteBoundary ≤ 30000) && coveredHazard
theorem civilFlightProtectionBoundary :
    civilFlightSafetyRestriction 30000 true = true ∧ civilFlightSafetyRestriction 30001 true = false := by decide
example : civilFlightSafetyRestriction 29999 true = true := by decide
example : civilFlightSafetyRestriction 29999 false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市民用航空条例»

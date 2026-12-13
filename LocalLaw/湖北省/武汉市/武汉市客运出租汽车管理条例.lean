import Std

/- 《武汉市客运出租汽车管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2025-06-23，施行日 2025-06-23
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市客运出租汽车管理条例»

/- 原文
第二十二条　网约车行驶里程达到六十万千米或者使用年限达到八年时，退出营运。
-/

/- 网约车退出营运阈值。达到六十万千米或八年时退出营运 -/
def rideHailOperationMustEnd (rideHailingVehicle : Bool) (kilometers years : Nat) : Bool :=
  rideHailingVehicle && decide (600000 ≤ kilometers ∨ 8 ≤ years)

theorem rideHailExitBoundaries :
    rideHailOperationMustEnd true 600000 7 = true ∧
    rideHailOperationMustEnd true 599999 8 = true ∧
    rideHailOperationMustEnd true 599999 7 = false := by decide

example : rideHailOperationMustEnd true 0 8 = true := by decide
example : rideHailOperationMustEnd false 600000 8 = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市客运出租汽车管理条例»

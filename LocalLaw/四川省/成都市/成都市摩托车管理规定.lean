import Std

/- 《成都市摩托车管理规定》
成都市人民代表大会常务委员会 · 索引公布日 2018-10-11，施行日 2018-10-11
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2762394002
-/

namespace LocalLaw.«四川省».«成都市».«成都市摩托车管理规定»

/- 原文
第三条　本规定所称摩托车包括燃油、电力或者以其他动力装置驱动的两轮摩托车、三轮摩托车以及两轮轻便摩托车、三轮轻便摩托车。
-/

/- 摩托车定义。两轮、三轮摩托车及轻便摩托车均属于定义，适用燃油、电力及其他动力装置。 -/
inductive VehicleDrive where
  | fuel | electric | otherPowerDevice | unpowered
inductive VehicleKind where
  | motorcycle | moped | other
def regulatedMotorcycle (drive : VehicleDrive) (kind : VehicleKind) (wheels : Nat) : Bool :=
  match drive, kind with
  | .unpowered, _ | _, .other => false
  | _, _ => decide (wheels = 2 ∨ wheels = 3)
theorem electricThreeWheelMopedCovered :
    regulatedMotorcycle .electric .moped 3 = true := by decide
example : regulatedMotorcycle .otherPowerDevice .motorcycle 2 = true := by decide
example : regulatedMotorcycle .fuel .motorcycle 4 = false := by decide

end LocalLaw.«四川省».«成都市».«成都市摩托车管理规定»

import Std

/- 《淄博市电梯安全条例》
淄博市人民代表大会常务委员会 · 索引公布日 2021-12-10，施行日 2021-12-10
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0e1b77d72ddd
-/

namespace LocalLaw.«山东省».«淄博市».«淄博市电梯安全条例»

/- 原文
第二十五条　电梯所有权人应当承担电梯运行、维护保养、检验检测、修理、改造、更新等所需的费用，另有约定的除外。
-/

/- 电梯相关费用承担。所有权人默认承担电梯运行、维护保养、检验检测、修理、改造和更新费用，另有约定的除外。 -/
inductive ElevatorCost where
  | operation | maintenance | inspection | repair | retrofit | renewal | other

def ownerPaysByDefault (cost : ElevatorCost) (differentAgreement : Bool) : Bool :=
  match cost with
  | .operation | .maintenance | .inspection | .repair | .retrofit | .renewal =>
      !differentAgreement
  | .other => false

theorem listedCostsDefaultToOwner (cost : ElevatorCost) (listed : cost ≠ .other) :
    ownerPaysByDefault cost false = true := by
  cases cost <;> simp_all [ownerPaysByDefault]

example : ownerPaysByDefault .renewal false = true := rfl
example : ownerPaysByDefault .inspection true = false := rfl

end LocalLaw.«山东省».«淄博市».«淄博市电梯安全条例»

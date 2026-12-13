import Std

/- 《滨州市电梯安全管理条例》
滨州市人民代表大会常务委员会 · 索引公布日 2020-11-30，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b29e4bc13273
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市电梯安全管理条例»

/- 原文
第七条　鼓励电梯所有权人或者使用管理单位、维护保养单位等参加与电梯安全相关的保险。
-/

/- 电梯安全保险。条文明示鼓励三类主体参加电梯安全相关保险，开放列举。 -/
inductive InsuranceActor where
  | owner | manager | maintainer | other
def expresslyEncouraged : InsuranceActor → Bool → Bool
  | .owner, related | .manager, related | .maintainer, related => related
  | .other, _ => false
theorem maintainerInsuranceEncouraged : expresslyEncouraged .maintainer true = true := rfl
example : expresslyEncouraged .owner true = true := rfl
example : expresslyEncouraged .manager false = false := rfl

/- 原文
第十一条　电梯轿厢装修不得使用易燃、易碎、有毒、有害等材料，装修重量应当符合安全技术规范规定的标准。
-/

/- 电梯轿厢装修。材料符合禁止性要求且重量符合安全技术规范才符合本条两项要求。 -/
def cabinDecorationComplies (prohibitedMaterial weightComplies : Bool) : Bool :=
  !prohibitedMaterial && weightComplies
theorem prohibitedMaterialFails (weightComplies : Bool) :
    cabinDecorationComplies true weightComplies = false := rfl
example : cabinDecorationComplies false true = true := rfl
example : cabinDecorationComplies false false = false := rfl

/- 原文
第三十六条　本条例所称电梯的生产，包括电梯的制造、安装、改造、修理。
-/

/- 电梯生产定义。电梯生产包括制造、安装、改造与修理。 -/
inductive ElevatorActivity where
  | manufacture | install | alter | repair | maintain
def elevatorProduction : ElevatorActivity → Bool
  | .manufacture | .install | .alter | .repair => true
  | .maintain => false
theorem installationAndRepairCount :
    elevatorProduction .install = true ∧ elevatorProduction .repair = true := ⟨rfl, rfl⟩
example : elevatorProduction .manufacture = true := rfl
example : elevatorProduction .maintain = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市电梯安全管理条例»

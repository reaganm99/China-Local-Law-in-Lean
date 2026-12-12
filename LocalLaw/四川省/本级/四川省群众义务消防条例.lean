import Std

/- 《四川省群众义务消防条例》
四川省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161288450803c7a
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288450803c7a
-/

namespace LocalLaw.«四川省».«本级».«四川省群众义务消防条例»

/- 原文
第六条　一个单位的义务消防队队员在三十人以下的，可成立小队，三十人至五十人的成立中队，两个中队以上的成立大队。义务消防队建立学习、训练制度。
-/

/- 第一句中的大队编组人数条件。一个单位的义务消防队已有两个或更多中队的，应成立大队。 -/
def brigadeFormationRequired (squadronCount : Nat) : Prop :=
  2 ≤ squadronCount

theorem twoOrMoreSquadronsRequireBrigade (additionalSquadrons : Nat) :
    brigadeFormationRequired (2 + additionalSquadrons) := by
  unfold brigadeFormationRequired
  exact Nat.le_add_right 2 additionalSquadrons

example : brigadeFormationRequired 2 := by unfold brigadeFormationRequired; decide
example : ¬ brigadeFormationRequired 1 := by unfold brigadeFormationRequired; decide

/- 原文
第十三条　义务消防队的车（泵）以及其他消防器材、设备，除抢险救灾外，不得用于与消防工作无关的方面。
-/

/- 义务消防队车泵及器材设备的用途限制。所列设备用于与消防工作无关的事项时适用禁止规定，抢险救灾属于例外。 -/
def equipmentUseProhibited
    (coveredEquipment unrelatedToFireService emergencyException : Bool) : Bool :=
  coveredEquipment && unrelatedToFireService && !emergencyException

theorem emergencyExceptionDisappliesUseProhibition (unrelatedToFireService : Bool) :
    equipmentUseProhibited true unrelatedToFireService true = false := by
  cases unrelatedToFireService <;> rfl

example : equipmentUseProhibited true true false = true := by decide
example : equipmentUseProhibited true false false = false := by decide

end LocalLaw.«四川省».«本级».«四川省群众义务消防条例»

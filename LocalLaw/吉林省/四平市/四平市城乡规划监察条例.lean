import Std

/- 《四平市城乡规划监察条例》
四平市人民代表大会常务委员会 · 索引公布日 2020-12-08，施行日 2020-12-08
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
-/

namespace LocalLaw.«吉林省».«四平市».«四平市城乡规划监察条例»

/- 原文
第十六条　违反本条例第八条第一款、第三款规定，未经批准临时建设、未按照批准内容进行临时建设或者超过批准期限不拆除临时建筑的，由市自然资源部门责令限期拆除，可以并处临时建设工程造价一倍以下罚款。
-/

/- 临时建设违法的拆除和罚款上限。违反第八条第一款或第三款且出现所列行为之一的，由市自然资源部门责令限期拆除，可以并处不超过临时建设工程造价的罚款。 -/
def mustOrderTimedDemolition
    (builtWithoutApproval builtOutsideApproval retainedPastDeadline : Prop) : Prop :=
  builtWithoutApproval ∨ builtOutsideApproval ∨ retainedPastDeadline

def article16Response (builtWithoutApproval builtOutsideApproval retainedPastDeadline : Prop)
    (cityDepartmentOrdersTimedDemolition : Prop) (cost : Nat) (fine : Option Nat) : Prop :=
  mustOrderTimedDemolition builtWithoutApproval builtOutsideApproval retainedPastDeadline ∧
    cityDepartmentOrdersTimedDemolition ∧
    match fine with
    | none => True
    | some amount => amount ≤ cost

theorem permitsOptionalFineAtCost
    (unapproved outside retained ordersDemolition : Prop) (cost : Nat)
    (violation : mustOrderTimedDemolition unapproved outside retained)
    (order : ordersDemolition) :
    article16Response unapproved outside retained ordersDemolition cost none ∧
      article16Response unapproved outside retained ordersDemolition cost (some cost) :=
  ⟨⟨violation, order, trivial⟩, ⟨violation, order, Nat.le_refl cost⟩⟩

example : article16Response False False True True 100 none :=
  ⟨Or.inr (Or.inr trivial), trivial, trivial⟩

example : ¬ article16Response True False False True 100 (some 101) := by
  intro response
  exact (by decide : ¬ 101 ≤ 100) response.2.2

end LocalLaw.«吉林省».«四平市».«四平市城乡规划监察条例»

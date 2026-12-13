import Std

/- 《邢台市文明行为促进条例》
邢台市人民代表大会常务委员会 · 索引公布日 2021-12-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市文明行为促进条例»

/- 原文
第三十二条　 违反本条例规定实施不文明行为应当受到行政处罚，当事人主动消除或者减轻违法行为危害后果的，应当依法从轻、减轻处罚。
-/

/- 主动消除或者减轻危害后果。违反本条例实施不文明行为且应受行政处罚时，当事人主动消除或者减轻违法危害后果的，应依法从轻、减轻处罚 -/
def leniencyRequired (punishableViolation voluntaryElimination voluntaryReduction : Bool) :
    Bool :=
  punishableViolation && (voluntaryElimination || voluntaryReduction)

theorem eitherVoluntaryRemedyTriggersLeniency
    (punishableViolation voluntaryElimination voluntaryReduction : Bool) :
    leniencyRequired punishableViolation voluntaryElimination voluntaryReduction = true ↔
      punishableViolation = true ∧
        (voluntaryElimination = true ∨ voluntaryReduction = true) := by
  cases punishableViolation <;> cases voluntaryElimination <;>
    cases voluntaryReduction <;> decide

example : leniencyRequired true true false = true := by decide
example : leniencyRequired true false true = true := by decide
example : leniencyRequired false true true = false := by decide
example : leniencyRequired true false false = false := by decide

/- 原文
第三十三条　实施本条例规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律、法规规定的行政处罚幅度内从重处罚。
-/

/- 从重处罚的适用门槛和法定幅度。实施本条例规定的不文明行为，拒不改正或多次违反时，执法部门可在法定幅度内从重处罚 -/
def aggravationPermitted (coveredConduct refusesCorrection repeatedViolation
    withinStatutoryRange : Bool) : Bool :=
  coveredConduct && (refusesCorrection || repeatedViolation) && withinStatutoryRange

theorem eitherAggravatingCircumstanceRemainsBounded
    (coveredConduct refusesCorrection repeatedViolation withinStatutoryRange : Bool) :
    aggravationPermitted coveredConduct refusesCorrection repeatedViolation
      withinStatutoryRange = true ↔
      coveredConduct = true ∧ withinStatutoryRange = true ∧
        (refusesCorrection = true ∨ repeatedViolation = true) := by
  cases coveredConduct <;> cases refusesCorrection <;>
    cases repeatedViolation <;> cases withinStatutoryRange <;> decide

example : aggravationPermitted true true false true = true := by decide
example : aggravationPermitted true false true true = true := by decide
example : aggravationPermitted true true true false = false := by decide
example : aggravationPermitted true false false true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市文明行为促进条例»

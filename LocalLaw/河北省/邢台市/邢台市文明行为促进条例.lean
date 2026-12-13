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


/- 《邢台市文明行为促进条例》
邢台市人民代表大会常务委员会 · 索引公布日 2021-12-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
-/

namespace LocalLaw.«河北省».«邢台市».«邢台市文明行为促进条例».Extra12

/- 原文
第十二条　支持、鼓励单位和个人关心关爱空巢老人、留守儿童、失独家庭、残疾人、传染病人和外来务工人员未成年子女等特殊群体，为其平等参与社会生活提供设施、信息和服务便利。
-/

/- 为特殊群体平等参与提供便利。支持鼓励单位个人向所列特殊群体提供设施、信息或服务便利 -/
def inclusionSupportEncouraged (unitOrIndividual protectedPopulation facilityAccess informationAccess serviceAccess : Bool) : Bool :=
  unitOrIndividual && protectedPopulation && (facilityAccess || informationAccess || serviceAccess)

theorem inclusionSupportEncouragedBoundary :
    inclusionSupportEncouraged true true true true true = true ∧ inclusionSupportEncouraged true false true true true = false := by decide

example : inclusionSupportEncouraged true true true true true = true := by decide
example : inclusionSupportEncouraged true false true true true = false := by decide

/- 原文
第三十一条　违反本条例规定，实施在住宅小区公共区域堆放杂物，遛犬不牵绳、不及时清理粪便，在禁止燃放烟花爆竹的区域或者时段燃放烟花爆竹等不文明行为的，依照《邢台市物业管理条例》《邢台市养犬管理条例》《邢台市禁止燃放烟花爆竹规定》等地方性法规的规定处理。
-/

/- 列明不文明行为依地方条例处理。住宅小区公共区域堆杂物、违规遛犬或在禁止区域时段燃放烟花爆竹等适用相应地方条例 -/
def localEnforcementReferral (violatesCivilityRegulation commonAreaClutter unlawfulDogWalking prohibitedFireworks : Bool) : Bool :=
  violatesCivilityRegulation && (commonAreaClutter || unlawfulDogWalking || prohibitedFireworks)

theorem localEnforcementReferralBoundary :
    localEnforcementReferral true true true true = true ∧ localEnforcementReferral false true true true = false := by decide

example : localEnforcementReferral true true true true = true := by decide
example : localEnforcementReferral false true true true = false := by decide

end LocalLaw.«河北省».«邢台市».«邢台市文明行为促进条例».Extra12

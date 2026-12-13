import Std

/- 《池州市城市管理条例》
池州市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
-/

namespace LocalLaw.«安徽省».«池州市».«池州市城市管理条例»

/- 原文
第八条　江南产业集中区、相关开发区和风景区管委会依法履行本辖区内城市管理职责，接受城市管理行政主管部门和相关行政管理部门委托依法行使相关职权。
-/

/- 管委会受委托行使职权。适格管委会接受城市管理行政主管部门或相关行政管理部门的有效委托，依法在委托范围内行使相关职权 -/
def mayExerciseDelegatedPower
    (eligibleCommittee validDelegation withinScope : Bool) : Bool :=
  eligibleCommittee && validDelegation && withinScope

theorem delegatedPowerRequiresScope (eligibleCommittee validDelegation : Bool) :
    mayExerciseDelegatedPower eligibleCommittee validDelegation false = false := by
  simp [mayExerciseDelegatedPower]

example : mayExerciseDelegatedPower true true true = true := by decide
example : mayExerciseDelegatedPower true false true = false := by decide

/- 原文
第五十一条　城市管理行政主管部门和相关行政管理部门依法实施查封、扣押后，对于经调查核实没有违法行为或者不再需要查封、扣押的，应当解除查封、扣押并立即退还财物。
-/

/- 解除查封扣押和立即退还。主管部门依法实施措施后，核实无违法行为或措施不再必要，均应解除措施并立即退还财物 -/
def mustLiftAndReturnImmediately
    (lawfullyImposed verifiedNoViolation noLongerNeeded : Bool) : Bool :=
  lawfullyImposed && (verifiedNoViolation || noLongerNeeded)

theorem liftAndReturnWhenNoLongerNeeded (lawfullyImposed verifiedNoViolation : Bool)
    (imposed : lawfullyImposed = true) :
    mustLiftAndReturnImmediately lawfullyImposed verifiedNoViolation true = true := by
  simp [mustLiftAndReturnImmediately, imposed]

example : mustLiftAndReturnImmediately true true false = true := by decide
example : mustLiftAndReturnImmediately true false false = false := by decide

end LocalLaw.«安徽省».«池州市».«池州市城市管理条例»

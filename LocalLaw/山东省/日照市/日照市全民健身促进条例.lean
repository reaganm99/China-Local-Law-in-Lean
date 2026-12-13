import Std

/- 《日照市全民健身促进条例》
日照市人民代表大会常务委员会 · 索引公布日 2022-01-21，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f71cc20bf1775
-/

namespace LocalLaw.«山东省».«日照市».«日照市全民健身促进条例»

/- 原文
第三条　全民健身坚持以人民健康为中心，遵循政府主导、部门协同、全民参与、共建共享、融合发展、科学文明的原则。
-/

/- 政府主导和部门协同。全民健身工作遵循政府主导、部门协同原则。 -/
def fitnessGovernanceApplies (governmentLed departmentsCooperate : Bool) : Bool :=
  governmentLed && departmentsCooperate

theorem fitnessGovernance (governmentLed departmentsCooperate : Bool) (h : fitnessGovernanceApplies governmentLed departmentsCooperate = true) : departmentsCooperate = true := by
  cases governmentLed <;> cases departmentsCooperate <;> simp_all [fitnessGovernanceApplies]

example : fitnessGovernanceApplies true true = true := by decide
example : fitnessGovernanceApplies true false = false := by decide

end LocalLaw.«山东省».«日照市».«日照市全民健身促进条例»

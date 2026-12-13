import Std

/- 《哈密市戈壁生态环境保护条例》
哈密市人民代表大会常务委员会 · 索引公布日 2024-12-11，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023124f51fcd
-/

namespace LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市戈壁生态环境保护条例»

/- 原文
第一条　为了加强戈壁生态环境保护，维护生态平衡，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国防沙治沙法》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的生态保护。加强戈壁生态环境保护并维护生态平衡。 -/
def gobiEcologyObjectives (protectsGobi maintainsEcologicalBalance : Bool) : Bool :=
  protectsGobi && maintainsEcologicalBalance

theorem gobiEcologyObjectives_requires_both (protectsGobi maintainsEcologicalBalance : Bool) :
    gobiEcologyObjectives protectsGobi maintainsEcologicalBalance = true ↔ protectsGobi = true ∧ maintainsEcologicalBalance = true := by
  cases protectsGobi <;> cases maintainsEcologicalBalance <;> decide

example : gobiEcologyObjectives true true = true := by decide
example : gobiEcologyObjectives true false = false := by decide
example : gobiEcologyObjectives false true = false := by decide

/- 原文
第十七条　市、区（县）人民政府应当组织有关部门采取措施加强戈壁生物多样性保护，对珍稀濒危物种及其生境进行重点保护，并开展对外来入侵物种的调查、监测、预警、控制、评估及清除等工作。
-/

/- 政府组织职责。市或区县政府应组织有关部门推进戈壁生物多样性保护。 -/
def gobiProtectionCoordination (isCityOrCountyGovernment organizesDepartments : Bool) : Bool :=
  isCityOrCountyGovernment && organizesDepartments

theorem gobiProtectionCoordination_requires_both (isCityOrCountyGovernment organizesDepartments : Bool) :
    gobiProtectionCoordination isCityOrCountyGovernment organizesDepartments = true ↔ isCityOrCountyGovernment = true ∧ organizesDepartments = true := by
  cases isCityOrCountyGovernment <;> cases organizesDepartments <;> decide

example : gobiProtectionCoordination true true = true := by decide
example : gobiProtectionCoordination true false = false := by decide
example : gobiProtectionCoordination false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«哈密市».«哈密市戈壁生态环境保护条例»

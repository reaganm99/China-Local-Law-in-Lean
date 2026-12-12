import Std

/- 《江苏省地质环境保护条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-07-31
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
-/

namespace LocalLaw.«江苏省».«本级».«江苏省地质环境保护条例»

/- 原文
第九条　地质环境保护规划主要包括以下内容：
（一）地质环境现状；
（二）地质环境保护的基本要求与规划目标；
（三）地质环境保护功能区划分；
（四）地质环境保护和重点地质生态环境修复工程；
（五）地质环境保护规划实施保障措施。
-/

/- 地质环境保护规划的主要内容。规划列入现状、基本要求与目标、保护功能区划分、保护和重点修复工程以及实施保障措施五项内容。 -/
def planIncludesMainContent
    (currentConditions requirementsAndGoals functionalZoning protectionAndRestoration
      implementationMeasures : Bool) : Bool :=
  currentConditions && requirementsAndGoals && functionalZoning && protectionAndRestoration &&
    implementationMeasures

theorem planningNeedsImplementationMeasures
    (currentConditions requirementsAndGoals functionalZoning protectionAndRestoration : Bool) :
    planIncludesMainContent currentConditions requirementsAndGoals functionalZoning
      protectionAndRestoration false = false := by
  simp [planIncludesMainContent]

example : planIncludesMainContent true true true true true = true := by decide
example : planIncludesMainContent true true false true true = false := by decide

/- 原文
第二十六条　具有典型意义的地质遗迹，应当建立地质遗迹保护区；具有观赏、科普价值的地质遗迹，可以建立地质公园。地质遗迹保护区、地质公园的设立、建设和管理，按照国家和省有关规定执行。
-/

/- 地质遗迹保护区与地质公园。具有典型意义的地质遗迹应建立保护区，具有观赏、科普价值时可以建立地质公园。两者的设立、建设和管理适用国家和省有关规定。 -/
def geologicalHeritageDesignations
    (representative scenicValue educationalValue : Bool) : Bool × Bool :=
  (representative, scenicValue && educationalValue)

theorem protectionAreaAndParkCanCoincide
    (representative scenicValue educationalValue : Bool) :
    geologicalHeritageDesignations representative scenicValue educationalValue = (true, true) ↔
      representative = true ∧ scenicValue = true ∧ educationalValue = true := by
  cases representative <;> cases scenicValue <;> cases educationalValue <;>
    decide

example : geologicalHeritageDesignations true true true = (true, true) := by decide
example : geologicalHeritageDesignations true true false = (true, false) := by decide

end LocalLaw.«江苏省».«本级».«江苏省地质环境保护条例»

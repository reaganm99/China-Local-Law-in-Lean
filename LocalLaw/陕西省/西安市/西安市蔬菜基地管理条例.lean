import Std

/- 《西安市蔬菜基地管理条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-10-30，施行日 2024-10-30
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
-/

namespace LocalLaw.«陕西省».«西安市».«西安市蔬菜基地管理条例»

/- 原文
第九条　蔬菜基地分为两级：生产条件好、产量高、经城市总体规划和土地利用总体规划划定的长期保留的菜田，为一级蔬菜基地；生产条件较好、产量较高、经城市总体规划和土地利用总体规划划定的在规划期内严格控制征占的菜田，为二级蔬菜基地。
-/

/- 蔬菜基地分级。以条文规定的生产条件、产量、两项总体规划的划定及保留或征占控制状态判定各级条件。 -/
def firstGradeVegetableBase
    (goodConditions highYield cityPlan landPlan longTermRetention : Bool) : Bool :=
  goodConditions && highYield && cityPlan && landPlan && longTermRetention

def secondGradeVegetableBase
    (fairlyGoodConditions fairlyHighYield cityPlan landPlan strictOccupationControl : Bool) : Bool :=
  fairlyGoodConditions && fairlyHighYield && cityPlan && landPlan && strictOccupationControl

theorem vegetableBaseRequiresBothPlans (cityPlan landPlan : Bool)
    (h : (cityPlan && landPlan) = false) :
    firstGradeVegetableBase true true cityPlan landPlan true = false ∧
      secondGradeVegetableBase true true cityPlan landPlan true = false := by
  cases cityPlan <;> cases landPlan <;> simp_all [firstGradeVegetableBase, secondGradeVegetableBase]

example : firstGradeVegetableBase true true true true true = true := by decide
example : firstGradeVegetableBase true true true true false = false := by decide
example : secondGradeVegetableBase true true true true true = true := by decide
example : secondGradeVegetableBase true true false true true = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市蔬菜基地管理条例»

import Std

/- 《宁波市市政设施管理条例》
宁波市人民代表大会常务委员会 · 索引公布日 2016-01-13
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市市政设施管理条例»

/- 原文
第十一条　城市供水、排水、供电、供气、供热、消防、防洪、通信、园林绿化、道路交通管理、公共交通管理等依附于城市道路、桥涵设置的各种管线、杆线的建设计划，应当与市政设施专项规划和年度建设计划相协调,坚持先地下后地上的原则，与城市道路、桥涵建设同步实施。
-/

/- 依附城市道路或桥涵的管线、杆线建设计划。专项规划和年度计划均须协调，并实行先地下后地上与同步建设 -/
def article11Compliant (specialPlan annualPlan undergroundFirst synchronized : Bool) : Bool :=
  specialPlan && annualPlan && undergroundFirst && synchronized

theorem Article11RequiresSynchronization (specialPlan annualPlan undergroundFirst : Bool) :
    article11Compliant specialPlan annualPlan undergroundFirst false = false := by
  simp [article11Compliant]

example : article11Compliant true true true true = true := rfl
example : article11Compliant true false true true = false := rfl

/- 原文
第五十四条　城市规划区外建制镇的市政设施管理是否适用本条例，由市、县（市）区人民政府决定。
-/

/- 城市规划区外建制镇的市政设施管理。在该范围内依有权的市、县（市）区人民政府决定判断是否适用 -/
def article54Applies (outsidePlan statutoryTown competentGovernmentApplies : Bool) : Bool :=
  outsidePlan && statutoryTown && competentGovernmentApplies

theorem Article54RespectsNegativeDecision :
    article54Applies true true false = false := rfl

example : article54Applies true true true = true := rfl
example : article54Applies true false true = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市市政设施管理条例»

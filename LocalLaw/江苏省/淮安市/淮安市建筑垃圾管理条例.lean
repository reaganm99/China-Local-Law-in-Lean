import Std

/- 《淮安市建筑垃圾管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市建筑垃圾管理条例»

/- 原文
第十九条　装饰装修垃圾产生的单位或者个人应当在装饰装修前将装饰装修的时间、地点、规模等信息告知管理责任人，将装饰装修垃圾分类袋装后堆放至管理责任人指定的暂存场所，并承担相应的处置费用。
-/

/- 装修垃圾产生者的告知、堆放和费用义务。产生者应当事先告知管理责任人装修相关信息，分类袋装后堆放至指定场所，并承担相应处置费用。 -/
def renovationWasteDuties
    (priorNotice sortedAndBagged designatedStorage bearsDisposalCosts : Bool) : Bool :=
  priorNotice && sortedAndBagged && designatedStorage && bearsDisposalCosts

theorem renovationDutiesRequireDisposalCosts (notice bagged storage : Bool) :
    renovationWasteDuties notice bagged storage false = false := by
  simp [renovationWasteDuties]

example : renovationWasteDuties true true true true = true := by decide
example : renovationWasteDuties true true false true = false := by decide

/- 原文
第二十一条　市、县（区）人民政府应当对建筑垃圾资源化利用给予政策扶持。
鼓励和引导社会资本加大对建筑垃圾资源化利用项目的投入，支持建筑垃圾资源化利用新技术、新工艺的研发和应用。
-/

/- 建筑垃圾资源化利用中的支持方向。市、县（区）人民政府应当提供政策扶持。条文另列鼓励和引导社会资本加大项目投入以及支持新技术、新工艺研发和应用。 -/
def resourceUseMeasures
    (governmentPolicy investmentEncouragement technologySupport : Bool) : Bool :=
  governmentPolicy && investmentEncouragement && technologySupport

theorem jointMeasuresIncludePolicySupport (investmentEncouragement technologySupport : Bool) :
    resourceUseMeasures false investmentEncouragement technologySupport = false := by
  simp [resourceUseMeasures]

example : resourceUseMeasures true true true = true := by decide
example : resourceUseMeasures false true true = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市建筑垃圾管理条例»


/- 《淮安市建筑垃圾管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2026-08-13，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0843a8dd60803
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市建筑垃圾管理条例».Extra11

/- 原文
第十一条　建筑垃圾产生单位或者个人承担建筑垃圾处置费用。
-/

/- 建筑垃圾处置费用的承担条件。产生建筑垃圾的单位或个人承担该处置费用 -/
def debrisDisposalCostsBorne (unitOrIndividual generatedConstructionWaste costForDisposal : Bool) : Bool :=
  unitOrIndividual && generatedConstructionWaste && costForDisposal

theorem debrisDisposalCostsBorneBoundary :
    debrisDisposalCostsBorne true true true = true ∧ debrisDisposalCostsBorne true true false = false := by decide

example : debrisDisposalCostsBorne true true true = true := by decide
example : debrisDisposalCostsBorne true true false = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市建筑垃圾管理条例».Extra11

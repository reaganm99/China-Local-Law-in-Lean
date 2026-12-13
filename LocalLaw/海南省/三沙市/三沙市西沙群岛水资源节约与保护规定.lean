import Std

/- 《三沙市西沙群岛水资源节约与保护规定》
三沙市人民代表大会常务委员会 · 索引公布日 2019-11-30，施行日 2019-11-30
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
-/

namespace LocalLaw.«海南省».«三沙市».«三沙市西沙群岛水资源节约与保护规定»

/- 原文
第三条　本规定所称水资源，包括地表和地下的淡水、再生水、海水淡化水和补给水。其中，补给水是指由本市以外其他地点运至西沙群岛的淡水。
-/

/- 补给水定义。本市以外其他地点运至西沙群岛的淡水属补给水，纳入水资源 -/
def isSupplyWater (fresh externalOrigin deliveredToXisha : Bool) : Bool := fresh && externalOrigin && deliveredToXisha
theorem supplyWaterHasExternalOrigin (f o d : Bool) (h : isSupplyWater f o d = true) : o = true := by
  simp [isSupplyWater, Bool.and_eq_true] at h
  grind

example : isSupplyWater true true true = true := by decide
example : isSupplyWater true false true = false := by decide

/- 原文
第三十条　本规定规定的行政处罚，根据国务院、省人民政府相对集中行政处罚权的规定，确定由综合行政执法部门行使的,从其规定。
-/

/- 相对集中行政处罚权。国务院、省人民政府有关规定确定由综合行政执法部门行使的行政处罚权，从其规定 -/
def centralizedEnforcementApplies (stateCouncilAssigns provincialGovernmentAssigns : Bool) : Bool := stateCouncilAssigns || provincialGovernmentAssigns
theorem provincialAssignmentApplies (s : Bool) : centralizedEnforcementApplies s true = true := by
  simp [centralizedEnforcementApplies]

example : centralizedEnforcementApplies false true = true := by decide
example : centralizedEnforcementApplies false false = false := by decide

end LocalLaw.«海南省».«三沙市».«三沙市西沙群岛水资源节约与保护规定»

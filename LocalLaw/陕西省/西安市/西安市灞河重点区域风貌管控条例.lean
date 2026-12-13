import Std

/- 《西安市灞河重点区域风貌管控条例》
西安市人民代表大会常务委员会 · 索引公布日 2024-10-30，施行日 2024-10-30
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448dbf4f4086c
-/

namespace LocalLaw.«陕西省».«西安市».«西安市灞河重点区域风貌管控条例»

/- 原文
第十条　灞河重点区域内的滨水岸线突出文化、自然、休闲功能，以公园绿地为主，形成开放舒适的滨水绿色廊道。
-/

/- 灞河滨水岸线的规划功能。重点区岸线突出文化自然和休闲，以公园绿地为主形成开放绿色廊道 -/
def baRiverWaterfrontPlanning (waterfrontInKeyArea culturalNaturalRecreationalFunctions parkGreenSpacePrimary openGreenCorridor : Bool) : Bool :=
  waterfrontInKeyArea && culturalNaturalRecreationalFunctions && parkGreenSpacePrimary && openGreenCorridor

theorem baRiverWaterfrontPlanningBoundary :
    baRiverWaterfrontPlanning true true true true = true ∧ baRiverWaterfrontPlanning true true true false = false := by decide

example : baRiverWaterfrontPlanning true true true true = true := by decide
example : baRiverWaterfrontPlanning true true true false = false := by decide

/- 原文
第二十二条　违反本条例的行为，资源规划主管部门、城管部门及相关部门依照《中华人民共和国城乡规划法》等有关法律法规的规定处罚。
-/

/- 违法处罚的主管部门及法源。违反条例由资源规划、城管等有权部门依相关法律法规处罚 -/
def waterfrontPenaltyAuthority (violationOfRegulation competentDepartment statutoryPenaltyAuthority : Bool) : Bool :=
  violationOfRegulation && competentDepartment && statutoryPenaltyAuthority

theorem waterfrontPenaltyAuthorityBoundary :
    waterfrontPenaltyAuthority true true true = true ∧ waterfrontPenaltyAuthority true true false = false := by decide

example : waterfrontPenaltyAuthority true true true = true := by decide
example : waterfrontPenaltyAuthority true true false = false := by decide

end LocalLaw.«陕西省».«西安市».«西安市灞河重点区域风貌管控条例»

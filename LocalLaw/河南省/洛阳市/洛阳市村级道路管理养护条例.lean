import Std

/- 《洛阳市村级道路管理养护条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2007-12-25
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市村级道路管理养护条例»

/- 原文
第十六条　村级道路养护资金的使用应当遵守下列规定：
（一）本条例第十五条第（一）、（二）项的资金主要用于村级道路的中修、大修工程；
（二）本条例第十五条第（三）、（四）项的资金优先保障村级道路的日常小修保养和水毁工程的修复。
-/

/- 村级道路养护资金的主要或优先用途。第十五条前两类资金主要用于中修大修，后两类资金优先小修保养和水毁修复 -/
def villageRoadMaintenanceFundUse (sourceOneOrTwo majorOrMediumRepair sourceThreeOrFour routineMinorOrFloodRepair : Bool) : Bool :=
  (sourceOneOrTwo && majorOrMediumRepair) || (sourceThreeOrFour && routineMinorOrFloodRepair)

theorem villageRoadMaintenanceFundUseBoundary :
    villageRoadMaintenanceFundUse true true true true = true ∧ villageRoadMaintenanceFundUse true false true false = false := by decide

example : villageRoadMaintenanceFundUse true true true true = true := by decide
example : villageRoadMaintenanceFundUse true false true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市村级道路管理养护条例»

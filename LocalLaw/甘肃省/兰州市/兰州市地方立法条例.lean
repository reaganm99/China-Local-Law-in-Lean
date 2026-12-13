import Std

/- 《兰州市地方立法条例》
兰州市人民代表大会 · 索引公布日 2024-12-20，施行日 2024-12-20
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市地方立法条例»

/- 原文
第六十条　法规的施行日期由该法规作出规定，并在公告中载明。新制定法规的施行日期除必需即时生效的外，一般应当与公布时间相隔一至三个月。
-/

/- 全文。施行日由法规规定并在公告载明，新法规除必需即时生效外通常与公布相隔一至三个月。 -/
def ordinaryCommencementComplies60
    (specifiedInRegulation announced mustTakeImmediateEffect : Bool) (monthsAfterPublication : Nat) : Bool :=
  specifiedInRegulation && announced &&
    (if mustTakeImmediateEffect then decide (monthsAfterPublication = 0)
     else decide (1 ≤ monthsAfterPublication ∧ monthsAfterPublication ≤ 3))
theorem ordinaryCommencement60 : ordinaryCommencementComplies60 true true false 1 = true := by decide
example : ordinaryCommencementComplies60 true true false 3 = true := by decide
example : ordinaryCommencementComplies60 true true true 0 = true := by decide
example : ordinaryCommencementComplies60 true true false 0 = false := by decide
example : ordinaryCommencementComplies60 true true false 4 = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市地方立法条例»

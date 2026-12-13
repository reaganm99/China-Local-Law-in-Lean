import Std

/- 《南昌市促进发展新型墙体材料条例》
南昌市人民代表大会常务委员会 · 索引公布日 2019-12-16，施行日 2019-12-16
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c976860fa5
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市促进发展新型墙体材料条例»

/- 原文
第六条　新型墙体材料的发展应用，以城市为重点，逐步向农村推广。
-/

/- 城市重点与农村推广。新型墙体材料的发展应用以城市为重点，并逐步向农村推广。 -/
def followsDevelopmentDirection (urbanFocus gradualRuralPromotion : Bool) : Bool :=
  urbanFocus && gradualRuralPromotion

theorem urbanFocusAloneInsufficient :
    followsDevelopmentDirection true false = false := rfl

example : followsDevelopmentDirection true true = true := rfl
example : followsDevelopmentDirection false true = false := rfl

end LocalLaw.«江西省».«南昌市».«南昌市促进发展新型墙体材料条例»

import Std

/- 《黑河市人民代表大会及其常务委员会立法条例》
黑河市人民代表大会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
-/

namespace LocalLaw.«黑龙江省».«黑河市».«黑河市人民代表大会及其常务委员会立法条例»

/- 原文
第二十八条　提交的法规草案，不符合本条例第二十七条规定的，由有关专门委员会要求起草单位在5日内补充相关资料。未按要求补充的，将该法规草案退回起草单位。
-/

/- 法规草案补充材料与退回。草案不符合第二十七条规定时，有关专门委员会要求起草单位在五日内补充，未按要求补充的退回草案 -/
def draftRequiresReturn (supplementRequested : Bool) (completionDay : Option Nat) : Bool :=
  supplementRequested &&
    match completionDay with
    | none => true
    | some elapsedDays => decide (5 < elapsedDays)

theorem lateSupplementRequiresReturn (elapsedDays : Nat) (late : 5 < elapsedDays) :
    draftRequiresReturn true (some elapsedDays) = true := by
  simp [draftRequiresReturn, late]

example : draftRequiresReturn true (some 5) = false := by decide
example : draftRequiresReturn true (some 6) = true := by decide
example : draftRequiresReturn true none = true := by decide
example : draftRequiresReturn false none = false := by decide

end LocalLaw.«黑龙江省».«黑河市».«黑河市人民代表大会及其常务委员会立法条例»

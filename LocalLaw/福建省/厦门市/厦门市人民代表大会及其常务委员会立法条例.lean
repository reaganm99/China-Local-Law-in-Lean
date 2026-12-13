import Std

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
按索引 2025-06-03 公布版本，2025-06-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«厦门市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的法规案，应当将法规草案在报纸或者网络上公布，征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
-/

/-- 仅当已满足适用前提、没有主任会议不公布的决定、适用通常期限时，
返回距一般三十日标准尚差的天数。none 表示本计算不适用。 -/
def remaining (inScope nonPublic ordinary : Bool) (days : Nat) : Option Nat :=
  if inScope && !nonPublic && ordinary then some (30 - days) else none

/-- 达到一般日数标准，不能单独据此推出整个程序合法。 -/
theorem threshold (scope exempt normal : Bool) (days : Nat) :
    remaining scope exempt normal days = some 0 ↔
      scope = true ∧ exempt = false ∧ normal = true ∧ 30 ≤ days := by
  cases scope <;> cases exempt <;> cases normal <;> simp [remaining] <;> omega

example : remaining true false true 29 = some 1 := by decide
example : remaining true false true 30 = some 0 := by decide
example : remaining true true true 30 = none := by decide
example : remaining true false false 29 = none := by decide

end LocalLaw.«福建省».«厦门市».«草案征求意见»


/- 《厦门市人民代表大会及其常务委员会立法条例》
厦门市人民代表大会 · 索引公布日 2025-06-03，施行日 2025-06-03
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市人民代表大会及其常务委员会立法条例».Extra15

/- 原文
第十五条　对于上位法已经明确规定的内容，法规草案中一般不作重复性规定。
-/

/- 本市法规草案。上位法已有明确规定的内容，一般避免在法规草案中重复规定 -/
inductive DraftingDefault where
  | generallyAvoidRepetition
  | noDefaultUnderThisArticle
  deriving DecidableEq

def draftingDefault (superiorLawAlreadyExpresslyProvides : Bool) : DraftingDefault :=
  if superiorLawAlreadyExpresslyProvides then .generallyAvoidRepetition
  else .noDefaultUnderThisArticle

theorem clear_superior_rule_defaults_to_omission :
    draftingDefault true = .generallyAvoidRepetition := by decide

example : draftingDefault false = .noDefaultUnderThisArticle := by decide
example : draftingDefault false ≠ .generallyAvoidRepetition := by decide

end LocalLaw.«福建省».«厦门市».«厦门市人民代表大会及其常务委员会立法条例».Extra15

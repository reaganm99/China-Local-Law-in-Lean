import Std

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
按索引 2024-07-31 公布版本，2024-08-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«白银市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的法规案，应当在常务委员会第一次审议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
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

end LocalLaw.«甘肃省».«白银市».«草案征求意见»


/- 《白银市人民代表大会及其常务委员会立法条例》
白银市人民代表大会常务委员会 · 索引公布日 2024-07-31，施行日 2024-08-01
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
-/

namespace LocalLaw.«甘肃省».«白银市».«白银市人民代表大会及其常务委员会立法条例».Extra54

/- 原文
第五十四条　地方性法规的施行日期由该法规作出规定。
-/

/- 全文。地方性法规的施行日期由该法规规定。 -/
inductive EffectiveDateSource54 where
  | regulationItself | explanatoryMaterial | other
def acceptsDateSource54 (source : EffectiveDateSource54) (isLocalRegulation : Bool) : Bool :=
  isLocalRegulation && (match source with
  | .regulationItself => true
  | .explanatoryMaterial | .other => false)
theorem effectiveDateFromRegulation54 : acceptsDateSource54 .regulationItself true = true := rfl
example : acceptsDateSource54 .regulationItself false = false := rfl
example : acceptsDateSource54 .explanatoryMaterial true = false := rfl

end LocalLaw.«甘肃省».«白银市».«白银市人民代表大会及其常务委员会立法条例».Extra54

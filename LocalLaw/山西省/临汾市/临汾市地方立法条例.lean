import Std

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
按索引 2024-04-15 公布版本，2024-04-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«临汾市».«草案征求意见»

/- 原文 · 第五十三条
第五十三条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案及其起草、修改的说明在临汾人大网等主要媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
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

end LocalLaw.«山西省».«临汾市».«草案征求意见»


/- 《临汾市地方立法条例》
临汾市人民代表大会 · 索引公布日 2024-04-15，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
-/

namespace LocalLaw.«山西省».«临汾市».«临汾市地方立法条例».Extra75

/- 原文
第七十五条　法规解释的生效时间由法规解释规定。
-/

/- 法规解释生效时间。法规解释自身规定其生效时间。输入为解释规定日期。 -/
def legislativeInterpretationEffective (specifiedDate currentDate : Nat) : Bool :=
  decide (specifiedDate ≤ currentDate)
theorem interpretationEffectiveDayBoundary (dayBefore : Nat) :
    legislativeInterpretationEffective (dayBefore + 1) (dayBefore + 1) = true ∧
    legislativeInterpretationEffective (dayBefore + 1) dayBefore = false := by
  simp [legislativeInterpretationEffective]
example : legislativeInterpretationEffective 31 31 = true := by decide
example : legislativeInterpretationEffective 31 30 = false := by decide

end LocalLaw.«山西省».«临汾市».«临汾市地方立法条例».Extra75

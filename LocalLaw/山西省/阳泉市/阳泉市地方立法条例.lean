import Std

/- 《阳泉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
按索引 2024-06-11 公布版本，2024-06-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«阳泉市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案修改稿及其起草、修改的说明向社会公布，公开征求意见；但是，经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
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

end LocalLaw.«山西省».«阳泉市».«草案征求意见»


/- 《阳泉市地方立法条例》
阳泉市人民代表大会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff808181907350630190a667d4dd58a3
-/

namespace LocalLaw.«山西省».«阳泉市».«阳泉市地方立法条例».Extra61

/- 原文
第六十一条　法规解释的生效时间由法规解释规定。
法规解释因相关法规的修改、废止而自动失效。
-/

/- 法规解释的自行失效条件。生效时间依解释规定，相关法规修改或废止后解释自动失效 -/
def legislativeInterpretationExpiry (legislativeInterpretation relatedRuleAmended relatedRuleRepealed : Bool) : Bool :=
  legislativeInterpretation && (relatedRuleAmended || relatedRuleRepealed)

theorem legislativeInterpretationExpiryBoundary :
    legislativeInterpretationExpiry true true true = true ∧ legislativeInterpretationExpiry false true true = false := by decide

example : legislativeInterpretationExpiry true true true = true := by decide
example : legislativeInterpretationExpiry false true true = false := by decide

end LocalLaw.«山西省».«阳泉市».«阳泉市地方立法条例».Extra61

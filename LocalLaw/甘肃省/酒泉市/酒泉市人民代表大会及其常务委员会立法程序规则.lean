import Std

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
按索引 2024-08-13 公布版本，2024-08-13 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«甘肃省».«酒泉市».«草案征求意见»

/- 原文 · 第三十八条
第三十八条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
法规案审议期间，各机关、组织和公民对法规案的意见或者建议，可以通过来访、来函或电子邮件等方式提出，由常务委员会工作机构负责收集、整理。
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

end LocalLaw.«甘肃省».«酒泉市».«草案征求意见»


/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
酒泉市人民代表大会 · 索引公布日 2024-08-13，施行日 2024-08-13
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
-/

namespace LocalLaw.«甘肃省».«酒泉市».«酒泉市人民代表大会及其常务委员会立法程序规则».Extra68

/- 原文
第六十八条　市人民代表大会及其常务委员会制定的地方性法规的修改和废止程序，适用本规则第三章、第四章的规定。
-/

/- 地方性法规修改废止的程序准据。市人大及常委会制定的地方性法规，修改废止适用本规则第三章第四章 -/
def regulationAmendmentRepealProcedure (madeByMunicipalCongressOrStandingCommittee localRegulation amendment repeal : Bool) : Bool :=
  madeByMunicipalCongressOrStandingCommittee && localRegulation && (amendment || repeal)

theorem regulationAmendmentRepealProcedureBoundary :
    regulationAmendmentRepealProcedure true true true true = true ∧ regulationAmendmentRepealProcedure true false true true = false := by decide

example : regulationAmendmentRepealProcedure true true true true = true := by decide
example : regulationAmendmentRepealProcedure true false true true = false := by decide

end LocalLaw.«甘肃省».«酒泉市».«酒泉市人民代表大会及其常务委员会立法程序规则».Extra68

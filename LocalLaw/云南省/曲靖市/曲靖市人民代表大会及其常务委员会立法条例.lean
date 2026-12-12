import Std

/- 《曲靖市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196565cf688528a
按索引 2025-03-31 公布版本，2025-03-31 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«云南省».«曲靖市».«草案征求意见»

/- 原文 · 第四十六条
第四十六条　列入市人大常委会会议议程的地方性法规案，应当由法制工作委员会或者有关委员会通过多种形式征求市人民代表大会代表，各县（市、区）人民代表大会常务委员会，基层立法联系点，有关部门、组织和专家的意见。
法制工作委员会或者有关委员会应当通过曲靖人大网、市级主要媒体将地方性法规草案及起草、修改的说明等向社会公布、征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于30日。征求意见的情况，由法制工作委员会或者有关委员会向主任会议报告后，向社会通报。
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

end LocalLaw.«云南省».«曲靖市».«草案征求意见»

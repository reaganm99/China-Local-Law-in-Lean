import Std

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
按索引 2017-05-31 公布版本，2017-05-31 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«上饶市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入市人民代表大会常务委员会会议议程的法规案，市人民代表大会常务委员会有关工作机构应当在市人民代表大会常务委员会会议后将法规草案及其说明等在上饶人大网站等媒体上向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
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

end LocalLaw.«江西省».«上饶市».«草案征求意见»


/- 《上饶市立法条例》
上饶市人民代表大会 · 索引公布日 2017-05-31，施行日 2017-05-31
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
-/

namespace LocalLaw.«江西省».«上饶市».«上饶市立法条例».Extra60

/- 原文
第六十条　法规一般称为条例、规定、办法、实施办法、规则。
-/

/- 法规通常名称。条例、规定、办法、实施办法及规则均为本条通常称谓 -/
def ordinaryLegislativeTitle (ordinance provision measure implementationMeasure rule : Bool) : Bool :=
  ordinance || provision || measure || implementationMeasure || rule

theorem ordinaryLegislativeTitleBoundary :
    ordinaryLegislativeTitle true true true true true = true ∧ ordinaryLegislativeTitle false false false false false = false := by decide

example : ordinaryLegislativeTitle true true true true true = true := by decide
example : ordinaryLegislativeTitle false false false false false = false := by decide

end LocalLaw.«江西省».«上饶市».«上饶市立法条例».Extra60

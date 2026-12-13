import Std

/- 《攀枝花市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
按索引 2016-10-11 公布版本，2016-10-11 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«四川省».«攀枝花市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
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

end LocalLaw.«四川省».«攀枝花市».«草案征求意见»


/- 《攀枝花市地方立法条例》
攀枝花市人民代表大会 · 索引公布日 2016-10-11，施行日 2016-10-11
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823bc8665de
-/

namespace LocalLaw.«四川省».«攀枝花市».«攀枝花市地方立法条例».Extra50

/- 原文
第五十条　地方性法规的名称为"条例""规定"和"实施办法"。内容较多、需要分章表述的地方性法规，称"条例"；内容较少、无需分章表述的地方性法规，称"规定"；为实施法律、行政法规和四川省地方性法规作出比较具体规定的地方性法规，称"实施办法"。
-/

/- 法规名称与用途。内容较多且需分章称条例，内容较少而无需分章称规定，为实施指定上位法作具体规定称实施办法。 -/
inductive LocalLegislationCase where
  | extensiveNeedsChapters | shorterWithoutChapters | implementsListedHigherLaw | unclassified
  deriving DecidableEq
inductive LocalLegislationTitle where
  | ordinance | provisions | implementingMeasures
  deriving DecidableEq
def localLegislationTitle : LocalLegislationCase → Option LocalLegislationTitle
  | .extensiveNeedsChapters => some .ordinance
  | .shorterWithoutChapters => some .provisions
  | .implementsListedHigherLaw => some .implementingMeasures
  | .unclassified => none
theorem implementationTitleAssigned (legislation : LocalLegislationCase) :
    localLegislationTitle legislation = some .implementingMeasures ↔ legislation = .implementsListedHigherLaw := by
  cases legislation <;> decide
example : localLegislationTitle .shorterWithoutChapters = some .provisions := by decide
example : localLegislationTitle .shorterWithoutChapters ≠ some .ordinance := by decide

end LocalLaw.«四川省».«攀枝花市».«攀枝花市地方立法条例».Extra50

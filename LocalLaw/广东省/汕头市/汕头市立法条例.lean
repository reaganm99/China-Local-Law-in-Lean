import Std

/- 《汕头市立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
按索引 2024-12-03 公布版本，2024-12-03 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«汕头市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等通过报纸、网络向社会公布，征求社会公众意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见及其采纳的情况应当向社会通报。
征求意见的情况整理后，可以根据需要印发常务委员会会议，作为审议参阅资料。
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

end LocalLaw.«广东省».«汕头市».«草案征求意见»


/- 《汕头市立法条例》
汕头市人民代表大会 · 索引公布日 2024-12-03，施行日 2024-12-03
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429dc2a8e2d13
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市立法条例».Extra59

/- 原文
第五十九条　法规解释同法规具有同等法律效力。
-/

/- 全文。有权机关的法规解释与所解释法规同等效力。 -/
inductive InterpretationRelation59 where
  | interpretationOfRegulation | unrelatedDocument | guidanceOnly

def sameLegalEffect59 (relation : InterpretationRelation59) : Bool :=
  match relation with
  | .interpretationOfRegulation => true
  | .unrelatedDocument | .guidanceOnly => false

theorem interpretationEquivalent59 : sameLegalEffect59 .interpretationOfRegulation = true := rfl
example : sameLegalEffect59 .interpretationOfRegulation = true := rfl
example : sameLegalEffect59 .guidanceOnly = false := rfl

end LocalLaw.«广东省».«汕头市».«汕头市立法条例».Extra59

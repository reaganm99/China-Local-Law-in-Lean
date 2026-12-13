import Std

/- 《聊城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
按索引 2017-03-30 公布版本，2017-03-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山东省».«聊城市».«草案征求意见»

/- 原文 · 第三十四条
第三十四条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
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

end LocalLaw.«山东省».«聊城市».«草案征求意见»


/- 《聊城市制定地方性法规条例》
聊城市人民代表大会 · 索引公布日 2017-03-30，施行日 2017-03-30
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824e3e06735
-/

namespace LocalLaw.«山东省».«聊城市».«聊城市制定地方性法规条例».Extra9

/- 原文
第九条　制定地方性法规，对上位法已经明确规定的内容，一般不作重复性规定。
-/

/- 制定地方性法规时，上位法已明确规定的内容。对已有明确上位法规定的拟订内容，一般不作重复性规定。以通常情形为前提。 -/
def ordinaryDuplicationIssue (superiorLawClear repeatsContent : Bool) : Bool :=
  superiorLawClear && repeatsContent

theorem ordinaryDraftAvoidsDuplication (repeatsContent : Bool) :
    ordinaryDuplicationIssue true repeatsContent = repeatsContent := rfl

example : ordinaryDuplicationIssue true true = true := by decide
example : ordinaryDuplicationIssue true false = false := by decide
example : ordinaryDuplicationIssue false true = false := by decide

end LocalLaw.«山东省».«聊城市».«聊城市制定地方性法规条例».Extra9

import Std

/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
按索引 2025-10-15 公布版本，2025-10-15 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«湖南省».«常德市».«草案征求意见»

/- 原文 · 第二十七条
第二十七条　列入常务委员会会议议程的地方性法规案，常务委员会法制工作委员会应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等通过常德人大网向社会公布，广泛征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。征求意见的情况应当向社会通报。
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

end LocalLaw.«湖南省».«常德市».«草案征求意见»


/- 《常德市人民代表大会及其常务委员会制定地方性法规条例》
常德市人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a962b063a5208
-/

namespace LocalLaw.«湖南省».«常德市».«常德市人民代表大会及其常务委员会制定地方性法规条例».Extra46

/- 原文
第四十六条　市人民代表大会及其常务委员会制定的地方性法规的修改和废止程序，适用本条例第二、三、四章的有关规定。
-/

/- 市级地方性法规修改、废止程序的章节指向。市人大及其常委会所制定的地方性法规，在修改或废止时适用本条例第二、三、四章的有关规定。 -/
inductive EnactingBody where
  | municipalCongress | standingCommittee | other
deriving DecidableEq

inductive Procedure where
  | amend | repeal | other
deriving DecidableEq

def referredChapters (body : EnactingBody) (isLocalRegulation : Bool)
    (procedure : Procedure) : List Nat :=
  match body, isLocalRegulation, procedure with
  | .municipalCongress, true, .amend
  | .municipalCongress, true, .repeal
  | .standingCommittee, true, .amend
  | .standingCommittee, true, .repeal => [2, 3, 4]
  | _, _, _ => []

theorem amendmentOrRepealRefersToChaptersTwoThroughFour
    (body : EnactingBody) (isLocalRegulation : Bool) (procedure : Procedure) :
    referredChapters body isLocalRegulation procedure = [2, 3, 4] ↔
      (body = .municipalCongress ∨ body = .standingCommittee) ∧
      isLocalRegulation = true ∧ (procedure = .amend ∨ procedure = .repeal) := by
  cases body <;> cases isLocalRegulation <;> cases procedure <;> decide

example : referredChapters .standingCommittee true .repeal = [2, 3, 4] := by decide
example : referredChapters .municipalCongress true .other = [] := by decide
example : referredChapters .other true .amend = [] := by decide

end LocalLaw.«湖南省».«常德市».«常德市人民代表大会及其常务委员会制定地方性法规条例».Extra46

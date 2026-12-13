import Std

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
按索引 2025-04-01 公布版本，2025-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«山西省».«运城市».«草案征求意见»

/- 原文 · 第五十条
第五十条　列入常务委员会会议议程的法规案，应当在常务委员会会议第一次审议并修改后，将法规草案在新闻媒体上公布，征求意见，但是经主任会议决定不公布的除外；征求意见的时间一般不少于三十日。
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

end LocalLaw.«山西省».«运城市».«草案征求意见»


/- 《运城市人民代表大会及其常务委员会立法条例》
运城市人民代表大会常务委员会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
-/

namespace LocalLaw.«山西省».«运城市».«运城市人民代表大会及其常务委员会立法条例».Extra18

/- 原文
第十八条　立法规划和年度立法计划中的项目一般分为正式项目和预备项目。年度立法计划的正式项目的内容一般包括：项目名称、提案人、起草单位、送审时间等。
-/

/- 规划及年度计划项目。正式与预备为一般项目类别，年度正式项目通常记载所列四项信息。 -/
inductive PlannedProjectKind where
  | formal | preparatory
  deriving DecidableEq
inductive FormalProjectField where
  | projectName | sponsor | draftingBody | submissionTime
  deriving DecidableEq
def usualProjectKinds : List PlannedProjectKind := [.formal, .preparatory]
def usualAnnualFields : PlannedProjectKind → List FormalProjectField
  | .formal => [.projectName, .sponsor, .draftingBody, .submissionTime]
  | .preparatory => []
theorem submissionTimeListedForFormalProject :
    FormalProjectField.submissionTime ∈ usualAnnualFields .formal := by decide
example : PlannedProjectKind.preparatory ∈ usualProjectKinds := by decide
example : FormalProjectField.submissionTime ∉ usualAnnualFields .preparatory := by decide

/- 原文
第三十四条　经市人民代表大会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，应当按照本章规定的程序重新提出。
-/

/- 未获通过法规案的重新提出。全体会议表决未通过且提案人认为必须制定时，应依本章程序重新提出。 -/
inductive PlenaryVote where
  | passed | failed | notHeld
def mustResubmitUnderChapter (vote : PlenaryVote) (sponsorDeemsNecessary : Bool) : Bool :=
  match vote with
  | .failed => sponsorDeemsNecessary
  | _ => false
theorem failedVoteAndNecessityRequiresResubmission :
    mustResubmitUnderChapter .failed true = true := rfl
example : mustResubmitUnderChapter .failed false = false := rfl
example : mustResubmitUnderChapter .passed true = false := rfl

end LocalLaw.«山西省».«运城市».«运城市人民代表大会及其常务委员会立法条例».Extra18

import Std

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
按索引 2024-10-02 公布版本，2024-10-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«福建省».«三明市».«草案征求意见»

/- 原文 · 第四十一条
第四十一条　列入常务委员会会议议程的法规案，应当将法规草案在三明人大网站或者《三明日报》等媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。征求意见的时间一般不少于三十日。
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

end LocalLaw.«福建省».«三明市».«草案征求意见»


/- 《三明市人民代表大会及其常务委员会立法条例》
三明市人民代表大会 · 索引公布日 2024-10-02，施行日 2024-10-02
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
-/

namespace LocalLaw.«福建省».«三明市».«三明市人民代表大会及其常务委员会立法条例».Extra7

/- 原文
第七条　常务委员会通过编制立法规划、年度立法计划等形式，对立法工作进行统筹安排。
-/

/- 市人大常委会统筹立法工作的明列形式。编制立法规划或年度立法计划均属于条文列举的统筹形式，其他形式由输入另行标明。 -/
def legislativeCoordinationForm (legislativeProgram annualPlan otherCoordinationForm : Bool) : Bool :=
  legislativeProgram || annualPlan || otherCoordinationForm

theorem annualPlanIsCoordinationForm (program other : Bool) :
    legislativeCoordinationForm program true other = true := by
  cases program <;> rfl

example : legislativeCoordinationForm true false false = true := by decide
example : legislativeCoordinationForm false false false = false := by decide

/- 原文
第三十一条　交付市人民代表大会全体会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入会议议程，并提请市人民代表大会审议决定。
-/

/- 市人民代表大会全体会议表决未获通过的法规案。未获通过且提案人认为必须制定时，可依本条例程序向市人大重提；主席团决定是否列入议程，列入后提请市人大审议决定。 -/
def mayResubmitDraft (failedPlenaryVote proposerDeemsNecessary followsResubmissionProcedure : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary && followsResubmissionProcedure

def submitDraftForAssemblyReview (failedPlenaryVote proposerDeemsNecessary followsResubmissionProcedure
    presidiumIncludesOnAgenda : Bool) : Bool :=
  mayResubmitDraft failedPlenaryVote proposerDeemsNecessary followsResubmissionProcedure &&
    presidiumIncludesOnAgenda

theorem noReviewWithoutPresidiumAgendaDecision (failed necessary procedure : Bool) :
    submitDraftForAssemblyReview failed necessary procedure false = false := by
  simp [submitDraftForAssemblyReview]

example : submitDraftForAssemblyReview true true true true = true := by decide
example : mayResubmitDraft true false true = false := by decide
example : submitDraftForAssemblyReview true true true false = false := by decide

end LocalLaw.«福建省».«三明市».«三明市人民代表大会及其常务委员会立法条例».Extra7

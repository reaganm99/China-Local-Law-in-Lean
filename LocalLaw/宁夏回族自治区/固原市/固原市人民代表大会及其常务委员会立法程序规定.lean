import Std

/- 《固原市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
按索引 2017-04-01 公布版本，2017-04-01 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«草案征求意见»

/- 原文 · 第四十条
第四十条　列入常务委员会会议议程的法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要，印发给常务委员会会议，作为审议参阅资料。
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

end LocalLaw.«宁夏回族自治区».«固原市».«草案征求意见»


/- 《固原市人民代表大会及其常务委员会立法程序规定》
固原市人民代表大会 · 索引公布日 2017-04-01，施行日 2017-04-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307eb47407
-/

namespace LocalLaw.«宁夏回族自治区».«固原市».«固原市人民代表大会及其常务委员会立法程序规定».Extra32

/- 原文
第三十二条　常务委员会会议第一次审议法规案，在全体会议上听取提案人的说明，分组会议进行初步审议。
-/

/- 一次审议的全体与分组会议程序。常委会首次审议时全体会议听取提案人说明，分组初审 -/
def firstStandingCommitteeReading (firstReading plenaryHearsProponent groupPreliminaryReview : Bool) : Bool :=
  firstReading && plenaryHearsProponent && groupPreliminaryReview

theorem firstStandingCommitteeReadingBoundary :
    firstStandingCommitteeReading true true true = true ∧ firstStandingCommitteeReading true true false = false := by decide

example : firstStandingCommitteeReading true true true = true := by decide
example : firstStandingCommitteeReading true true false = false := by decide

/- 原文
第三十三条　常务委员会会议第二次审议法规案，在全体会议上听取法制委员会关于法规草案审议结果的报告，分组会议对法规草案修改稿进行审议。
-/

/- 二次审议的全体与分组会议程序。常委会二次审议时全体会议听取法制委员会结果报告，分组审议修改稿 -/
def secondStandingCommitteeReading (secondReading plenaryHearsLegalCommitteeReport groupReviewsRevisedDraft : Bool) : Bool :=
  secondReading && plenaryHearsLegalCommitteeReport && groupReviewsRevisedDraft

theorem secondStandingCommitteeReadingBoundary :
    secondStandingCommitteeReading true true true = true ∧ secondStandingCommitteeReading true true false = false := by decide

example : secondStandingCommitteeReading true true true = true := by decide
example : secondStandingCommitteeReading true true false = false := by decide

end LocalLaw.«宁夏回族自治区».«固原市».«固原市人民代表大会及其常务委员会立法程序规定».Extra32

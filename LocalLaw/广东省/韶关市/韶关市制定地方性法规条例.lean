import Std

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
按索引 2024-09-30 公布版本，2024-09-30 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«韶关市».«草案征求意见»

/- 原文 · 第四十八条
第四十八条　常务委员会工作机构应当将地方性法规草案发送相关领域的市人民代表大会代表、县（市、区）人大常委会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见。但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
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

end LocalLaw.«广东省».«韶关市».«草案征求意见»


/- 《韶关市制定地方性法规条例》
韶关市人民代表大会 · 索引公布日 2024-09-30，施行日 2024-09-30
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市制定地方性法规条例».Extra36

/- 原文
第三十六条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明；由分组会议对法规草案、有关的专门委员会的审议意见或者常务委员会法制工作机构的初步审查意见进行初步审议。
-/

/- 常委会会议首次审议地方性法规案。全体会议听取提案人说明，分组会议初审草案，并初审专门委员会审议意见或者常委会法制工作机构初步审查意见。 -/
def a36FirstReviewCompliance
    (plenaryHeardSponsor groupReviewedDraft groupReviewedCommitteeOpinion groupReviewedLegalOfficeOpinion : Bool) : Bool :=
  plenaryHeardSponsor && groupReviewedDraft &&
    (groupReviewedCommitteeOpinion || groupReviewedLegalOfficeOpinion)

theorem a36EitherOpinionSufficesInGroup (plenary groupDraft : Bool) :
    a36FirstReviewCompliance plenary groupDraft true false = (plenary && groupDraft) ∧
    a36FirstReviewCompliance plenary groupDraft false true = (plenary && groupDraft) := by
  simp [a36FirstReviewCompliance]

example : a36FirstReviewCompliance true true false true = true := by decide
example : a36FirstReviewCompliance false true true false = false := by decide
example : a36FirstReviewCompliance true true false false = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市制定地方性法规条例».Extra36

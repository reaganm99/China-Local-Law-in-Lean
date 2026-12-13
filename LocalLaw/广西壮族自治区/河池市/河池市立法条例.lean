import Std

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
按索引 2026-04-02 公布版本，2026-04-02 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«草案征求意见»

/- 原文 · 第四十五条
第四十五条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
各部门、组织和公民提出的意见，由常务委员会法制工作机构研究处理。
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

end LocalLaw.«广西壮族自治区».«河池市».«草案征求意见»


/- 《河池市立法条例》
河池市人民代表大会 · 索引公布日 2026-04-02，施行日 2026-04-02
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
-/

namespace LocalLaw.«广西壮族自治区».«河池市».«河池市立法条例».Extra63

/- 原文
第六十三条　常务委员会公报刊载的地方性法规文本为标准文本。
-/

/- 地方性法规文本的标准文本识别。常务委员会公报刊载的地方性法规文本为标准文本。 -/
def isStandardTextUnderArticle63
    (isLocalRegulationText publishedInStandingCommitteeGazette : Bool) : Bool :=
  isLocalRegulationText && publishedInStandingCommitteeGazette

theorem standingCommitteeGazetteConfersStandardStatus
    (isLocalRegulationText publishedInStandingCommitteeGazette : Bool) :
    isStandardTextUnderArticle63 isLocalRegulationText publishedInStandingCommitteeGazette = true ↔
      isLocalRegulationText = true ∧ publishedInStandingCommitteeGazette = true := by
  cases isLocalRegulationText <;> cases publishedInStandingCommitteeGazette <;>
    simp [isStandardTextUnderArticle63]

example : isStandardTextUnderArticle63 true true = true := by decide
example : isStandardTextUnderArticle63 true false = false := by decide
example : isStandardTextUnderArticle63 false true = false := by decide

end LocalLaw.«广西壮族自治区».«河池市».«河池市立法条例».Extra63

import Std

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
按索引 2025-08-09 公布版本，2025-08-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«草案征求意见»

/- 原文 · 第五十一条
第五十一条　列入常务委员会会议议程的法规案，常务委员会法制工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在玉林人大网、新闻媒体上公布，向社会公开征求意见，但是经主任会议决定不公布的除外。
向社会公开征求意见的时间一般不少于三十日。
向社会公开征求意见的情况，由常务委员会法制工作机构收集并研究处理。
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

end LocalLaw.«广西壮族自治区».«玉林市».«草案征求意见»


/- 《玉林市立法条例》
玉林市人民代表大会 · 索引公布日 2025-08-09，施行日 2025-08-09
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市立法条例».Extra72

/- 原文
第七十二条　在常务委员会公报上刊登的地方性法规文本为标准文本。
-/

/- 常务委员会公报刊登的地方性法规文本。地方性法规文本在常务委员会公报刊登的，该版本即为标准文本。模型将文件类别和刊登载体分别作为条件。 -/
inductive TextCategory where
  | localRegulation
  | other
  deriving DecidableEq

inductive PublicationMedium where
  | standingCommitteeGazette
  | other
  deriving DecidableEq

def qualifiesAsStandardText (category : TextCategory)
    (medium : PublicationMedium) : Prop :=
  category = .localRegulation ∧ medium = .standingCommitteeGazette

theorem localRegulationInStandingCommitteeGazetteQualifiesAsStandard :
    qualifiesAsStandardText .localRegulation .standingCommitteeGazette :=
  ⟨rfl, rfl⟩

example : qualifiesAsStandardText .localRegulation .standingCommitteeGazette :=
  localRegulationInStandingCommitteeGazetteQualifiesAsStandard

example : ¬ qualifiesAsStandardText .localRegulation .other := by
  unfold qualifiesAsStandardText
  decide

example : ¬ qualifiesAsStandardText .other .standingCommitteeGazette := by
  unfold qualifiesAsStandardText
  decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市立法条例».Extra72

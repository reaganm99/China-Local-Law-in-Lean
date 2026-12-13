import Std

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
按索引 2024-10-09 公布版本，2024-10-09 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«广东省».«湛江市».«草案征求意见»

/- 原文 · 第六十二条
第六十二条　常务委员会有关工作机构应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将法规草案及其起草、修改的说明等向社会公布，征求意见，但是经主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
征求意见的情况整理后，可以根据需要印发作为常务委员会会议审议参阅资料。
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

end LocalLaw.«广东省».«湛江市».«草案征求意见»


/- 《湛江市制定地方性法规条例》
湛江市人民代表大会 · 索引公布日 2024-10-09，施行日 2024-10-09
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
-/

namespace LocalLaw.«广东省».«湛江市».«湛江市制定地方性法规条例».Extra20

/- 原文
第二十条　立法规划和立法计划由市人民代表大会常务委员会主任会议（以下简称主任会议）通过。
-/

/- 立法规划及立法计划。两者均由市人大常委会主任会议通过。 -/
inductive LegislativeAgenda where
  | program
  | plan

inductive AgendaReviewBody where
  | municipalStandingCommitteeDirectors
  | other
  deriving DecidableEq

def approvesAgenda (item : LegislativeAgenda)
    (approval : LegislativeAgenda → Option AgendaReviewBody) : Bool :=
  decide (approval item = some .municipalStandingCommitteeDirectors)

theorem directorsApproveBoth (approval : LegislativeAgenda → Option AgendaReviewBody) :
    (approvesAgenda .program approval && approvesAgenda .plan approval) = true ↔
      approval .program = some .municipalStandingCommitteeDirectors ∧
      approval .plan = some .municipalStandingCommitteeDirectors := by
  simp [approvesAgenda]

example : approvesAgenda .plan (fun _ => some .municipalStandingCommitteeDirectors) = true := by decide
example : approvesAgenda .program (fun | .program => some .other | .plan => some .municipalStandingCommitteeDirectors) = false := by decide
example : approvesAgenda .plan (fun _ => none) = false := by decide

/- 原文
第五十条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明和有关专门委员会的审议报告或者常务委员会有关工作机构的初步审查报告；常务委员会分组会议就法规草案的必要性、可行性、合法性、法规案主要问题等进行初步审议。
-/

/- 地方性法规案的常委会第一次审议。全体会议听取提案说明，并听取专门委员会审议报告或常委会工作机构初步审查报告。分组会议初审必要性、可行性、合法性和主要问题等。 -/
def firstReading
    (sponsorExplanation committeeReport staffReport reviewNecessity reviewFeasibility
      reviewLegality reviewMainIssues : Bool) : Bool :=
  sponsorExplanation && (committeeReport || staffReport) &&
    reviewNecessity && reviewFeasibility && reviewLegality && reviewMainIssues

theorem eitherReportWithRequiredReview (committeeReport staffReport : Bool) :
    firstReading true committeeReport staffReport true true true true =
      (committeeReport || staffReport) := by
  cases committeeReport <;> cases staffReport <;> decide

example : firstReading true false true true true true true = true := by decide
example : firstReading true true false true true false true = false := by decide

/- 原文
第七十七条　列入常务委员会会议议程的地方性法规解释案，由常务委员会法制工作机构在会议上作法规解释说明，由分组会议对法规解释草案进行审议。
-/

/- 列入常委会会议议程的地方性法规解释案。常委会法制工作机构在会议上作说明，分组会议审议解释草案。 -/
def meetsInterpretationProcedure
    (onAgenda legalAffairsExplanation groupDeliberation : Bool) : Bool :=
  !onAgenda || (legalAffairsExplanation && groupDeliberation)

theorem scheduledInterpretationRequiresBoth
    (legalAffairsExplanation groupDeliberation : Bool) :
    meetsInterpretationProcedure true legalAffairsExplanation groupDeliberation =
      (legalAffairsExplanation && groupDeliberation) := by
  cases legalAffairsExplanation <;> cases groupDeliberation <;> decide

example : meetsInterpretationProcedure true true true = true := by decide
example : meetsInterpretationProcedure true true false = false := by decide

end LocalLaw.«广东省».«湛江市».«湛江市制定地方性法规条例».Extra20

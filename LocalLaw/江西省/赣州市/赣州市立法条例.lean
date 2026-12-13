import Std

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
按索引 2017-04-06 公布版本，2017-04-06 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«赣州市».«草案征求意见»

/- 原文 · 第四十三条
第四十三条　列入常务委员会会议议程的法规案，常务委员会工作机构应当在常务委员会会议后将法规草案及其起草、修改的说明等在《赣南日报》和赣州人大网站等媒体上向社会公布，征求意见，但是经常务委员会主任会议决定不公布的除外。向社会公开征求意见的时间一般不少于三十日。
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

end LocalLaw.«江西省».«赣州市».«草案征求意见»


/- 《赣州市立法条例》
赣州市人民代表大会 · 索引公布日 2017-04-06，施行日 2017-04-06
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
-/

namespace LocalLaw.«江西省».«赣州市».«赣州市立法条例».Extra57

/- 原文
第五十七条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。
-/

/- 市人民代表大会及其常务委员会未通过或者通过后省人大常委会不批准的法规案。提案人认为必须制定的，可按规定程序向原审议机关重新提出，由该机关对应的主席团或主任会议决定是否列入议程 -/
inductive MunicipalReviewBody
  | congress | standingCommittee
  deriving DecidableEq

inductive AgendaDecider
  | presidium | directorsMeeting
  deriving DecidableEq

def resubmissionDecider (body : MunicipalReviewBody) (municipallyPassed
    provinciallyApproved proposerConsidersNecessary followsProcedure : Bool) :
    Option AgendaDecider :=
  if (!municipallyPassed || !provinciallyApproved) &&
      proposerConsidersNecessary && followsProcedure then
    some (match body with
      | .congress => .presidium
      | .standingCommittee => .directorsMeeting)
  else none

theorem noResubmission_after_approval (body : MunicipalReviewBody)
    (necessary procedure : Bool) :
    resubmissionDecider body true true necessary procedure = none := rfl

example : resubmissionDecider .congress false false true true = some .presidium := by decide

example :
    resubmissionDecider .standingCommittee true false true true = some .directorsMeeting := by
  decide

example : resubmissionDecider .congress true false false true = none := by decide

example : resubmissionDecider .standingCommittee false false true false = none := by decide

/- 原文
第六十一条　修改或者废止地方性法规，按本条例规定的相关程序进行审议、报批、公布。
-/

/- 修改或者废止地方性法规。审议、报批和公布均适用本条例规定的相关程序 -/
inductive LocalRegulationChange
  | amendment | repeal

def changeProcedureMet (_change : LocalRegulationChange)
    (compliantReview compliantApprovalSubmission compliantPublication : Bool) : Bool :=
  compliantReview && compliantApprovalSubmission && compliantPublication

theorem repealRequiresCompliantPublication (review submission : Bool) :
    changeProcedureMet .repeal review submission false = false := by
  cases review <;> cases submission <;> rfl

example : changeProcedureMet .amendment true true true = true := by decide

example : changeProcedureMet .repeal true true false = false := by decide

example : changeProcedureMet .amendment true false true = false := by decide

end LocalLaw.«江西省».«赣州市».«赣州市立法条例».Extra57

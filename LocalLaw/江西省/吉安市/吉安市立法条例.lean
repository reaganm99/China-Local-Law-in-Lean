import Std

/- 《吉安市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
按索引 2017-03-29 公布版本，2017-03-29 施行。依据国家库镜像选录，效力待核。
只处理本条指向的草案公开征求意见。程序阶段、草案类别和其他前提由调用者确认。
“通常”表示适用一般期限。特殊情况、起止日算法、公布渠道和意见反馈另行核实。
-/

namespace LocalLaw.«江西省».«吉安市».«草案征求意见»

/- 原文 · 第四十二条
第四十二条　列入常务委员会会议议程的地方性法规案，应当在常务委员会会议后将地方性法规草案及其起草、修改的说明等向社会公布，征求意见，但是主任会议决定不公布的除外。向社会公布征求意见的时间一般不少于三十日。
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

end LocalLaw.«江西省».«吉安市».«草案征求意见»


/- 《吉安市立法条例》
吉安市人民代表大会 · 索引公布日 2017-03-29，施行日 2017-03-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282344b86553
-/

namespace LocalLaw.«江西省».«吉安市».«吉安市立法条例».Extra60

/- 原文
第六十条　交付市人民代表大会全体会议表决未获得通过，或者虽然获得市人民代表大会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会提出，由主席团决定是否列入市人民代表大会会议议程。
交付市人民代表大会常务委员会会议表决未获得通过，或者虽然获得市人民代表大会常务委员会会议通过但省人民代表大会常务委员会不予批准的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新向市人民代表大会常务委员会提出，由主任会议决定是否列入市人民代表大会常务委员会会议议程。
-/

/- 法规案重新提出程序。原表决未通过或原会议通过但省人大常委会不予批准，且提案人认为必须制定时，可以依程序向原审议机关重新提出。市人大主席团或市人大常委会主任会议决定是否列入本机关会议议程。 -/
inductive CityLegislativeBody where
  | peoplesCongress
  | standingCommittee

inductive OriginalBillOutcome where
  | failedVote
  | passedButProvinceStandingCommitteeRefusedApproval
  | other

inductive AgendaDecider where
  | presidium
  | directorsMeeting

def resubmittedBillAgendaDecider (originalBody : CityLegislativeBody)
    (outcome : OriginalBillOutcome) (sponsorFindsNecessary followsPrescribedProcedure : Bool) :
    Option AgendaDecider :=
  if sponsorFindsNecessary && followsPrescribedProcedure then
    match outcome, originalBody with
    | .other, _ => none
    | _, .peoplesCongress => some .presidium
    | _, .standingCommittee => some .directorsMeeting
  else none

theorem rejectedStandingCommitteeBillReturnsToDirectors :
    resubmittedBillAgendaDecider .standingCommittee
      .passedButProvinceStandingCommitteeRefusedApproval true true =
      some .directorsMeeting := rfl

example : resubmittedBillAgendaDecider .peoplesCongress .failedVote true true =
    some .presidium := rfl
example : resubmittedBillAgendaDecider .standingCommittee .failedVote false true = none := rfl
example : resubmittedBillAgendaDecider .peoplesCongress .other true true = none := rfl

end LocalLaw.«江西省».«吉安市».«吉安市立法条例».Extra60

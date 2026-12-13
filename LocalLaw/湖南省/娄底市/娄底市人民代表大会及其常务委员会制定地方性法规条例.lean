import Std

/- 《娄底市人民代表大会及其常务委员会制定地方性法规条例》
娄底市人民代表大会 · 索引公布日 2020-04-08，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a798df40268c
-/

namespace LocalLaw.«湖南省».«娄底市».«娄底市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
-/

/- 条例适用范围。以办理机关和地方性法规制定、修改、废止、解释及其相关活动确定是否适用。 -/
inductive LegislativeBody where
  | cityCongress | standingCommittee | other
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | related | other
def ordinanceApplies (body : LegislativeBody) (activity : LegislativeActivity) : Bool :=
  match body, activity with
  | .other, _ | _, .other => false
  | _, _ => true
theorem standingCommitteeAmendmentApplies : ordinanceApplies .standingCommittee .amend = true := rfl
example : ordinanceApplies .cityCongress .related = true := rfl
example : ordinanceApplies .other .enact = false := rfl

/- 原文
第四十四条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 未通过法规案的重新提出和议程决定。会议表决未通过且提案人认为必须制定的，可以依规定程序重提，是否列入议程由主席团或主任会议决定。 -/
inductive VoteForum where
  | cityCongress | standingCommittee
inductive AgendaDecider where
  | presidium | chairpersonsMeeting
  deriving DecidableEq
def resubmissionDecider (forum : VoteForum) (voteFailed proposerDeemsNecessary followsProcedure : Bool) :
    Option AgendaDecider :=
  if voteFailed && proposerDeemsNecessary && followsProcedure then
    match forum with
    | .cityCongress => some .presidium
    | .standingCommittee => some .chairpersonsMeeting
  else none
theorem failedBillRequiresAgendaDecision :
    resubmissionDecider .cityCongress true true true = some .presidium := rfl
example : resubmissionDecider .standingCommittee true true true = some .chairpersonsMeeting := rfl
example : resubmissionDecider .cityCongress true true false = none := rfl

end LocalLaw.«湖南省».«娄底市».«娄底市人民代表大会及其常务委员会制定地方性法规条例»

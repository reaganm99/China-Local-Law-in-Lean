import Std

/- 《岳阳市人民代表大会及其常务委员会制定地方性法规条例》
岳阳市人民代表大会 · 索引公布日 2024-12-17，施行日 2024-12-17
https://flk.npc.gov.cn/detail?id=ff808181927f0931019449045ae90af2
-/

namespace LocalLaw.«湖南省».«岳阳市».«岳阳市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
-/

/- 地方立法活动适用范围。市人大及其常委会的地方性法规制定、修改、废止、解释及相关活动适用 -/
inductive LegislativeActor where
  | congress | standingCommittee | other

inductive LegislativeActivity where
  | enactment | amendment | repeal | interpretation | related | unrelated

def legislationOrdinanceApplies (actor : LegislativeActor) (activity : LegislativeActivity) : Bool :=
  match actor, activity with
  | .other, _ | _, .unrelated => false
  | _, _ => true

theorem committeeInterpretationCovered :
    legislationOrdinanceApplies .standingCommittee .interpretation = true := rfl

example : legislationOrdinanceApplies .congress .amendment = true := rfl
example : legislationOrdinanceApplies .other .enactment = false := rfl

/- 原文
第四十六条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 未获通过的法规案重新提出。全会表决未通过且提案人认为必须制定时可依程序重新提出 -/
def mayResubmit (failedPlenaryVote proposerDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && proposerDeemsNecessary

theorem necessityRequiredForResubmission (failedPlenaryVote : Bool) :
    mayResubmit failedPlenaryVote false = false := by
  cases failedPlenaryVote <;> rfl

example : mayResubmit true true = true := rfl
example : mayResubmit false true = false := rfl

end LocalLaw.«湖南省».«岳阳市».«岳阳市人民代表大会及其常务委员会制定地方性法规条例»

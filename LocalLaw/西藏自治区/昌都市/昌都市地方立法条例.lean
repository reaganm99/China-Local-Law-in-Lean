import Std

/- 《昌都市地方立法条例》
昌都市人民代表大会 · 索引公布日 2025-05-30，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
-/

namespace LocalLaw.«西藏自治区».«昌都市».«昌都市地方立法条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规以及其他相关立法活动，适用本条例。
-/

/- 适用范围。本条例适用于市人大及其常委会的有关地方立法活动 -/
inductive LegislativeActor where
  | congress | standingCommittee | other
  deriving DecidableEq
inductive LegislativeActivity where
  | enact | amend | repeal | interpret | relatedLegislation | unrelated
  deriving DecidableEq
def legislationCovered (actor : LegislativeActor) (activity : LegislativeActivity) : Bool :=
  actor != .other && activity != .unrelated
theorem committeeInterpretationCovered : legislationCovered .standingCommittee .interpret = true := by decide
example : legislationCovered .congress .repeal = true := by decide
example : legislationCovered .other .enact = false := by decide

/- 原文
第二十三条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以根据市人民代表大会及其常务委员会审议时提出的意见进行修改后，按照本条例规定的程序重新提出，由主席团或者主任会议决定是否列入会议议程。
-/

/- 未获通过的法规案。提案人认为必须制定时，可依审议意见修改并按程序重新提出，议程由有权会议决定 -/
def mayResubmit (failedVote consideredNecessary revisedForReview followedProcedure : Bool) : Bool :=
  failedVote && consideredNecessary && revisedForReview && followedProcedure
inductive AgendaAuthority where
  | presidium | chairpersonsMeeting | proposer
  deriving DecidableEq
def mayDecideAgenda (authority : AgendaAuthority) : Bool := authority != .proposer
theorem properProcedureRequired (failed necessary revised : Bool) :
    mayResubmit failed necessary revised false = false := by simp [mayResubmit]
example : mayResubmit true true true true = true := by decide
example : mayResubmit true true false true = false := by decide
example : mayDecideAgenda .presidium = true := by decide
example : mayDecideAgenda .proposer = false := by decide

end LocalLaw.«西藏自治区».«昌都市».«昌都市地方立法条例»

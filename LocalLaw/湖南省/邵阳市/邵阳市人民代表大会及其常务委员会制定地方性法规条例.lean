import Std

/- 《邵阳市人民代表大会及其常务委员会制定地方性法规条例》
邵阳市人民代表大会 · 索引公布日 2025-01-24，施行日 2025-01-24
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901951d83f3c06454
-/

namespace LocalLaw.«湖南省».«邵阳市».«邵阳市人民代表大会及其常务委员会制定地方性法规条例»

/- 原文
第二条　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及其相关活动，适用本条例。
-/

/- 适用范围中的立法主体及事项。市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规及相关活动适用本条例。 -/
def activityWithinScope (cityCongressOrStandingCommittee localLegislationActivity : Bool) : Bool :=
  cityCongressOrStandingCommittee && localLegislationActivity

theorem activityWithinScopeNeedsLocalLegislationActivity (cityCongressOrStandingCommittee : Bool) :
    activityWithinScope cityCongressOrStandingCommittee false = false := by
  cases cityCongressOrStandingCommittee <;> rfl

example : activityWithinScope true true = true := by decide
example : activityWithinScope true false = false := by decide

/- 原文
第四十七条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、主任会议决定是否列入会议议程。
-/

/- 未通过法规案重新提出的条件。经全体会议表决未通过的法规案，提案人认为必须制定的，可以按条例规定程序重新提出。 -/
def mayReintroduceUnderProcedure (failedPlenaryVote sponsorDeemsNecessary : Bool) : Bool :=
  failedPlenaryVote && sponsorDeemsNecessary

theorem mayReintroduceUnderProcedureNeedsSponsorDeemsNecessary (failedPlenaryVote : Bool) :
    mayReintroduceUnderProcedure failedPlenaryVote false = false := by
  cases failedPlenaryVote <;> rfl

example : mayReintroduceUnderProcedure true true = true := by decide
example : mayReintroduceUnderProcedure true false = false := by decide

end LocalLaw.«湖南省».«邵阳市».«邵阳市人民代表大会及其常务委员会制定地方性法规条例»

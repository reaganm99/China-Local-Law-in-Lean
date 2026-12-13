import Std

/- 《荆州市人民代表大会及其常务委员会立法条例》
荆州市人民代表大会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476132a775c2
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市人民代表大会及其常务委员会立法条例»

/- 原文
第五十五条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出法规案，由主席团、主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 表决未通过的法规案重新提出、议程决定与审议机关。法规案交付全体会议表决未获通过，且提案人认为必须制定该法规的，可以按本条例规定的程序重新提出；由主席团或主任会议决定是否列入会议议程。未获市人民代表大会通过的，应当提请市人民代表大会审议决定。 -/
inductive Article55Meeting where
  | congress
  | standingCommittee
  deriving DecidableEq

inductive Article55AgendaDecisionMaker where
  | presidium
  | chairsMeeting
  | other
  deriving DecidableEq

def article55MayReintroduce
    (failedAtPlenaryVote proposerConsidersNecessary followsPrescribedProcedure : Bool) : Bool :=
  failedAtPlenaryVote && proposerConsidersNecessary && followsPrescribedProcedure

def article55MayDecideAgenda (decisionMaker : Article55AgendaDecisionMaker) : Bool :=
  decide (decisionMaker = .presidium) || decide (decisionMaker = .chairsMeeting)

def article55ReviewRequirementMet (priorMeeting reviewMeeting : Article55Meeting) : Bool :=
  !decide (priorMeeting = .congress) || decide (reviewMeeting = .congress)

def article55ResubmissionMeetsRequirements
    (failedAtPlenaryVote proposerConsidersNecessary followsPrescribedProcedure : Bool)
    (decisionMaker : Article55AgendaDecisionMaker)
    (priorMeeting reviewMeeting : Article55Meeting) : Bool :=
  article55MayReintroduce failedAtPlenaryVote proposerConsidersNecessary followsPrescribedProcedure &&
    article55MayDecideAgenda decisionMaker &&
    article55ReviewRequirementMet priorMeeting reviewMeeting

theorem article55CongressRejectionRequiresCongressReview
    (failed necessary follows : Bool) (decisionMaker : Article55AgendaDecisionMaker) :
    article55ResubmissionMeetsRequirements failed necessary follows decisionMaker
      .congress .standingCommittee = false := by
  simp [article55ResubmissionMeetsRequirements, article55ReviewRequirementMet]

example : article55ResubmissionMeetsRequirements true true true .presidium
    .congress .congress = true := by decide

example : article55ResubmissionMeetsRequirements true false true .chairsMeeting
    .standingCommittee .standingCommittee = false := by decide

example : article55ResubmissionMeetsRequirements true true true .other
    .congress .congress = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市人民代表大会及其常务委员会立法条例»

import Std

/- 《大同市地方立法条例》
大同市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161287a54f53709
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
-/

namespace LocalLaw.«山西省».«大同市».«大同市地方立法条例»

/- 原文
第七条　在市人民代表大会闭会期间，市人民代表大会常务委员会可以对市人民代表大会制定的地方性法规进行补充和修改，但不得同该法规的基本原则相抵触。
-/

/- 常委会补充或修改市人民代表大会制定的地方性法规。把闭会、法规制定主体及与基本原则相容纳入本条权限判断。 -/
def StandingCommitteeAmendment (inRecess enactedByCongress conflictsWithPrinciples : Bool) :
    Prop :=
  inRecess = true ∧ enactedByCongress = true ∧ conflictsWithPrinciples = false

theorem conflictingAmendmentDisallowed (recess enactedByCongress : Bool) :
    ¬ StandingCommitteeAmendment recess enactedByCongress true := by
  intro h
  exact Bool.noConfusion h.2.2

example : StandingCommitteeAmendment true true false := by unfold StandingCommitteeAmendment; decide
example : ¬ StandingCommitteeAmendment true true true := by unfold StandingCommitteeAmendment; decide
example : ¬ StandingCommitteeAmendment false true false := by unfold StandingCommitteeAmendment; decide

/- 原文
第五十二条　交付市人民代表大会或其常务委员会全体会议表决未获得通过的地方性法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团或主任会议决定是否列入会议议程。
未获得市人民代表大会通过又重新提出的地方性法规案，应当继续提请市人民代表大会审议决定。
-/

/- 表决未通过的法规案重新提出。重新提出的条件包括全体会议表决未通过、提案人认为须制定且遵循规定程序。将大会表决未通过时的继续审议机关单独建模。 -/
def MayResubmit (failedPlenaryVote proposerDeemsNecessary followsProcedure : Bool) :
    Prop :=
  failedPlenaryVote = true ∧ proposerDeemsNecessary = true ∧ followsProcedure = true

def RequiresCongressReview (rejectedByCongress failedPlenaryVote proposerDeemsNecessary
    followsProcedure resubmitted : Bool) : Prop :=
  rejectedByCongress = true ∧
    MayResubmit failedPlenaryVote proposerDeemsNecessary followsProcedure ∧
    resubmitted = true

theorem congressRejectionRequiresCongressReview
    (failed necessary procedure : Bool) (h : MayResubmit failed necessary procedure) :
    RequiresCongressReview true failed necessary procedure true :=
  ⟨rfl, h, rfl⟩

example : RequiresCongressReview true true true true true := by unfold RequiresCongressReview MayResubmit; decide
example : ¬ RequiresCongressReview false true true true true := by unfold RequiresCongressReview MayResubmit; decide
example : ¬ MayResubmit true true false := by unfold MayResubmit; decide

end LocalLaw.«山西省».«大同市».«大同市地方立法条例»

import Std

/- 《贺州市立法条例》
贺州市人民代表大会 · 索引公布日 2026-08-06，施行日 2026-08-06
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
-/

namespace LocalLaw.«广西壮族自治区».«贺州市».«贺州市立法条例»

/- 原文
第二条　本市地方性法规的制定、修改、废止和解释适用本条例。
-/

/- 条例适用范围。本市地方性法规的制定、修改、废止和解释适用本条例 -/
def localLegislativeProcedureApplies (cityLocalRegulation enact amend repeal interpret : Bool) : Bool :=
  cityLocalRegulation && (enact || amend || repeal || interpret)

theorem localInterpretationWithinScope (enact amend repeal : Bool) : localLegislativeProcedureApplies true enact amend repeal true = true := by
  simp [localLegislativeProcedureApplies]

example : localLegislativeProcedureApplies true false false false true = true := by decide
example : localLegislativeProcedureApplies false true true true true = false := by decide

/- 原文
第八条　在市人民代表大会闭会期间，常务委员会可以对市人民代表大会制定的地方性法规进行部分补充和修改，但是不得同该地方性法规的基本原则相抵触。
-/

/- 闭会期间修改权限。闭会期间部分补充修改市人民代表大会制定的法规不得抵触基本原则 -/
def standingCommitteeMayPartiallyAmend (inRecess enactedByCityCongress partialChange conflictsWithPrinciples : Bool) : Bool :=
  inRecess && enactedByCityCongress && partialChange && !conflictsWithPrinciples

theorem conflictBarsRecessAmendment (recess enacted partialChange : Bool) : standingCommitteeMayPartiallyAmend recess enacted partialChange true = false := by
  simp [standingCommitteeMayPartiallyAmend]

example : standingCommitteeMayPartiallyAmend true true true false = true := by decide
example : standingCommitteeMayPartiallyAmend true true true true = false := by decide

/- 原文
第二十三条　向市人民代表大会提出的法规案，在市人民代表大会闭会期间，可以先向常务委员会提出，经常务委员会会议依照本条例第四章规定的有关程序审议后，决定提请市人民代表大会审议的，由常务委员会向大会全体会议作说明，或者由提案人向大会全体会议作说明。
常务委员会依照前款规定审议法规案，应当通过多种形式征求市人民代表大会代表的意见，并将有关情况予以反馈。
-/

/- 法规案前置审议。闭会期间先交常务委员会，依程序审议并决定提请时由常委会或提案人向大会全体说明，审议中须多形式征求代表意见并反馈 -/
def recessBillReviewDuties (initiallyPresentedDuringRecess chapterFourReview submittedToCongress : Bool) : Bool × Bool :=
  (initiallyPresentedDuringRecess && chapterFourReview, initiallyPresentedDuringRecess && chapterFourReview && submittedToCongress)

theorem reviewAndReferralTriggerBothDuties  : recessBillReviewDuties true true true = (true, true) := by
  decide

example : recessBillReviewDuties true true true = (true, true) := by decide
example : recessBillReviewDuties true true false = (true, false) := by decide

/- 原文
第五十条　常务委员会会议表决未获通过的法规案，如果提案人认为必须制定该法规，可以按照本条例规定的程序重新提出，由主任会议决定是否列入会议议程。
-/

/- 法规案重新提出。未获通过而提案人认为必须制定的可依程序重新提出，由主任会议决定是否列入议程 -/
def resubmittedBillAgendaDecision (failedStandingCommitteeVote proposerFindsNecessary resubmittedByProcedure : Bool) : Bool :=
  failedStandingCommitteeVote && proposerFindsNecessary && resubmittedByProcedure

theorem qualifyingResubmissionGoesToChairs  : resubmittedBillAgendaDecision true true true = true := by
  decide

example : resubmittedBillAgendaDecision true true true = true := by decide
example : resubmittedBillAgendaDecision true true false = false := by decide

/- 原文
第五十七条　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会，县（区）人民代表大会常务委员会可以书面向市人民代表大会常务委员会提出地方性法规解释的要求。
-/

/- 提出解释要求。列举机关可以书面向市人民代表大会常务委员会提出解释要求 -/
def qualifyingInterpretationRequest (listedInstitution inWriting addressedToStandingCommittee : Bool) : Bool :=
  listedInstitution && inWriting && addressedToStandingCommittee

theorem oralInterpretationRequestFailsWrittenCondition (institution addressee : Bool) : qualifyingInterpretationRequest institution false addressee = false := by
  simp [qualifyingInterpretationRequest]

example : qualifyingInterpretationRequest true true true = true := by decide
example : qualifyingInterpretationRequest true false true = false := by decide

/- 原文
第五十八条　对地方性法规解释的要求，需要进行解释的，由常务委员会法制工作机构会同有关的专门委员会研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
不需要进行解释的，由常务委员会法制工作机构研究拟定不予解释的意见，由主任会议决定答复要求人。
-/

/- 解释要求的办理。需要解释时联合拟订草案并决定列入常委会议程，无需解释时拟定不予解释意见并决定答复 -/
def interpretationRequestProcedure (requestReceived interpretationNeeded : Bool) : Bool × Bool :=
  (requestReceived && interpretationNeeded, requestReceived && !interpretationNeeded)

theorem unneededInterpretationUsesReplyProcedure  : interpretationRequestProcedure true false = (false, true) := by
  decide

example : interpretationRequestProcedure true true = (true, false) := by decide
example : interpretationRequestProcedure true false = (false, true) := by decide

/- 原文
第六十一条　地方性法规解释与该法规具有同等效力。
-/

/- 法规解释效力。以被解释法规的效力表示该法规解释的效力 -/
def regulationAndInterpretationEffect (regulationEffect : Nat) : Nat × Nat :=
  (regulationEffect, regulationEffect)

theorem interpretationEffectMatchesRegulation (effect : Nat) : (regulationAndInterpretationEffect effect).2 = (regulationAndInterpretationEffect effect).1 := by
  rfl

example : regulationAndInterpretationEffect 3 = (3, 3) := by decide
example : regulationAndInterpretationEffect 3 ≠ (3, 2) := by decide

/- 原文
第七十一条　本条例自公布之日起施行。
-/

/- 施行时间。以同一时间尺度比较日期，本条例自公布之日起施行 -/
def legislationRegulationInForce (publicationDay day : Nat) : Bool :=
  decide (publicationDay ≤ day)

theorem regulationStartsOnPublicationDay (day : Nat) : legislationRegulationInForce day day = true := by
  simp [legislationRegulationInForce]

example : legislationRegulationInForce 10 10 = true := by decide
example : legislationRegulationInForce 10 9 = false := by decide

end LocalLaw.«广西壮族自治区».«贺州市».«贺州市立法条例»

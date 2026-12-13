import Std

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
佳木斯市人民代表大会 · 索引公布日 2025-03-27，施行日 2025-03-27
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市人民代表大会及其常务委员会立法条例»

/- 原文
第五十二条　列入常务委员会审议的法规案，因各方面对制定该法规案的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决满两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该法规案终止审议。
-/

/- 法规案终止审议的两条路径。重大分歧致搁置满两年，或暂不交付表决满两年且未重新列入议程，触发报告和终止审议 -/
def terminationTriggered (majorDisagreementStall voteDeferred relisted : Bool)
    (elapsedYears : Nat) : Bool :=
  decide (2 ≤ elapsedYears) && (majorDisagreementStall || (voteDeferred && !relisted))

theorem returnToAgendaPrecludesDeferredTermination (elapsedYears : Nat) :
    terminationTriggered false true true elapsedYears = false := by
  simp [terminationTriggered]

example : terminationTriggered false true false 2 = true := by decide
example : terminationTriggered true false false 1 = false := by decide

/- 原文
第五十九条　交付市人民代表大会及其常务委员会全体会议表决未获得通过的法规案，如果提案人认为必须制定该地方性法规，可以按照本条例规定的程序重新提出，由主席团、常务委员会主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的法规案，应当提请市人民代表大会审议决定。
-/

/- 重新提出后审议的机关。表决未获通过且提案人认为必须制定的，可以依程序重新提出。市人民代表大会未通过的案应提请该大会审议决定 -/
def mustReferToCongress
    (failedFloorVote proposerDeemsNecessary resubmittedByProcedure failedAtCongress : Bool) : Bool :=
  failedFloorVote && proposerDeemsNecessary && resubmittedByProcedure && failedAtCongress

theorem failedCongressBillReturnsToCongress (resubmittedByProcedure : Bool) :
    mustReferToCongress true true resubmittedByProcedure true = resubmittedByProcedure := by
  simp [mustReferToCongress]

example : mustReferToCongress true true true true = true := by decide
example : mustReferToCongress true true true false = false := by decide

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市人民代表大会及其常务委员会立法条例»

import Std

/- 《宁波市制定地方性法规条例》
宁波市人民代表大会 · 索引公布日 2017-06-09，施行日 2017-07-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市制定地方性法规条例»

/- 原文
第三十六条　地方性法规案的调整事项较为单一或者只作部分修改，且各方面意见比较一致的，经主任会议决定，可以经过一次常务委员会会议审议后即交付表决。
实行一次审议的地方性法规案，在常务委员会全体会议上听取提案人的说明和法制委员会关于地方性法规草案审议结果的报告，由分组会议进行审议。提案人为法制委员会的，在全体会议上不再听取法制委员会关于地方性法规草案审议结果的报告。
-/

/- 第一款。调整事项较为单一或者只作部分修改，且意见比较一致并经主任会议决定时，可一次审议后交付表决 -/
def eligibleForSingleReview (narrow partialAmendment consistent approved : Bool) : Bool :=
  (narrow || partialAmendment) && consistent && approved

theorem partialAmendmentEligible (narrow : Bool) :
    eligibleForSingleReview narrow true true true = true := by
  cases narrow <;> decide

example : eligibleForSingleReview true false true true = true := by decide
example : eligibleForSingleReview true true true false = false := by decide
example : eligibleForSingleReview false false true true = false := by decide

/- 原文
第四十七条　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，由主任会议向常务委员会报告，该地方性法规案终止审议。
-/

/- 审议终止的两项条件。对已进入常委会审议的法规案，以月计的两年门槛分别适用于因重大意见分歧搁置审议及暂缓表决后未再次列入审议议程 -/
def reviewTerminationRequired (underReview : Bool)
    (shelvedForMajorDisagreement voteDeferred agendaNotRescheduled : Bool)
    (monthsShelved monthsSinceDeferral : Nat) : Bool :=
  underReview &&
    ((shelvedForMajorDisagreement && decide (24 ≤ monthsShelved)) ||
      (voteDeferred && agendaNotRescheduled && decide (24 ≤ monthsSinceDeferral)))

theorem deferredVoteReachesThreshold (disagreement : Bool) (shelvedMonths : Nat) :
    reviewTerminationRequired true disagreement true true shelvedMonths 24 = true := by
  cases disagreement <;> simp [reviewTerminationRequired]

example : reviewTerminationRequired true true false false 24 0 = true := by decide
example : reviewTerminationRequired true false true true 0 23 = false := by decide
example : reviewTerminationRequired true false true false 0 24 = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市制定地方性法规条例»

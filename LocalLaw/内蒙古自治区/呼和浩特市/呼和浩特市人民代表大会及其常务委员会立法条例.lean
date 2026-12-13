import Std

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
呼和浩特市人民代表大会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会及其常务委员会立法条例»

/- 原文
第三十五条　常务委员会会议第一次审议地方性法规案，在全体会议上听取提案人的说明，由分组会议进行审议。
提案人的说明应当阐明立法的目的、依据、必要性、法规规范的主要内容、对重大问题的协调情况和起草过程。
-/

/- 常委会首次审议的会务安排。全体会议听取提案人说明，并由分组会议审议。 -/
def firstReviewProcedure (plenaryHearsSponsor groupReviews : Bool) : Bool :=
  plenaryHearsSponsor && groupReviews

theorem firstReviewRequiresGroupReview (plenaryHearsSponsor : Bool) :
    firstReviewProcedure plenaryHearsSponsor false = false := by
  simp [firstReviewProcedure]

example : firstReviewProcedure true true = true := by decide
example : firstReviewProcedure true false = false := by decide

/- 原文
第五十七条　交付市人民代表大会及其常务委员会全体会议表决未获通过的地方性法规案，如果提案人认为必须制定该地方性法规的，可以按照本条例规定的程序重新提出，由主席团或者常务委员会主任会议决定是否列入会议议程；其中，未获得市人民代表大会通过的地方性法规案，应当提请市人民代表大会审议决定。
-/

/- 未获通过的地方性法规案重新提出。法规案未获通过且提案人认为必须制定时，可以按规定程序重新提出。 -/
def resubmissionAvailable (voteFailed sponsorFindsNecessary followsProcedure : Bool) : Bool :=
  voteFailed && sponsorFindsNecessary && followsProcedure

theorem resubmissionRequiresNecessity (voteFailed followsProcedure : Bool) :
    resubmissionAvailable voteFailed false followsProcedure = false := by
  simp [resubmissionAvailable]

example : resubmissionAvailable true true true = true := by decide
example : resubmissionAvailable true false true = false := by decide
example : resubmissionAvailable true true false = false := by decide

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市人民代表大会及其常务委员会立法条例»

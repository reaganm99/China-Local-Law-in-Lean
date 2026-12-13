import Std

/- 《贵阳市地方立法条例》
贵阳市人民代表大会 · 索引公布日 2025-04-01，施行日 2025-04-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
-/

namespace LocalLaw.«贵州省».«贵阳市».«贵阳市地方立法条例»

/- 原文
第四十六条　交付表决未获通过的法规案，如果提案人认为应当制定法规，可以按照规定程序重新提出，由主席团或者主任会议决定是否列入会议议程。
-/

/- 全文。未通过法规案可依法重提，是否列议程由主席团或主任会议决定。 -/
def failedBillResubmission46 (voteFailed sponsorDeemsNecessary procedureFollowed presidiumDecision chairsMeetingDecision : Bool) : Bool := voteFailed && sponsorDeemsNecessary && procedureFollowed && (presidiumDecision || chairsMeetingDecision)
theorem failedBillResubmission46Positive : failedBillResubmission46 true true true false true = true := rfl
example : failedBillResubmission46 true true true false true = true := rfl
example : failedBillResubmission46 true true true false false = false := rfl

end LocalLaw.«贵州省».«贵阳市».«贵阳市地方立法条例»

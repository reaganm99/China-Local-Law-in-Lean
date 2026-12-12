import Std

/- 《广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2024-11-28
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec7f3385b1b
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定»

/- 原文
第十条　人民代表大会常务委员应当发挥人大代表和常务委员会组成人员的作用，采取多种形式听取相关人大代表、常务委员会组成人员和社会公众的意见。对专业性技术性较强的重大事项，应当组织相关专家、智库、专业机构进行深入论证和评估。对存在重大意见分歧或者涉及利益关系重大调整的事项，应当召开听证会听取各方面意见。
-/

/- 重大事项听证。存在重大意见分歧或者涉及利益关系重大调整时，应召开听证会。 -/
def hearingRequired (majorDisagreement majorInterestAdjustment : Bool) : Bool :=
  majorDisagreement || majorInterestAdjustment

theorem eitherConditionRequiresHearing (majorDisagreement majorInterestAdjustment : Bool)
    (trigger : majorDisagreement = true ∨ majorInterestAdjustment = true) :
    hearingRequired majorDisagreement majorInterestAdjustment = true := by
  rcases trigger with h | h
  · simp [hearingRequired, h]
  · simp [hearingRequired, h]

example : hearingRequired false true = true := by decide
example : hearingRequired false false = false := by decide

/- 原文
第十一条　提请人民代表大会常务委员会讨论、决定的重大事项议案、报告，应当在常务委员会会议举行的三十日前报送常务委员会，因特殊情况需要临时报告的除外。
-/

/- 重大事项议案或报告的报送期限。一般至少提前三十日报送；特殊情况需要临时报告的除外。 -/
def submissionTimingMet (daysBefore : Nat) (specialTemporaryReport : Bool) : Bool :=
  decide (30 ≤ daysBefore) || specialTemporaryReport

theorem shortNoticeRequiresSpecialReport (daysBefore : Nat) (shortNotice : daysBefore < 30)
    (specialTemporaryReport : Bool) :
    submissionTimingMet daysBefore specialTemporaryReport = specialTemporaryReport := by
  simp [submissionTimingMet, Nat.not_le_of_gt shortNotice]

example : submissionTimingMet 30 false = true := by decide
example : submissionTimingMet 29 false = false := by decide
example : submissionTimingMet 0 true = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区各级人民代表大会常务委员会讨论决定重大事项的规定»

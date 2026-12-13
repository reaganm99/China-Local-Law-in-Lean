import Std

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2025-03-27，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第十五条　代表在会议期间审议议案和报告时，可以向本级有关国家机关提出询问，有关国家机关应当派负责人或者负责人员到会听取意见、回答询问。
-/

/- 会议审议期间的询问权。代表须在会议期间审议议案或报告时向本级有关国家机关提出询问 -/
def inquiryAllowed (duringSession reviewingMotion reviewingReport relevantSameLevelAgency : Bool) : Bool :=
  duringSession && (reviewingMotion || reviewingReport) && relevantSameLevelAgency

theorem inquiryAllowedDuringReview (motion report : Bool)
    (review : (motion || report) = true) :
    inquiryAllowed true motion report true = true := by
  simpa only [inquiryAllowed, Bool.true_and, Bool.and_true] using review

example : inquiryAllowed true false true true = true := by decide
example : inquiryAllowed true true false false = false := by decide
example : inquiryAllowed false true false true = false := by decide

/- 原文
第三十条　经过本级人民代表大会五分之一以上代表提议，可以临时召集本级人民代表大会会议。
-/

/- 临时召集的代表提议门槛。本级代表提议人数达到全体代表人数的五分之一即可依本条临时召集会议 -/
def meetsConveningThreshold (proposers totalRepresentatives : Nat) : Bool :=
  decide (totalRepresentatives ≤ 5 * proposers)

theorem oneFifthMeetsConveningThreshold (proposers : Nat) :
    meetsConveningThreshold proposers (5 * proposers) = true := by
  simp [meetsConveningThreshold]

example : meetsConveningThreshold 10 50 = true := by decide
example : meetsConveningThreshold 10 51 = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

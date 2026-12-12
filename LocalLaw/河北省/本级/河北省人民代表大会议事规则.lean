import Std

/- 《河北省人民代表大会议事规则》
河北省人民代表大会 · 索引公布日 2024-01-24，施行日 2024-01-24
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会议事规则»

/- 原文
第五十七条　省人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
主席团或者十分之一以上的代表书面联名，可以提议组织关于特定问题的调查委员会，由主席团提请大会全体会议决定。
-/

/- 提议组织特定问题调查委员会。主席团可以提议，代表提议须有十分之一以上代表书面联名 -/
inductive InquiryProposalSource where
  | presidium
  | delegates (writtenSignatures : Nat)

def inquiryProposalEligible (totalDelegates : Nat) : InquiryProposalSource → Bool
  | .presidium => true
  | .delegates writtenSignatures =>
    decide (0 < totalDelegates ∧ writtenSignatures ≤ totalDelegates ∧
      totalDelegates ≤ 10 * writtenSignatures)

theorem oneTenthWrittenSignaturesSuffice (writtenSignatures : Nat)
    (positive : 0 < writtenSignatures) :
    inquiryProposalEligible (10 * writtenSignatures) (.delegates writtenSignatures) = true := by
  have withinTotal : writtenSignatures ≤ 10 * writtenSignatures := by omega
  have totalPositive : 0 < 10 * writtenSignatures := by omega
  simp [inquiryProposalEligible, withinTotal, totalPositive]

example : inquiryProposalEligible 101 (.delegates 11) = true := rfl
example : inquiryProposalEligible 101 (.delegates 10) = false := rfl
example : inquiryProposalEligible 101 .presidium = true := rfl

/- 原文
第六十二条　省人民代表大会代表在大会全体会议上发言的，每人可以发言两次，第一次不超过十分钟，第二次不超过五分钟。
要求在大会全体会议上发言的，应当在会前向大会秘书处报名，由大会执行主席安排发言顺序；在大会全体会议上临时要求发言的，经大会执行主席许可，始得发言。
-/

/- 大会全体会议个人发言次数和时限。每人至多发言两次，第一次不超过十分钟，第二次不超过五分钟 -/
def plenarySpeechDurationsAllowed : List Nat → Bool
  | [] => true
  | [firstMinutes] => decide (firstMinutes ≤ 10)
  | [firstMinutes, secondMinutes] => decide (firstMinutes ≤ 10 ∧ secondMinutes ≤ 5)
  | _ => false

theorem bothSpeakingLimitsAreInclusive :
    plenarySpeechDurationsAllowed [10, 5] = true := rfl

example : plenarySpeechDurationsAllowed [10] = true := rfl
example : plenarySpeechDurationsAllowed [9, 6] = false := rfl
example : plenarySpeechDurationsAllowed [1, 1, 1] = false := rfl

end LocalLaw.«河北省».«本级».«河北省人民代表大会议事规则»

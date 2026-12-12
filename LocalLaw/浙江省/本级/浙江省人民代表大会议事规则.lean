import Std

/- 《浙江省人民代表大会议事规则》
浙江省人民代表大会 · 索引公布日 2021-01-30，施行日 2021-01-30
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
-/

namespace LocalLaw.«浙江省».«本级».«浙江省人民代表大会议事规则»

/- 原文
第四十三条　本省出席全国人民代表大会代表的候选人数，应比应选人数多五分之一至二分之一，进行差额选举。
提名的候选人数超过前款规定的，由主席团将全部候选人名单提交全体代表酝酿、讨论，进行预选，根据预选时得票多少的顺序，按照选举办法确定的具体差额比例，确定正式候选人名单。
-/

/- 第一款候选人数差额。候选人数较应选人数多五分之一至二分之一，按整数交叉乘积表达。 -/
def article43CandidateRatio (seats candidates : Nat) : Prop :=
  seats ≤ candidates ∧ seats ≤ 5 * (candidates - seats) ∧
    2 * (candidates - seats) ≤ seats

theorem article43CandidateRatioFromSurplus (seats surplus : Nat)
    (minSurplus : seats ≤ 5 * surplus) (maxSurplus : 2 * surplus ≤ seats) :
    article43CandidateRatio seats (seats + surplus) := by
  unfold article43CandidateRatio
  rw [Nat.add_sub_cancel_left]
  exact ⟨Nat.le_add_right seats surplus, minSurplus, maxSurplus⟩

example : article43CandidateRatio 10 12 := by unfold article43CandidateRatio; decide
example : article43CandidateRatio 10 15 := by unfold article43CandidateRatio; decide
example : ¬ article43CandidateRatio 10 11 := by unfold article43CandidateRatio; decide
example : ¬ article43CandidateRatio 10 16 := by unfold article43CandidateRatio; decide

/- 原文
第六十五条　在主席团会议上，主席团成员和列席主席团会议的代表每人可以就同一议题发言两次，第一次不超过二十分钟，第二次不超过十分钟；经会议主持人许可，发言时间可以适当延长。
-/

/- 主席团会议同一议题的单次发言。发言次序限第一次及第二次，通常时限分别是二十分钟及十分钟，经主持人许可可适当延长，以是否落入该次获准延长范围为输入。 -/
def article65SpeechWithinLimit (turn minutes : Nat) (withinApprovedExtension : Bool) : Bool :=
  (turn == 1 && (decide (minutes ≤ 20) || withinApprovedExtension)) ||
  (turn == 2 && (decide (minutes ≤ 10) || withinApprovedExtension))

theorem article65ThirdSpeechOutsideLimit (minutes : Nat) (withinApprovedExtension : Bool) :
    article65SpeechWithinLimit 3 minutes withinApprovedExtension = false := rfl

example : article65SpeechWithinLimit 1 20 false = true := by decide
example : article65SpeechWithinLimit 2 11 false = false := by decide
example : article65SpeechWithinLimit 2 11 true = true := by decide

end LocalLaw.«浙江省».«本级».«浙江省人民代表大会议事规则»

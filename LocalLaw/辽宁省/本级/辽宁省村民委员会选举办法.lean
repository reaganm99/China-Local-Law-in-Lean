import Std

/- 《辽宁省村民委员会选举办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省村民委员会选举办法»

/- 原文
第二十一条　村民委员会成员候选人出现缺额的，从提名结果中按票数多少依次递补；如遇有票数相等的情况，由村民会议投票决定。
-/

/- 全条。候选人出现缺额时按提名得票依次递补，得票相同时由村民会议投票决定。 -/
inductive CandidateVacancyProcedure where
  | noVacancy | nominationVoteOrder | villageMeetingVote
  deriving DecidableEq

def candidateVacancyProcedure (vacancy : Bool) (firstVotes secondVotes : Nat) :
    CandidateVacancyProcedure :=
  if vacancy then
    if firstVotes = secondVotes then .villageMeetingVote else .nominationVoteOrder
  else .noVacancy

theorem candidateVacancyTieUsesVillageMeeting (vacancy : Bool) (firstVotes secondVotes : Nat) :
    candidateVacancyProcedure vacancy firstVotes secondVotes = .villageMeetingVote ↔
      vacancy = true ∧ firstVotes = secondVotes := by
  cases vacancy <;> by_cases tied : firstVotes = secondVotes <;>
    simp [candidateVacancyProcedure, tied]

example : candidateVacancyProcedure true 9 9 = .villageMeetingVote := by decide
example : candidateVacancyProcedure true 9 8 = .nominationVoteOrder := by decide
example : candidateVacancyProcedure false 9 9 = .noVacancy := by decide

/- 原文
第三十二条　每次选举收回的选票数，多于发出选票数的无效，等于或者少于发出选票数的有效；每一选票所选的人数，多于规定应选人数的无效，等于或者少于规定应选人数的有效。
-/

/- 全条。分别以发出票数和应选人数作为收回选票和单票所选人数的有效上界。 -/
def validReturnedBallotCount (returned issued : Nat) : Prop := returned ≤ issued

def validBallotSelectionCount (selected seats : Nat) : Prop := selected ≤ seats

theorem ballotCountLimits (returned issued selected seats : Nat) :
    (validReturnedBallotCount returned issued ↔ ¬ issued < returned) ∧
      (validBallotSelectionCount selected seats ↔ ¬ seats < selected) := by
  simp [validReturnedBallotCount, validBallotSelectionCount, Nat.not_lt]

example : validReturnedBallotCount 20 20 := Nat.le_refl _
example : ¬ validReturnedBallotCount 21 20 := by
  exact Nat.not_le.mpr (by decide)
example : validBallotSelectionCount 3 3 := Nat.le_refl _
example : ¬ validBallotSelectionCount 4 3 := by
  exact Nat.not_le.mpr (by decide)

end LocalLaw.«辽宁省».«本级».«辽宁省村民委员会选举办法»

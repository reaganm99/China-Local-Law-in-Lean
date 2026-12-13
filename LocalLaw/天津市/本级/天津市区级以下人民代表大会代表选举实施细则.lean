import Std

/- 《天津市区级以下人民代表大会代表选举实施细则》
天津市人民代表大会常务委员会 · 索引公布日 2026-03-27，施行日 2026-03-27
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
-/

namespace LocalLaw.«天津市».«本级».«天津市区级以下人民代表大会代表选举实施细则»

/- 原文
第二十条　选举区和乡、民族乡、镇人民代表大会代表，区和乡、民族乡、镇划分为若干选区。
选区的划分，要便于选民参加选举活动和选举组织工作，便于代表联系选民，便于选民监督代表。
选区的大小，按照每一选区选举一名至三名代表划分。
本行政区域内各选区每一代表所代表的人口数应当大体相等。
-/

/- 选区席位数量。区和乡、民族乡、镇人大代表选区每区按一至三名划分。 -/
def constituencySeatCount (seats : Nat) : Prop := 1 ≤ seats ∧ seats ≤ 3

theorem twoConstituenciesSeatBounds (first second : Nat)
    (hFirst : constituencySeatCount first) (hSecond : constituencySeatCount second) :
    2 ≤ first + second ∧ first + second ≤ 6 := by
  unfold constituencySeatCount at hFirst hSecond
  omega

example : constituencySeatCount 3 := by unfold constituencySeatCount; decide
example : ¬ constituencySeatCount 4 := by unfold constituencySeatCount; decide

/- 原文
第三十六条　正式代表候选人名额应当比应选代表名额多三分之一至一倍。
-/

/- 差额候选人数。以正数应选名额为基数，正式候选人数须达到应选名额的 4/3 至 2 倍，以下限的交叉乘法避免整数除法截断。 -/
def candidateCountInRange (seats candidates : Nat) : Prop :=
  0 < seats ∧ 4 * seats ≤ 3 * candidates ∧ candidates ≤ 2 * seats

theorem twoSeatsCandidateCounts (candidates : Nat) :
    candidateCountInRange 2 candidates ↔ candidates = 3 ∨ candidates = 4 := by
  unfold candidateCountInRange
  omega

example : candidateCountInRange 3 4 := by unfold candidateCountInRange; decide
example : ¬ candidateCountInRange 2 2 := by unfold candidateCountInRange; decide

/- 原文
第三十七条　选举委员会将代表候选人名单交各该选区的选民小组讨论、协商，确定正式代表候选人名单。如果所提候选人的人数超过本实施细则规定的最高差额比例，由选举委员会交各该选区的选民小组讨论、协商，根据较多数选民的意见，确定正式代表候选人名单；对正式代表候选人不能形成较为一致意见的，进行预选，根据预选时得票多少的顺序，确定正式代表候选人名单。
-/

/- 超最高差额时的名单确定。超出最高差额时先由选民小组讨论、协商。能形成较为一致意见的，按较多数选民意见确定，否则按预选得票顺序确定。 -/
inductive ExcessListBasis where
  | opinionOfGreaterNumber
  | primaryVoteRanking
  deriving DecidableEq

def excessNominationBasis (seats nominees : Nat) (substantialAgreement : Bool) :
    Option ExcessListBasis :=
  if 2 * seats < nominees then
    some (if substantialAgreement then .opinionOfGreaterNumber else .primaryVoteRanking)
  else
    none

theorem unresolvedExcessUsesPrimaryRanking (seats nominees : Nat)
    (exceeds : 2 * seats < nominees) :
    excessNominationBasis seats nominees false = some .primaryVoteRanking := by
  simp [excessNominationBasis, exceeds]

example : excessNominationBasis 3 7 true = some .opinionOfGreaterNumber := by decide
example : excessNominationBasis 3 6 false ≠ some .primaryVoteRanking := by decide

end LocalLaw.«天津市».«本级».«天津市区级以下人民代表大会代表选举实施细则»


/- 《天津市区级以下人民代表大会代表选举实施细则》
天津市人民代表大会常务委员会 · 索引公布日 2026-03-27，施行日 2026-03-27
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
-/

namespace LocalLaw.«天津市».«本级».«天津市区级以下人民代表大会代表选举实施细则».Extra28

/- 原文
第二十八条　不能行使选举权利的精神病患者和其他无行为能力的人员，在征得其监护人同意或者取得医院证明后，经选举委员会确认，不列入选民名单。
-/

/- 选民资格认定程序。不能行使权利的所列人员在监护人同意或有医院证明并经选举委员会确认后不列选民名单 -/
def tianjinVoterExcluded (coveredIncapacity unableToExercise guardianConsent certificate committeeConfirmed : Bool) : Bool :=
  coveredIncapacity && unableToExercise && (guardianConsent || certificate) && committeeConfirmed

theorem voterCapacityExclusionBoundary : tianjinVoterExcluded true true true false true = true := by decide

example : tianjinVoterExcluded true true false true true = true := by decide
example : tianjinVoterExcluded true true true false false = false := by decide

/- 原文
第三十二条　区和乡、民族乡、镇人民代表大会代表候选人按选区提名产生。
-/

/- 按选区提名代表候选人。区和乡镇民族乡人大代表候选人按选区产生 -/
def nominatedInConstituency (coveredCongress localConstituencyNomination : Bool) : Bool :=
  coveredCongress && localConstituencyNomination

theorem districtNominationBoundary : nominatedInConstituency true true = true := by decide

example : nominatedInConstituency true true = true := by decide
example : nominatedInConstituency true false = false := by decide

/- 原文
第三十九条　推荐代表候选人的政党、人民团体和选民，可以在选民小组会议上介绍所推荐的代表候选人的情况，但是在选举日必须停止对代表候选人的介绍。
-/

/- 选举日停止介绍候选人。推荐者可在选民小组会议介绍其候选人，选举日停止 -/
def candidateIntroductionAllowed (authorizedRecommender voterGroupMeeting electionDay : Bool) : Bool :=
  authorizedRecommender && voterGroupMeeting && !electionDay

theorem candidateIntroductionStopBoundary : candidateIntroductionAllowed true true false = true ∧ candidateIntroductionAllowed true true true = false := by decide

example : candidateIntroductionAllowed true true false = true := by decide
example : candidateIntroductionAllowed false true false = false := by decide

/- 原文
第四十三条　选举投票的时间为一至五日。
-/

/- 选举投票期日数。选举投票时间一至五日 -/
def electionVotingLengthAllowed (days : Nat) : Bool :=
  decide (1 ≤ days ∧ days ≤ 5)

theorem votingPeriodDaysBoundary : electionVotingLengthAllowed 1 = true ∧ electionVotingLengthAllowed 5 = true ∧ electionVotingLengthAllowed 6 = false := by decide

example : electionVotingLengthAllowed 3 = true := by decide
example : electionVotingLengthAllowed 0 = false := by decide

/- 原文
第五十五条　区和乡、民族乡、镇的人民代表大会代表在任期内因故出缺的，由原选区补选。
-/

/- 代表出缺后的补选选区。列明各级代表任内出缺由原选区补选 -/
def constituencyHoldsByElection (coveredDeputy vacantDuringTerm originalConstituency : Bool) : Bool :=
  coveredDeputy && vacantDuringTerm && originalConstituency

theorem constituencyByElectionBoundary : constituencyHoldsByElection true true true = true := by decide

example : constituencyHoldsByElection true true true = true := by decide
example : constituencyHoldsByElection true true false = false := by decide

/- 原文
第六十条　补选的代表的任期到本届人民代表大会任期届满时止。
-/

/- 补选代表任期截止。补选代表任期至当前人大任期届满为止，以时点序号检验起止 -/
def byElectionMandateActive (wonByElection : Bool) (electedAt currentTime congressTermEnds : Nat) : Bool :=
  wonByElection && decide (electedAt ≤ currentTime ∧ currentTime < congressTermEnds)

theorem byElectionTermExpiryBoundary : byElectionMandateActive true 10 19 20 = true ∧ byElectionMandateActive true 10 20 20 = false := by decide

example : byElectionMandateActive true 10 10 20 = true := by decide
example : byElectionMandateActive true 10 9 20 = false := by decide

end LocalLaw.«天津市».«本级».«天津市区级以下人民代表大会代表选举实施细则».Extra28

import Std

/- 《福州市人民代表大会议事规则》
福州市人民代表大会 · 索引公布日 2023-04-07，施行日 2023-04-07
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
-/

namespace LocalLaw.«福建省».«福州市».«福州市人民代表大会议事规则»

/- 原文
第三十九条　国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请常务委员会审查和批准。
-/

/- 已批准计划或者预算的部分调整。执行中必须作部分调整时，市政府须提请常委会审查和批准 -/
def mustSubmitAdjustment (approved implementing mustPartiallyAdjust : Bool) : Bool :=
  approved && implementing && mustPartiallyAdjust

theorem noStandingReviewWithoutPriorApproval (implementing mustPartiallyAdjust : Bool) :
    mustSubmitAdjustment false implementing mustPartiallyAdjust = false := rfl

example : mustSubmitAdjustment true true true = true := rfl
example : mustSubmitAdjustment true true false = false := rfl

/- 原文
第四十四条　市人民代表大会进行选举，采用无记名投票方式，表决人选采用无记名投票方式或者无记名按电子表决器方式，得票数超过全体代表的半数的，始得当选或者通过。
大会全体会议选举或者表决人选时，设秘密写票处。
选举或者表决结果、候选人的得票数当场宣布。
-/

/- 选举与表决人选的方式和票数。选举使用无记名投票，表决人选还可使用无记名电子表决。得票须超过全体代表半数。另要求同一人选的有效得票不超过全体代表数，排除不可能的输入。 -/
inductive CandidateVotingMethod where
  | secretBallot | secretElectronic | other
  deriving DecidableEq

def candidateVoteMeetsConditions
    (isElection : Bool) (method : CandidateVotingMethod) (votes delegates : Nat) : Prop :=
  (method = .secretBallot ∨ (isElection = false ∧ method = .secretElectronic)) ∧
    votes ≤ delegates ∧ delegates < 2 * votes

theorem halfOfDelegatesNeverQualifies
    (isElection : Bool) (method : CandidateVotingMethod) (votes : Nat) :
    ¬ candidateVoteMeetsConditions isElection method votes (2 * votes) := by
  intro qualification
  have strictMajority := qualification.2.2
  omega

example : candidateVoteMeetsConditions false .secretElectronic 6 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions true .secretElectronic 6 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions false .secretBallot 11 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : candidateVoteMeetsConditions true .secretBallot 10 10 := by
  unfold candidateVoteMeetsConditions
  decide

example : ¬ candidateVoteMeetsConditions false .secretBallot 0 0 := by
  unfold candidateVoteMeetsConditions
  decide

end LocalLaw.«福建省».«福州市».«福州市人民代表大会议事规则»


/- 《福州市人民代表大会议事规则》
福州市人民代表大会 · 索引公布日 2023-04-07，施行日 2023-04-07
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
-/

namespace LocalLaw.«福建省».«福州市».«福州市人民代表大会议事规则».Extra8

/- 原文
第八条　临时召集的市人民代表大会会议不适用第六条、第七条规定。
-/

/- 临时会议免按两条程序。临时召集市人大会议不适用本规则第六条第七条 -/
def specialCongressSessionException (cityCongressMeeting temporarilyCalled articleSix articleSeven : Bool) : Bool :=
  cityCongressMeeting && temporarilyCalled && (articleSix || articleSeven)

theorem specialCongressSessionExceptionBoundary :
    specialCongressSessionException true true true true = true ∧ specialCongressSessionException true false true true = false := by decide

example : specialCongressSessionException true true true true = true := by decide
example : specialCongressSessionException true false true true = false := by decide

/- 原文
第十四条　市人民代表大会会议主席团成员在代表中产生。
-/

/- 主席团成员来源。市人大会议主席团成员从代表中产生 -/
def congressPresidiumMembershipPool (cityCongressSession presidiumCandidate congressDeputy : Bool) : Bool :=
  cityCongressSession && presidiumCandidate && congressDeputy

theorem congressPresidiumMembershipPoolBoundary :
    congressPresidiumMembershipPool true true true = true ∧ congressPresidiumMembershipPool true true false = false := by decide

example : congressPresidiumMembershipPool true true true = true := by decide
example : congressPresidiumMembershipPool true true false = false := by decide

end LocalLaw.«福建省».«福州市».«福州市人民代表大会议事规则».Extra8

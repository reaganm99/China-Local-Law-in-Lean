import Std

/- 《广西壮族自治区企业民主管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2012-07-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区企业民主管理条例»

/- 原文
第十七条　职工代表由职工民主选举产生。选举单位三分之二以上职工参加投票，选举有效，代表候选人获得应参加投票的职工过半数同意，方可当选。
规模较大、职工人数较多的企业，可以以分公司、分厂、车间为单位，设立选区选举代表。
-/

/- 职工代表候选人的票数门槛。参加投票的职工达到应参加人数的三分之二，同意票超过应参加人数的一半。 -/
def meetsElectionThreshold (eligible voters approvals : Nat) : Prop :=
  2 * eligible ≤ 3 * voters ∧ eligible < 2 * approvals

theorem halfApprovalInsufficient {eligible voters approvals : Nat}
    (h : 2 * approvals = eligible) :
    ¬ meetsElectionThreshold eligible voters approvals := by
  intro result
  have majority := result.2
  rw [h] at majority
  exact (Nat.lt_irrefl _) majority

example : meetsElectionThreshold 60 40 31 := by unfold meetsElectionThreshold; decide
example : ¬ meetsElectionThreshold 60 39 31 := by unfold meetsElectionThreshold; decide
example : ¬ meetsElectionThreshold 60 40 30 := by unfold meetsElectionThreshold; decide

/- 原文
第二十七条　职工（代表）大会在闭会期间遇有重大事项，经企业法定代表人、工会或者三分之一以上职工（代表）提议，可以召开职工（代表）大会临时会议。
-/

/- 闭会期间的临时职工（代表）大会。闭会期间遇重大事项，法定代表人、工会或者至少三分之一职工（代表）提出建议时可以召开。 -/
def mayCallExtraordinaryMeeting (inRecess majorIssue employerProposal unionProposal : Prop)
    (total proposers : Nat) : Prop :=
  inRecess ∧ majorIssue ∧ (employerProposal ∨ unionProposal ∨ total ≤ 3 * proposers)

theorem employeeProposalSuffices {inRecess majorIssue : Prop} {total proposers : Nat}
    (recess : inRecess) (major : majorIssue) (threshold : total ≤ 3 * proposers) :
    mayCallExtraordinaryMeeting inRecess majorIssue False False total proposers :=
  ⟨recess, major, Or.inr (Or.inr threshold)⟩

example : mayCallExtraordinaryMeeting True True False False 90 30 := by
  unfold mayCallExtraordinaryMeeting
  decide

example : ¬ mayCallExtraordinaryMeeting True True False False 90 29 := by
  unfold mayCallExtraordinaryMeeting
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区企业民主管理条例»

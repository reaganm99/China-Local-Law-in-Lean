import Std

/- 《新疆维吾尔自治区职工代表大会条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区职工代表大会条例»

/- 原文
第十七条　职工代表由职工民主选举产生，选举应有本选举单位三分之二以上职工参加方为有效，被选举人应获得全体职工半数以上赞成票方可当选为职工代表。
大型企业事业单位、社会组织的职工代表，应由所属分公司、分厂、车间以及其他分支机构的职工代表大会或职工大会在其职工代表或职工中推选产生。
-/

/- 第一款职工民主选举的票数门槛。本选举单位至少三分之二的职工参加，候选人的赞成票至少达到全体职工的一半。 -/
def electionThresholds (employees participants approvals : Nat) : Prop :=
  0 < employees ∧ approvals ≤ participants ∧ participants ≤ employees ∧
    2 * employees ≤ 3 * participants ∧ employees ≤ 2 * approvals

theorem election_thresholds_met (employees participants approvals : Nat)
    (population : 0 < employees) (votes : approvals ≤ participants)
    (attendance : participants ≤ employees)
    (quorum : 2 * employees ≤ 3 * participants)
    (support : employees ≤ 2 * approvals) :
    electionThresholds employees participants approvals :=
  ⟨population, votes, attendance, quorum, support⟩

example : electionThresholds 12 8 6 := by unfold electionThresholds; decide
example : ¬ electionThresholds 12 7 6 := by unfold electionThresholds; decide
example : ¬ electionThresholds 12 8 5 := by unfold electionThresholds; decide

/- 原文
第三十条　职工代表大会审议决定重大事项和进行选举表决时，应当采取无记名投票方式，并以获得全体职工代表过半数赞成票为通过。
-/

/- 重大事项及选举表决的通过条件。相关表决须采取无记名投票，赞成票须超过全体职工代表半数。 -/
def votePasses (secretBallot : Bool) (representatives approvals : Nat) : Prop :=
  secretBallot = true ∧ approvals ≤ representatives ∧ representatives < 2 * approvals

theorem half_support_insufficient (secretBallot : Bool) (representatives approvals : Nat)
    (exactHalf : representatives = 2 * approvals) :
    ¬ votePasses secretBallot representatives approvals := by
  intro passed
  exact Nat.lt_irrefl representatives (exactHalf ▸ passed.2.2)

example : votePasses true 10 6 := by unfold votePasses; decide
example : ¬ votePasses true 10 5 := by unfold votePasses; decide
example : ¬ votePasses false 10 6 := by unfold votePasses; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区职工代表大会条例»

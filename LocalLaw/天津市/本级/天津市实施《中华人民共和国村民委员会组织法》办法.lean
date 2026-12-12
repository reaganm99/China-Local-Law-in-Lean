import Std

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第十五条　村民代表会议有三分之二以上组成人员参加方可举行，所作决定应当经到会人员的过半数同意。
  村民代表会议决定的事项，应当及时向村民公布。
-/

/- 第一款村民代表会议。参会组成人数至少达到全体组成人数的三分之二且同意票超过到会人数的一半时，满足会议举行及决定的两个比例门槛 -/
def representativeDecisionThresholds (members present votesFor : Nat) : Prop :=
  2 * members ≤ 3 * present ∧ present < 2 * votesFor

theorem decisionFailsWithoutQuorum (members present votesFor : Nat)
    (belowQuorum : 3 * present < 2 * members) :
    ¬ representativeDecisionThresholds members present votesFor := by
  intro thresholds
  exact (Nat.not_le_of_gt belowQuorum) thresholds.1

example : representativeDecisionThresholds 30 20 11 := by
  unfold representativeDecisionThresholds
  decide

example : ¬ representativeDecisionThresholds 30 20 10 := by
  unfold representativeDecisionThresholds
  decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国村民委员会组织法》办法»

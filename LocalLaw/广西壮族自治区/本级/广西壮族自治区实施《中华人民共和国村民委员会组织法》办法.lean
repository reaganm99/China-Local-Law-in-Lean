import Std

/- 《广西壮族自治区实施《中华人民共和国村民委员会组织法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-03-25
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d47ee6db62f5f
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第二十二条　村民代表会议由村民委员会成员和村民代表组成。村民代表应当占村民代表会议组成人员的五分之四以上，妇女村民代表应当占村民代表会议组成人员的三分之一以上。
村民代表由村民选举委员会组织村民按每五户至十五户推选一人，或者由各村民小组推选若干人。村民代表的任期与村民委员会的任期相同，可以连选连任。
村民代表任期内需要变更的，按照原推选方式进行。
-/

/- 村民代表会议构成比例。按会议全体组成人员计算，村民代表至少占五分之四，妇女村民代表至少占三分之一。 -/
def representativeComposition (total representatives womenRepresentatives : Nat) : Prop :=
  0 < total ∧ womenRepresentatives ≤ representatives ∧ representatives ≤ total ∧
  4 * total ≤ 5 * representatives ∧ total ≤ 3 * womenRepresentatives

theorem minimum_composition_for_fifteen : representativeComposition 15 12 5 := by
  unfold representativeComposition
  decide

example : ¬ representativeComposition 15 11 5 := by
  unfold representativeComposition
  decide
example : ¬ representativeComposition 15 12 4 := by
  unfold representativeComposition
  decide

/- 原文
第二十五条　村民代表会议由村民委员会召集，每季度召开一次。有五分之一以上的村民代表提议，应当在十日内召集村民代表会议。
召开村民代表会议，村民委员会应当提前三日将拟讨论决定的事项通知村民代表会议组成人员，重要事项应当提供相关材料。
村民代表会议有三分之二以上的组成人员参加方可召开，所作决定应当经到会人员的过半数同意。
村民代表会议讨论决定事项应当形成会议记录。
-/

/- 村民代表会议出席及表决比例。出席人员须达到组成人员三分之二，决定须有严格过半数出席人员同意。 -/
def representativeDecisionThreshold (total attendees approvals : Nat) : Prop :=
  0 < total ∧ attendees ≤ total ∧ approvals ≤ attendees ∧
  2 * total ≤ 3 * attendees ∧ attendees < 2 * approvals

theorem exactly_half_does_not_pass (total attendees approvals : Nat)
    (half : attendees = 2 * approvals) : ¬ representativeDecisionThreshold total attendees approvals := by
  intro decision
  exact (Nat.ne_of_lt decision.2.2.2.2) half

example : representativeDecisionThreshold 12 8 5 := by
  unfold representativeDecisionThreshold
  decide
example : ¬ representativeDecisionThreshold 12 7 5 := by
  unfold representativeDecisionThreshold
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国村民委员会组织法》办法»

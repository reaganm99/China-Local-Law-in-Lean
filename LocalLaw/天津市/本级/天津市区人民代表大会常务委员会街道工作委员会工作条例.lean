import Std

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
天津市人民代表大会常务委员会 · 索引公布日 2022-07-27，施行日 2022-07-27
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
-/

namespace LocalLaw.«天津市».«天津市区人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第八条　人大街道工委由主任、副主任和委员组成，由区人大常委会任免。人大街道工委主任、副主任不得同时担任国家行政机关、监察机关、审判机关、检察机关的职务。
人大街道工委设主任一人，副主任一人。主任不是区人大代表的，应当依法推荐为区人大代表的人选。
人大街道工委设委员三至五人，由街道辖区内的区人大代表担任。
-/

/- 第二、三款的组成人数。街道工委设主任、副主任各一人，另设委员三至五人。 -/
def staffingNumbers (directors deputies members : Nat) : Prop :=
  directors = 1 ∧ deputies = 1 ∧ 3 ≤ members ∧ members ≤ 5

theorem staffTotalBounds {directors deputies members : Nat}
    (h : staffingNumbers directors deputies members) :
    5 ≤ directors + deputies + members ∧ directors + deputies + members ≤ 7 := by
  rcases h with ⟨hd, hv, hl, hu⟩
  omega

example : staffingNumbers 1 1 3 := by unfold staffingNumbers; decide
example : ¬ staffingNumbers 1 1 6 := by unfold staffingNumbers; decide

/- 原文
第十一条　人大街道工委应当定期召开工委会议。工委会议应当有过半数的人大街道工委组成人员出席。
人大街道工委年度工作计划、相关工作报告以及其他重要工作事项，应当经工委会议讨论通过。工委会议讨论通过有关事项，应当经全体组成人员的过半数同意。
-/

/- 会议出席及重要事项表决人数。会议须有全体组成人员的过半数出席，相关重要事项须获全体组成人员的过半数同意。 -/
def exceedsHalf (total counted : Nat) : Prop :=
  counted ≤ total ∧ total < 2 * counted

def meetsDiscussionThresholds (total present votesFor : Nat) : Prop :=
  exceedsHalf total present ∧ votesFor ≤ present ∧ exceedsHalf total votesFor

theorem sevenMembersThreeVotes :
    exceedsHalf 7 4 ∧ ¬ meetsDiscussionThresholds 7 4 3 := by
  unfold meetsDiscussionThresholds exceedsHalf
  decide

example : meetsDiscussionThresholds 7 4 4 := by
  unfold meetsDiscussionThresholds exceedsHalf
  decide

example : ¬ meetsDiscussionThresholds 6 3 3 := by
  unfold meetsDiscussionThresholds exceedsHalf
  decide

end LocalLaw.«天津市».«天津市区人民代表大会常务委员会街道工作委员会工作条例»

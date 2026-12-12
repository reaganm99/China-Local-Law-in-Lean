import Std

/- 《上海市区人民代表大会常务委员会街道工作委员会工作条例》
上海市人民代表大会常务委员会 · 索引公布日 2021-12-29，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4fa5883415dc
-/

namespace LocalLaw.«上海市».«上海市区人民代表大会常务委员会街道工作委员会工作条例»

/- 原文
第十一条　人大街道工委会议每季度至少召开一次，会议必须有过半数的人大街道工委组成人员出席。人大街道工委主任因故不能召集会议的，可以委托副主任召集。
人大街道工委年度工作计划、相关工作报告以及年度工作情况报告等重要事项，应当经人大街道工委会议讨论通过。
会议讨论通过有关事项，应当经人大街道工委全体组成人员的过半数同意。
-/

/- 会议召开和表决人数。每季度至少召开一次，出席和通过事项所需同意人数均须超过全体组成人员半数。 -/
def meetsMeetingThresholds (quarterlyMeetings members present : Nat) : Prop :=
  1 ≤ quarterlyMeetings ∧ members < 2 * present

def meetsApprovalThreshold (members votesInFavor : Nat) : Prop :=
  members < 2 * votesInFavor

theorem no_quorum_at_exactly_half (quarterlyMeetings members present : Nat)
    (half : members = 2 * present) :
    ¬ meetsMeetingThresholds quarterlyMeetings members present := by
  intro meeting
  have threshold := meeting.2
  rw [half] at threshold
  exact (Nat.lt_irrefl _) threshold

example : meetsMeetingThresholds 1 6 4 := by
  unfold meetsMeetingThresholds
  decide

example : ¬ meetsApprovalThreshold 6 3 := by
  unfold meetsApprovalThreshold
  decide

end LocalLaw.«上海市».«上海市区人民代表大会常务委员会街道工作委员会工作条例»

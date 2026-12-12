import Std

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2024-05-30，施行日 2024-05-30
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国工会法》办法»

/- 原文
第七条　用人单位有会员二十五人以上的，应当建立基层工会委员会；不足二十五人的，可以单独建立基层工会委员会，也可以由两个以上单位的会员联合建立基层工会委员会，组织会员开展活动。
工会推动非公有制企业、社会组织采取单独组建、区域联合组建、行业共同组建等方式建立工会组织，扩大工会组织覆盖面。
-/

/- 用人单位基层工会委员会。会员达到二十五人的用人单位应当建立基层工会委员会；不足二十五人的可单独建立，也可由两个以上单位联合建立。 -/
def basicCommitteeRequired (members : Nat) : Prop :=
  25 ≤ members

def smallUnitJointCommitteeAllowed (members units : Nat) : Prop :=
  members < 25 ∧ 2 ≤ units

theorem smallUnitJointCommitteeNeedsTwoUnits (members units : Nat)
    (h : smallUnitJointCommitteeAllowed members units) :
    ¬ basicCommitteeRequired members ∧ 2 ≤ units :=
  ⟨Nat.not_le_of_gt h.1, h.2⟩

example : basicCommitteeRequired 25 := by unfold basicCommitteeRequired; decide
example : ¬ basicCommitteeRequired 24 := by unfold basicCommitteeRequired; decide
example : smallUnitJointCommitteeAllowed 24 2 := by unfold smallUnitJointCommitteeAllowed; decide
example : ¬ smallUnitJointCommitteeAllowed 24 1 := by unfold smallUnitJointCommitteeAllowed; decide

/- 原文
第十三条　基层工会委员会每届任期三年或者五年。县级以上地方总工会委员会和产业工会委员会每届任期五年。
基层工会委员会定期召开会员大会或者会员代表大会，讨论决定工会工作的重大问题。经基层工会委员会或者三分之一以上的工会会员提议，可以临时召开会员大会或者会员代表大会。
-/

/- 临时会员大会或者会员代表大会。基层工会委员会提议或者至少三分之一的工会会员提议时，可以临时召开会员大会或者会员代表大会。 -/
def temporaryMeetingAllowed (committeeProposed : Bool) (support total : Nat) : Prop :=
  committeeProposed = true ∨ total ≤ 3 * support

theorem temporaryMeetingWithoutCommitteeNeedsThird (support total : Nat)
    (h : temporaryMeetingAllowed false support total) : total ≤ 3 * support := by
  simpa [temporaryMeetingAllowed] using h

example : temporaryMeetingAllowed true 0 60 := by unfold temporaryMeetingAllowed; decide
example : temporaryMeetingAllowed false 20 60 := by unfold temporaryMeetingAllowed; decide
example : ¬ temporaryMeetingAllowed false 19 60 := by unfold temporaryMeetingAllowed; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区实施《中华人民共和国工会法》办法»

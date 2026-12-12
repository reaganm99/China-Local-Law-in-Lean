import Std

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第八条　居民会议由十八周岁以上的居民组成。
居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。
居民会议必须有全体十八周岁以上的居民、户的代表或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人的过半数通过。
-/

/- 户代表方式的居民会议出席与表决。以依法确定的全体户代表人数为出席基数，以实际出席人数为表决基数；分别要求过半数。 -/
def validHouseholdDecision (representatives present votes : Nat) : Prop :=
  votes ≤ present ∧ present ≤ representatives ∧ representatives < 2 * present ∧
    present < 2 * votes

theorem approval_requires_attendee_majority {representatives present votes : Nat}
    (h : validHouseholdDecision representatives present votes) :
    present < 2 * votes := h.2.2.2

example : validHouseholdDecision 10 6 4 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 5 4 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 6 3 := by unfold validHouseholdDecision; decide
example : ¬ validHouseholdDecision 10 6 7 := by unfold validHouseholdDecision; decide

/- 原文
第九条　居民会议由居民委员会召集和主持，每年至少举行一次。有五分之一以上的十八周岁以上的居民，五分之一以上的户或者三分之一以上的居民小组提议，应当随时召集居民会议。涉及全体居民利益的重要问题，居民委员会必须提请居民会议讨论决定。
-/

/- 居民小组提议召集居民会议。以全体居民小组为基数，提议组数达到三分之一即触发该途径；成年居民或户提议属于其他途径。 -/
def groupProposalRequiresMeeting (groups proposing : Nat) : Prop :=
  0 < groups ∧ proposing ≤ groups ∧ groups ≤ 3 * proposing

theorem one_third_of_groups_suffices {groups proposing : Nat}
    (hPositive : 0 < groups) (hCount : proposing ≤ groups)
    (hExact : groups = 3 * proposing) :
    groupProposalRequiresMeeting groups proposing :=
  ⟨hPositive, hCount, Nat.le_of_eq hExact⟩

example : groupProposalRequiresMeeting 12 4 := by unfold groupProposalRequiresMeeting; decide
example : ¬ groupProposalRequiresMeeting 13 4 := by unfold groupProposalRequiresMeeting; decide
example : ¬ groupProposalRequiresMeeting 0 0 := by unfold groupProposalRequiresMeeting; decide

/- 原文
第十八条　享受生活补贴的居民委员会成员，连续工作满二十年以上，离开居民委员会工作岗位后无收入的，应当发给一定的生活补助费。其生活补助费的具体办法和经费来源，由不设区的市、市辖区人民政府规定。
-/

/- 离岗居民委员会成员生活补助。享受生活补贴、连续工作满二十年且离岗后无收入的成员应当获得一定生活补助，金额与经费另依有关政府规定。 -/
def departureAllowance (receivesSubsidy noIncomeAfterLeaving : Bool) (years : Nat) : Prop :=
  receivesSubsidy = true ∧ noIncomeAfterLeaving = true ∧ 20 ≤ years

theorem twenty_years_suffice : departureAllowance true true 20 :=
  ⟨rfl, rfl, Nat.le_refl 20⟩

example : departureAllowance true true 23 := by unfold departureAllowance; decide
example : ¬ departureAllowance true true 19 := by unfold departureAllowance; decide
example : ¬ departureAllowance true false 20 := by unfold departureAllowance; decide

/- 原文
第二十一条　机关、团体、部队、企事业单位的职工及家属、军人及随军家属参加居住地区的居民委员会，对上述单位的职工及家属、军人及随军家属户数占本居民区住户百分之七十以上的，应成立家属委员会，在所在地人民政府或者它的派出机关和本单位的指导、帮助和支持下，承担居民委员会的工作。
家属委员会的工作经费和家属委员会成员的生活补贴费、办公用房，由所属单位解决。
-/

/- 符合条件住户达到七成时成立家属委员会。以居民区住户总数为分母，法条列举人员的户数为分子；达到百分之七十触发成立义务。 -/
def familyCommitteeRequired (households covered : Nat) : Prop :=
  0 < households ∧ covered ≤ households ∧ 7 * households ≤ 10 * covered

theorem exactly_seventy_percent_suffices {households covered : Nat}
    (hPositive : 0 < households) (hCount : covered ≤ households)
    (hExact : 7 * households = 10 * covered) :
    familyCommitteeRequired households covered :=
  ⟨hPositive, hCount, Nat.le_of_eq hExact⟩

example : familyCommitteeRequired 100 70 := by unfold familyCommitteeRequired; decide
example : ¬ familyCommitteeRequired 100 69 := by unfold familyCommitteeRequired; decide
example : ¬ familyCommitteeRequired 100 101 := by unfold familyCommitteeRequired; decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国城市居民委员会组织法》办法»

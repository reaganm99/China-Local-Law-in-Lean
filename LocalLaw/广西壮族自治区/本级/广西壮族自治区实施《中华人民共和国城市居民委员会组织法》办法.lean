import Std

/- 《广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2026-03-25，施行日 2026-03-25
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ed8d634bda
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第九条　本社区内年满十八周岁的居民，不分民族、种族、性别、职业、家庭出身、宗教信仰、教育程度、财产状况、居住期限，都有选举权和被选举权；但是，依照法律被剥夺政治权利的人除外。
-/

/- 本社区居民选举权和被选举权的年龄及例外。本社区居民须年满十八周岁且未依法被剥夺政治权利。 -/
def residentElectionEligible (localResident deprived : Bool) (age : Nat) : Prop :=
  localResident = true ∧ 18 ≤ age ∧ deprived = false

theorem deprivationBarsEligibility (localResident : Bool) (age : Nat) :
    ¬ residentElectionEligible localResident true age := by
  simp [residentElectionEligible]

example : residentElectionEligible true false 18 := by unfold residentElectionEligible; decide
example : ¬ residentElectionEligible true false 17 := by unfold residentElectionEligible; decide

/- 原文
第十一条　居民委员会主任、副主任和委员实行差额选举。选举会议由本社区全体有选举权的居民、户代表过半数，或者三分之二以上的居民代表参加选举，方为有效。候选人须获得参加会议人数过半数选票，始得当选。
-/

/- 选举出席门槛和候选人票数。居民或户代表须过半出席，居民代表须至少三分之二出席，候选人须获到会人数过半数选票。 -/
def communityElectionPass (byRepresentatives : Bool) (total present votes : Nat) : Prop :=
  votes ≤ present ∧ present ≤ total ∧ present < 2 * votes ∧
    (if byRepresentatives then 2 * total ≤ 3 * present else total < 2 * present)

theorem electionWithSixOfNine (votes : Nat) :
    communityElectionPass true 9 6 votes ↔ 4 ≤ votes ∧ votes ≤ 6 := by
  simp only [communityElectionPass, if_true]
  omega

example : communityElectionPass true 9 6 4 := by unfold communityElectionPass; decide
example : ¬ communityElectionPass true 9 6 3 := by unfold communityElectionPass; decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国城市居民委员会组织法》办法»

import Std

/- 《南京市住宅物业管理条例》
南京市人民代表大会 · 索引公布日 2024-08-08，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
-/

namespace LocalLaw.«江苏省».«南京市».«南京市住宅物业管理条例»

/- 原文
第十八条　业主小组推选业主代表，应当由专有部分面积占比三分之二以上的业主且人数占比三分之二以上的业主参与表决，经本小组参与表决专有部分面积过半数的业主且参与表决人数过半数的业主同意。
业主代表应当为本业主小组内的业主，其资格条件、任期等参照业主委员会成员设置条件，在业主大会议事规则中规定。
-/

/- 业主小组推选业主代表的表决门槛。参与面积和人数均至少三分之二，同意面积和人数均超过参与表决的半数。 -/
def meetingVotePasses (totalArea totalOwners votingArea votingOwners yesArea yesOwners : Nat) : Prop :=
  2 * totalArea ≤ 3 * votingArea ∧ 2 * totalOwners ≤ 3 * votingOwners ∧
  votingArea < 2 * yesArea ∧ votingOwners < 2 * yesOwners

theorem exact_half_area_fails {totalArea totalOwners votingArea votingOwners yesArea yesOwners : Nat}
    (half : 2 * yesArea = votingArea) :
    ¬ meetingVotePasses totalArea totalOwners votingArea votingOwners yesArea yesOwners := by
  intro passed
  exact (Nat.lt_irrefl votingArea) (half ▸ passed.2.2.1)

example : meetingVotePasses 90 30 60 20 31 11 := by
  unfold meetingVotePasses
  decide

example : ¬ meetingVotePasses 90 30 60 20 30 11 := by
  unfold meetingVotePasses
  decide

/- 原文
第二十七条　除本条例第二十条第二款规定的情形外，住宅小区无业主委员会或者业主委员会未完成换届选举，经物业所在地的街道办事处（镇人民政府）多次指导后仍未能产生业主委员会或者新一届业主委员会的，可以成立物业管理委员会代行业主委员会职责。
-/

/- 物业管理委员会的成立条件。第二十条第二款情形除外。无业主委员会或未完成换届选举，且经多次指导仍未能产生相应委员会时，可以成立物业管理委员会代行职责。 -/
def mayFormManagementCommittee
    (exceptionApplies noCommittee electionIncomplete stillAbsentAfterRepeatedGuidance : Bool) : Bool :=
  !exceptionApplies && (noCommittee || electionIncomplete) && stillAbsentAfterRepeatedGuidance

theorem exception_excludes_formation (noCommittee electionIncomplete stillAbsent : Bool) :
    mayFormManagementCommittee true noCommittee electionIncomplete stillAbsent = false := by
  rfl

example : mayFormManagementCommittee false false true true = true := by decide
example : mayFormManagementCommittee false true false false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市住宅物业管理条例»

import Std

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
山西省人民代表大会常务委员会 · 索引公布日 1995-05-18，施行日 1995-05-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第五条　居民会议由居民委员会召集和主持。18周岁以上居民参加的会议、户代表会议，每年至少举行两次，居民小组代表会议每年至少举行四次。
-/

/- 年度居民会议次数。居民会议中，居民小组代表会议每年最少四次，年满十八周岁的居民参加的会议和户代表会议每年最少两次。 -/
inductive ResidentsMeetingKind where
  | adultResidents
  | householdRepresentatives
  | groupRepresentatives

def meetsAnnualMeetingMinimum (kind : ResidentsMeetingKind) (meetings : Nat) : Bool :=
  match kind with
  | .adultResidents | .householdRepresentatives => decide (2 ≤ meetings)
  | .groupRepresentatives => decide (4 ≤ meetings)

theorem group_representatives_need_four_meetings :
    meetsAnnualMeetingMinimum .groupRepresentatives 4 = true := by decide

example : meetsAnnualMeetingMinimum .groupRepresentatives 3 = false := by decide
example : meetsAnnualMeetingMinimum .householdRepresentatives 2 = true := by decide

/- 原文
第八条　居民委员会成员应由热心为居民服务、依法办事、作风民主、不谋私利、有一定办事能力的人担任。
居民委员会成员的职数一般按下列规定设置:居民300户以下的设5人;301户至500户的设7人;501户以上的设9人。
多民族居住地区，居民委员会中应当有人数较少的民族的成员。
-/

/- 居民委员会一般职数。三百户及以下设五人，三百零一户至五百户设七人，五百零一户起设九人。 -/
def standardCommitteeSeats (households : Nat) : Nat :=
  if households ≤ 300 then 5 else if households ≤ 500 then 7 else 9

theorem three_hundred_one_households_have_seven_seats :
    standardCommitteeSeats 301 = 7 := by decide

example : standardCommitteeSeats 300 = 5 := by decide
example : standardCommitteeSeats 500 = 7 := by decide
example : standardCommitteeSeats 501 = 9 := by decide

/- 原文
第十四条　居民委员会成员的选举，采用无记名投票的方式进行。
居民委员会成员的选举，必须由18周岁以上的居民过半数、户代表的过半数或者三分之二以上的居民小组代表参加，方为有效。候选人获得过半数选票，始得当选。
当选证书由当地人民政府民政主管部门颁发。
-/

/- 选举出席和当选票数。居民或户代表参加须严格过半，居民小组代表参加须达到三分之二，候选人须取得过半数选票。 -/
def meetsElectionAttendance (groupRepresentatives : Bool) (present eligible : Nat) : Bool :=
  if groupRepresentatives then decide (2 * eligible ≤ 3 * present)
  else decide (eligible < 2 * present)

def meetsCandidateVoteThreshold (votesFor totalVotes : Nat) : Bool :=
  decide (totalVotes < 2 * votesFor)

theorem six_of_nine_group_representatives_meet_quorum :
    meetsElectionAttendance true 6 9 = true := by decide

example : meetsElectionAttendance true 5 9 = false := by decide
example : meetsElectionAttendance false 5 10 = false := by decide
example : meetsCandidateVoteThreshold 4 6 = true := by decide
example : meetsCandidateVoteThreshold 3 6 = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国城市居民委员会组织法》办法»

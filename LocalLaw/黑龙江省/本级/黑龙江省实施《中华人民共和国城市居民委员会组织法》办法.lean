import Std

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
黑龙江省人民代表大会常务委员会 · 索引公布日 2018-04-26，施行日 2018-04-26
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
-/

namespace LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第六条　居民委员会由主任、副主任和委员共五至九人组成。成员职数由不设区的市、市（地）辖区、县人民政府根据居民委员会的规模确定。\
多民族居住的地区，居民委员会中应当有人数较少的民族的成员。\
-/

/- 居民委员会人数与代表性。成员总数须在五至九人之间，多民族居住地区须有居民人数较少的民族的成员。 -/
def committeeComposition (members : Nat) (multiEthnic hasSmallerGroupMember : Bool) : Bool :=
  decide (5 ≤ members ∧ members ≤ 9) && (!multiEthnic || hasSmallerGroupMember)

theorem mixedAreaRequiresMinorityMember (members : Nat) :
    committeeComposition members true false = false := by
  simp [committeeComposition]

example : committeeComposition 9 true true = true := by decide
example : committeeComposition 10 false false = false := by decide

/- 原文
第十条　居民委员会兴办的便民利民生产、生活服务单位按不高于年终企业分配利润总额１０％的比例向居民委员会缴纳管理费。居民委员会收缴的管理费，主要用于发展便民利民生产、生活服务业，兴办本居住地区的公益福利事业，增加居民委员会成员生活补贴和改善办公条件。其它部门和单位不得再重复向居民委员会兴办的便民利民生产、生活服务单位收缴管理费。\
-/

/- 管理费上限。管理费不得超过年终企业分配利润总额的百分之十，费用和利润使用相同货币单位。 -/
def managementFeeWithinCap (fee distributableProfit : Nat) : Bool :=
  decide (10 * fee ≤ distributableProfit)

theorem managementFeeBoundary (fee : Nat) :
    managementFeeWithinCap fee (10 * fee) = true := by
  simp [managementFeeWithinCap]

example : managementFeeWithinCap 10 100 = true := by decide
example : managementFeeWithinCap 11 100 = false := by decide

/- 原文
第十七条　居民会议由十八周岁以上的居民组成。\
居民会议可以由全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。\
居民会议必须有全体十八周岁以上的居民、户的代表或者居民小组选举的代表的过半数出席，才能举行。会议的决定，由出席人的过半数通过。\
-/

/- 居民会议出席与表决。按采用的参加方式计算应计总人数，会议须有过半数出席，决定须经出席人过半数通过。 -/
def meetingDecisionPasses (eligible present votesFor : Nat) : Bool :=
  decide (present ≤ eligible ∧ votesFor ≤ present ∧ eligible < 2 * present ∧ present < 2 * votesFor)

theorem halfAttendanceCannotPass (eligible votesFor : Nat) :
    meetingDecisionPasses eligible (2 * votesFor) votesFor = false := by
  simp [meetingDecisionPasses]

example : meetingDecisionPasses 10 6 4 = true := by decide
example : meetingDecisionPasses 10 5 5 = false := by decide
example : meetingDecisionPasses 10 6 3 = false := by decide

/- 原文
第十九条　居民会议由居民委员会召集和主持，每年至少召开一次。有五分之一以上的十八周岁以上的居民、五分之一以上的户或者三分之一以上的居民小组提议，应随时召集居民会议。涉及全体居民利益的重要问题，居民委员会必须提请居民会议讨论决定。\
-/

/- 提议召集居民会议。年满十八周岁居民或住户达到五分之一，或居民小组达到三分之一时，应随时召集居民会议。 -/
def conveningPetition (adultTotal adultPetitions householdTotal householdPetitions
    groupTotal groupPetitions : Nat) : Bool :=
  decide (0 < adultTotal ∧ adultTotal ≤ 5 * adultPetitions) ||
    decide (0 < householdTotal ∧ householdTotal ≤ 5 * householdPetitions) ||
    decide (0 < groupTotal ∧ groupTotal ≤ 3 * groupPetitions)

theorem groupThresholdSuffices (adults adultVotes households householdVotes groups groupVotes : Nat)
    (positive : 0 < groups) (threshold : groups ≤ 3 * groupVotes) :
    conveningPetition adults adultVotes households householdVotes groups groupVotes = true := by
  simp [conveningPetition, positive, threshold]

example : conveningPetition 100 0 30 0 9 3 = true := by decide
example : conveningPetition 100 19 30 5 9 2 = false := by decide

end LocalLaw.«黑龙江省».«本级».«黑龙江省实施《中华人民共和国城市居民委员会组织法》办法»

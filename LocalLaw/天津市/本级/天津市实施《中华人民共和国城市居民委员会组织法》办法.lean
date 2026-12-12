import Std

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
-/

namespace LocalLaw.«天津市».«天津市实施《中华人民共和国城市居民委员会组织法》办法»

/- 原文
第十条　居民委员会由主任、副主任和委员共五至九人组成。
多民族居住地区的居民委员会中，应当有人数较少的民族的成员。
-/

/- 居民委员会人数和多民族地区代表要求。主任、副主任和委员共五至九人，多民族居住地区还须有人数较少的民族的成员 -/
def committeeCompositionCompliant
    (members : Nat) (multiethnicArea hasLessNumerousEthnicMember : Bool) : Bool :=
  decide (5 ≤ members ∧ members ≤ 9) &&
    (!multiethnicArea || hasLessNumerousEthnicMember)

theorem minorityMembershipRequiredInMultiethnicArea (members : Nat) :
    committeeCompositionCompliant members true false = false := by
  simp [committeeCompositionCompliant]

example : committeeCompositionCompliant 5 true true = true := by decide
example : committeeCompositionCompliant 9 true false = false := by decide
example : committeeCompositionCompliant 10 false false = false := by decide

/- 原文
第十四条　居民委员会组成人员的候选人，可以由居民委员会换届选举工作领导小组推荐，也可以由选民十人以上、户代表五人以上或者居民小组代表三人以上联合提名。对所提候选人应反复酝酿协商，根据较多数选民的意愿，确定正式候选人。正式候选人名单应当在选举日前张榜公布。
-/

/- 候选人的推荐与联合提名。换届选举工作领导小组推荐，或者由十名选民、五名户代表、三名居民小组代表中任一种达到最低人数联合提名 -/
def candidateProposed (leadershipRecommendation : Bool)
    (voters householdDelegates groupDelegates : Nat) : Bool :=
  leadershipRecommendation ||
    decide (10 ≤ voters ∨ 5 ≤ householdDelegates ∨ 3 ≤ groupDelegates)

theorem subthresholdCountsRequireLeadershipRecommendation
    (voters householdDelegates groupDelegates : Nat)
    (voterCount : voters < 10) (householdCount : householdDelegates < 5)
    (groupCount : groupDelegates < 3) :
    candidateProposed false voters householdDelegates groupDelegates = false := by
  simp [candidateProposed, Nat.not_le.mpr voterCount, Nat.not_le.mpr householdCount,
    Nat.not_le.mpr groupCount]

example : candidateProposed false 0 0 3 = true := by decide
example : candidateProposed false 9 4 2 = false := by decide

end LocalLaw.«天津市».«天津市实施《中华人民共和国城市居民委员会组织法》办法»

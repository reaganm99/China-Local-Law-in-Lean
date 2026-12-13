import Std

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
山西省人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国村民委员会组织法》办法»

/- 原文
第十二条　人数较多或者居住分散的村，可以设立由村民委员会成员和村民代表组成的村民代表会议，讨论决定村民会议授权的事项.但是本办法第十一条第一项、第二项、第三项、第七项、第八项规定的职权应当由村民会议行使。
村民会议授权村民代表会议行使的职权可以在村民自治章程中明确。
-/

/- 第一款的会议设立和授权范围。人数较多或居住分散的村可设村民代表会议，会议讨论决定的须为获授权事项，且不得涉及保留职权 -/
def isReservedVillagePower (item : Nat) : Bool :=
  [1, 2, 3, 7, 8].contains item

def mayDecideAsRepresentatives (manyResidents dispersed authorized : Bool)
    (item : Nat) : Bool :=
  (manyResidents || dispersed) && authorized && !isReservedVillagePower item

theorem reservedPowersStayWithVillageMeeting (manyResidents dispersed authorized : Bool)
    (item : Nat) (h : isReservedVillagePower item = true) :
    mayDecideAsRepresentatives manyResidents dispersed authorized item = false := by
  simp [mayDecideAsRepresentatives, h]

example : mayDecideAsRepresentatives false true true 4 = true := by decide
example : mayDecideAsRepresentatives true true true 8 = false := by decide
example : mayDecideAsRepresentatives true false false 4 = false := by decide

/- 原文
第十三条　村民代表的具体人数由村民会议讨论决定。
村民代表由村民按每五户至十五户推选一人，或者由各村民小组推选若干人。
按户推选村民代表的，应当由推选户十八周岁以上的户代表参加推选，具体推选户数由村民会议决定。
村民小组推选村民代表的，应当召开村民小组会议，由本村民小组有选举权的三分之二以上村民或者三分之二以上的户的代表参加，采用无记名投票或者举手表决方式，按得票数从高到低产生，但是每户只能产生一名村民代表。
-/

/- 第四款的村民小组推选。村民小组会议须满足有选举权村民或户代表达到对应总数三分之二的任一出席门槛，每户至多产生一名代表 -/
def reachesTwoThirds (present total : Nat) : Bool :=
  decide (2 * total ≤ 3 * present)

def meetsGroupSelectionChecks (votersPresent votersTotal householdsRepresented
    householdsTotal maxSelectedPerHousehold : Nat) : Bool :=
  (reachesTwoThirds votersPresent votersTotal ||
    reachesTwoThirds householdsRepresented householdsTotal) &&
  decide (maxSelectedPerHousehold ≤ 1)

theorem eitherQuorumSufficesWithHouseholdLimit
    (votersPresent votersTotal householdsRepresented householdsTotal maxSelectedPerHousehold : Nat)
    (quorum : reachesTwoThirds votersPresent votersTotal = true ∨
      reachesTwoThirds householdsRepresented householdsTotal = true)
    (limit : maxSelectedPerHousehold ≤ 1) :
    meetsGroupSelectionChecks votersPresent votersTotal householdsRepresented
      householdsTotal maxSelectedPerHousehold = true := by
  rcases quorum with first | second
  · simp [meetsGroupSelectionChecks, first, limit]
  · simp [meetsGroupSelectionChecks, second, limit]

example : meetsGroupSelectionChecks 4 9 4 6 1 = true := by decide
example : meetsGroupSelectionChecks 5 9 3 6 1 = false := by decide
example : meetsGroupSelectionChecks 6 9 4 6 2 = false := by decide

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国村民委员会组织法》办法»

import Std

/- 《天津市村民委员会选举办法》
天津市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-05-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
-/

namespace LocalLaw.«天津市».«本级».«天津市村民委员会选举办法»

/- 原文
第三十六条　村民委员会的任期，从公布新的村民委员会成员开始到公布选举出下一届村民委员会成员为止。
-/

/- 任期的公告起止。从公布本届成员至公布下届选举成员为止，以事件顺序号表示 -/
def inVillageCommitteeTerm (announcedCurrent announcedNext currentEvent : Nat) : Bool :=
  decide (announcedCurrent ≤ currentEvent ∧ currentEvent < announcedNext)

theorem villageCommitteeTermPublicationBoundary : inVillageCommitteeTerm 10 20 10 = true ∧ inVillageCommitteeTerm 10 20 20 = false := by decide

example : inVillageCommitteeTerm 10 20 19 = true := by decide
example : inVillageCommitteeTerm 10 20 9 = false := by decide

/- 原文
第四十一条　被罢免的村民委员会成员，自罢免要求通过之日起终止职务，十日内办理完工作交接手续。
-/

/- 罢免后交接时限。罢免要求通过日起终止职务，交接应在十日内完成 -/
def removedMemberHandoverTimely (removalApproved : Bool) (daysSinceApproval : Nat) : Bool :=
  removalApproved && decide (daysSinceApproval ≤ 10)

theorem villageCommitteeHandoverBoundary : removedMemberHandoverTimely true 10 = true ∧ removedMemberHandoverTimely true 11 = false := by decide

example : removedMemberHandoverTimely true 9 = true := by decide
example : removedMemberHandoverTimely false 9 = false := by decide

/- 原文
第四十九条　以暴力、威胁、欺骗、贿赂、伪造选票、虚报选举票数等不正当手段当选村民委员会成员的，当选无效。
-/

/- 以不正当手段当选无效。条示不正当手段促成村委会成员当选的，当选无效 -/
def irregularVillageElectionInvalid (elected councilMember electionWonByUnlawfulMeans : Bool) : Bool :=
  elected && councilMember && electionWonByUnlawfulMeans

theorem villageElectionInvalidityBoundary : irregularVillageElectionInvalid true true true = true := by decide

example : irregularVillageElectionInvalid true true true = true := by decide
example : irregularVillageElectionInvalid true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市村民委员会选举办法»

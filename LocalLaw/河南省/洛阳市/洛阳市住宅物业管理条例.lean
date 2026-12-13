import Std

/- 《洛阳市住宅物业管理条例》
洛阳市人民代表大会常务委员会 · 索引公布日 2023-08-24，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a920048af3392
-/

namespace LocalLaw.«河南省».«洛阳市».«洛阳市住宅物业管理条例»

/- 原文
第四条　坚持中国共产党的领导，充分发挥社区党组织的战斗堡垒作用和党员带头作用，建立健全社区党组织领导下的居（村）民委员会、业主委员会或者物业管理委员会、物业服务人协调运行机制，形成治理合力。
-/

/- 物业管理协调运行机制。由社区党组织领导，居（村）民委员会、业主委员会或物业管理委员会、物业服务人共同纳入协调机制。 -/
def coordinationMechanism (communityPartyLeadership residentsCommittee ownersCommittee
    propertyManagementCommittee propertyServiceProvider : Bool) : Bool :=
  communityPartyLeadership && residentsCommittee &&
  (ownersCommittee || propertyManagementCommittee) && propertyServiceProvider
theorem managementCommitteeCanFillCommitteeRole :
    coordinationMechanism true true false true true = true := by decide
example : coordinationMechanism true true true false true = true := by decide
example : coordinationMechanism true true false false true = false := by decide
example : coordinationMechanism true true true true false = false := by decide

end LocalLaw.«河南省».«洛阳市».«洛阳市住宅物业管理条例»

import Std

/- 《德阳市物业管理条例》
德阳市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市物业管理条例»

/- 原文
第四条　本市物业管理纳入社区治理体系，构建党建引领、政府推动、业主自治、多方参与、协商共建、科技支撑的工作格局。
建立中国共产党基层组织领导下的居（村）民委员会、业主、业主组织、物业服务人等共同参与的协调运行机制，构建共建共治共享的社区治理体系。
-/

/- 社区治理协调运行机制。物业管理纳入社区治理体系。协调运行机制由党的基层组织领导，并由居（村）民委员会、业主、业主组织、物业服务人等共同参与。 -/
def rule4 (communityGovernance partyLeadership residentCommittee owners ownerOrganizations propertyService : Bool) : Bool :=
  communityGovernance && partyLeadership && residentCommittee && owners && ownerOrganizations && propertyService

theorem ownersAndOwnerOrganizationsBothParticipate : rule4 true true true true true true = true ∧ rule4 true true true true false true = false := by decide

example : rule4 true true true true true true = true := by decide
example : rule4 true true true true false true = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市物业管理条例»

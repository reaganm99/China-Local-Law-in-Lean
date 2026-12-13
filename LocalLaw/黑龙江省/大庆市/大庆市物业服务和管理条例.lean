import Std

/- 《大庆市物业服务和管理条例》
大庆市人民代表大会常务委员会 · 索引公布日 2025-08-11，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市物业服务和管理条例»

/- 原文
第十七条　管理规约应当对下列主要事项作出规定，对全体业主具有约束力：
（一）物业的使用、维护和管理；
（二）物业共用部位和共用设施设备的经营以及收益分配；
（三）维修资金筹集、管理和使用；
（四）业主应当履行的义务；
（五）业主共同利益的维护；
（六）业主共同管理权的行使；
（七）违反管理规约应当承担的责任。
-/

/- 管理规约主要事项。管理规约应当覆盖条文所列七类主要事项 -/
def covenantCoversRequiredMatters
    (useAndMaintenance commonPropertyRevenue repairFunds ownerDuties
      commonInterests jointManagement breachLiability : Bool) : Bool :=
  useAndMaintenance && commonPropertyRevenue && repairFunds && ownerDuties &&
    commonInterests && jointManagement && breachLiability

theorem covenantRequiresBreachLiability (a b c d e f : Bool) :
    covenantCoversRequiredMatters a b c d e f false = false := by
  simp [covenantCoversRequiredMatters]

example : covenantCoversRequiredMatters true true true true true true true = true := by decide
example : covenantCoversRequiredMatters true false true true true true true = false := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市物业服务和管理条例»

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


/- 《大庆市物业服务和管理条例》
大庆市人民代表大会常务委员会 · 索引公布日 2025-08-11，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfe8468c0477
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市物业服务和管理条例».Extra22

/- 原文
第二十二条　业主大会自首次业主大会会议表决通过管理规约、业主大会议事规则之日起成立。
-/

/- 首次业主大会会议表决通过管理规约和业主大会议事规则后的成立起点。同一首次会议须表决通过两项文件，业主大会从该会议日期起成立。以自然数表示有序日期。 -/
def ownersAssemblyEstablished (meetingDay day : Nat)
    (approvedCovenant approvedProcedure : Bool) : Prop :=
  approvedCovenant = true ∧ approvedProcedure = true ∧ meetingDay ≤ day

theorem established_from_first_meeting_day (meetingDay day : Nat) :
    ownersAssemblyEstablished meetingDay day true true ↔ meetingDay ≤ day := by
  simp [ownersAssemblyEstablished]

example : ownersAssemblyEstablished 5 5 true true := by
  unfold ownersAssemblyEstablished
  decide
example : ¬ ownersAssemblyEstablished 5 4 true true := by
  unfold ownersAssemblyEstablished
  decide
example : ¬ ownersAssemblyEstablished 5 5 true false := by
  unfold ownersAssemblyEstablished
  decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市物业服务和管理条例».Extra22

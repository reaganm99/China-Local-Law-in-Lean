import Std

/- 《厦门市生态环境保护条例》
厦门市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市生态环境保护条例»

/- 原文
第十条　生态环境、城市管理行政执法等部门获取的自动监测数据及其委托的已依法备案的生态环境监测机构按照规定程序获取的监测数据，可以作为生态环境执法和管理的依据。
-/

/- 监测数据作为执法和管理依据。列明部门获取的自动监测数据以及其委托的已备案机构按程序取得的数据可以作为依据 -/
def MayUseMonitoringData
    (departmentAutomatic commissioned filed followsProcedure : Bool) : Prop :=
  departmentAutomatic = true ∨
    (commissioned = true ∧ filed = true ∧ followsProcedure = true)

theorem commissionedMonitoringMayBeUsed
    (departmentAutomatic commissioned filed followsProcedure : Bool)
    (commission : commissioned = true) (filing : filed = true)
    (procedure : followsProcedure = true) :
    MayUseMonitoringData departmentAutomatic commissioned filed followsProcedure :=
  Or.inr ⟨commission, filing, procedure⟩

example : MayUseMonitoringData false true true true := by
  unfold MayUseMonitoringData
  decide

example : ¬ MayUseMonitoringData false true false true := by
  unfold MayUseMonitoringData
  decide

end LocalLaw.«福建省».«厦门市».«厦门市生态环境保护条例»


/- 《厦门市生态环境保护条例》
厦门市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-10-09
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市生态环境保护条例».Extra7

/- 原文
第七条　建立与周边地区政府间的生态环境保护协助和污染防治联动协作机制，协商污染防治以及生态环境保护重大事项，强化生态环境资源信息共享以及污染预警应急联动，共同推进区域生态环境协同保护。
-/

/- 与周边地区政府的生态环境协作。建立环保协助及污染防治联动机制，协商污染防治和环保重大事项，强化资源信息共享与污染预警应急联动，共同推进区域协同保护 -/
structure RegionalProtection where
  protectionAndPollutionMechanism : Bool
  pollutionConsultation : Bool
  majorProtectionConsultation : Bool
  environmentalResourceInformationSharing : Bool
  pollutionWarningAndEmergencyCoordination : Bool
  jointRegionalProtection : Bool

def coversCooperationMeasures (plan : RegionalProtection) : Bool :=
  plan.protectionAndPollutionMechanism && plan.pollutionConsultation &&
  plan.majorProtectionConsultation && plan.environmentalResourceInformationSharing &&
  plan.pollutionWarningAndEmergencyCoordination && plan.jointRegionalProtection

theorem sharing_without_emergency_coordination_incomplete :
    coversCooperationMeasures ⟨true, true, true, true, false, true⟩ = false := by decide

example : coversCooperationMeasures ⟨true, true, true, true, true, true⟩ = true := by decide
example : coversCooperationMeasures ⟨true, true, true, false, true, true⟩ = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市生态环境保护条例».Extra7

import Std

/- 《邯郸市气象灾害防御条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2026-04-15，施行日 2026-04-15
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市气象灾害防御条例»

/- 原文
第九条　气象主管机构应当组织对下列规划和建设项目进行以气象灾害风险评估为重点的气候可行性论证：
（一）国土空间规划、重点领域或者区域发展建设规划；
（二）重大基础设施、公共工程和大型工程建设项目；
（三）重大区域性经济开发、区域农业农村结构调整建设项目；
（四）大型太阳能、风能等气候资源开发利用建设项目；
（五）其他依法应当进行气候可行性论证的规划和建设项目。
-/

/- 规划和建设项目的气候可行性论证。气象主管机构应对列举或依法应论证的规划和建设项目组织以气象灾害风险评估为重点的气候可行性论证 -/
inductive ClimateAssessmentCategory where
  | specifiedPlanning | majorInfrastructureOrPublicOrLargeProject
  | specifiedRegionalDevelopmentOrAgriculturalAdjustment
  | largeClimateResourceDevelopment | other

def organizeClimateAssessment (category : ClimateAssessmentCategory)
    (otherwiseRequiredByLaw : Bool) : Bool :=
  match category with
  | .other => otherwiseRequiredByLaw
  | _ => true

theorem assessment_for_major_projects_or_other_legal_case (legalRequirement : Bool) :
    organizeClimateAssessment .majorInfrastructureOrPublicOrLargeProject legalRequirement =
      true ∧ organizeClimateAssessment .other legalRequirement = legalRequirement :=
  ⟨rfl, rfl⟩

example : organizeClimateAssessment .largeClimateResourceDevelopment false = true := rfl
example : organizeClimateAssessment .other false = false := rfl
example : organizeClimateAssessment .other true = true := rfl

/- 原文
第二十条　广播电台、电视台应当每天在固定时段播出由气象主管机构所属的气象台（站）制作的天气预报节目，变更播出时间应征得有关气象台（站）的同意。
-/

/- 广播电台和电视台的天气预报播出时段。广播电台和电视台应每天定时播出指定气象台站制作的天气预报，变更播出时间须经有关气象台站同意 -/
def forecastBroadcastComplies
    (broadcastDaily producedByDesignatedStation changedSlot stationConsent : Bool) : Bool :=
  broadcastDaily && producedByDesignatedStation && (!changedSlot || stationConsent)

theorem changed_forecast_slot_complies_iff_station_consents (consent : Bool) :
    forecastBroadcastComplies true true true consent = true ↔ consent = true := by
  rfl

example : forecastBroadcastComplies true true false false = true := rfl
example : forecastBroadcastComplies true true true false = false := rfl
example : forecastBroadcastComplies true false true true = false := rfl

end LocalLaw.«河北省».«邯郸市».«邯郸市气象灾害防御条例»

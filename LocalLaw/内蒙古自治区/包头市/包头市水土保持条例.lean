import Std

/- 《包头市水土保持条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市水土保持条例»

/- 原文
第十五条　水土保持方案实行分级审批制度。除由国家和自治区审批的开发建设项目外，市和旗县区人民政府及其有关部门审批、核准、备案的生产建设项目，其水土保持方案由同级人民政府水行政主管部门审批。
水土保持方案未经原审批部门批准不得变更。
-/

/- 水土保持方案分级审批。市或旗县区办理且不属于国家或自治区审批例外的项目，由同级水行政主管部门审批方案。 -/
def sameLevelWaterApproval (higherLevelApproval localProcessing : Bool) : Bool :=
  !higherLevelApproval && localProcessing

theorem higherApprovalExcludesLocalRule (localProcessing : Bool) :
    sameLevelWaterApproval true localProcessing = false := rfl

example : sameLevelWaterApproval false true = true := rfl
example : sameLevelWaterApproval false false = false := rfl

/- 原文
第二十九条　对可能造成严重水土流失的大中型生产建设项目，生产建设单位应当自行或者委托具有相应技术条件的机构对生产建设活动造成的水土流失进行监测，并将监测情况按季度上报当地水行政主管部门。
实施水土保持区域评估的开发区，已由开发区管理机构统一开展水土保持监测的，区域内项目可不再单独开展监测。
-/

/- 项目水土流失单独监测。可能造成严重水土流失的大中型项目应监测。实施区域评估且已由开发区管理机构统一监测的开发区内项目可免单独监测。 -/
def separateMonitoringRequired
    (mediumOrLarge seriousRisk assessedDevelopmentZone unifiedMonitoring : Bool) : Bool :=
  (mediumOrLarge && seriousRisk) && !(assessedDevelopmentZone && unifiedMonitoring)

theorem assessmentAloneDoesNotExempt :
    separateMonitoringRequired true true true false = true := rfl

example : separateMonitoringRequired true true false true = true := rfl
example : separateMonitoringRequired true true true true = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市水土保持条例»


/- 《包头市水土保持条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dbb0f976c9
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市水土保持条例».Extra20

/- 原文
第二十条　使用专项经费正在治理的水土保持项目区，除安排水土保持建设项目外，不再安排其他建设项目。
-/

/- 全文。使用专项经费治理的项目区内不得安排其他建设项目。 -/
def soilConservationProjectLimit20 (projectAreaUnderTreatment specialFunds soilConservationConstruction : Bool) : Bool := projectAreaUnderTreatment && specialFunds && !soilConservationConstruction
theorem soilConservationProjectLimit20Positive : soilConservationProjectLimit20 true true false = true := rfl
example : soilConservationProjectLimit20 true true false = true := rfl
example : soilConservationProjectLimit20 true true true = false := rfl

end LocalLaw.«内蒙古自治区».«包头市».«包头市水土保持条例».Extra20

import Std

/- 《内蒙古自治区水土保持条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2024-07-25，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360334282dd5
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区水土保持条例»

/- 原文
第二十一条　水土保持方案实行分级审批。
旗县级以上人民政府及其有关部门审批、核准、备案的生产建设项目，其水土保持方案由同级人民政府水行政主管部门或者政府确定的具有审批职能的部门审批。
跨行政区域的生产建设项目，其水土保持方案由共同的上一级人民政府水行政主管部门或者政府确定的具有审批职能的部门审批。
-/

/- 水土保持方案分级审批。旗县级以上政府及有关部门审批、核准或备案的项目，方案原则上由同级审批；跨行政区域的项目适用共同上一级审批。 -/
inductive Decision
  | approved | authorized | filed | none
  deriving DecidableEq

inductive ApprovalLevel
  | sameLevel | commonSuperior | unspecified
  deriving DecidableEq

def approvalLevel (crossArea countyOrAbove : Bool) (decision : Decision) : ApprovalLevel :=
  if crossArea then .commonSuperior
  else if countyOrAbove && decide (decision ≠ .none) then .sameLevel
  else .unspecified

theorem crossAreaUsesCommonSuperior (countyOrAbove : Bool) (decision : Decision) :
    approvalLevel true countyOrAbove decision = .commonSuperior := rfl

example : approvalLevel false true .filed = .sameLevel := by decide
example : approvalLevel false false .authorized ≠ .sameLevel := by decide
example : approvalLevel true true .approved = .commonSuperior := by decide

/- 原文
第三十五条　对可能造成严重水土流失的大中型生产建设项目，生产建设单位应当自行或者委托具有相应技术条件的机构对生产建设活动造成的水土流失进行监测，并将监测情况按季度上报当地水行政主管部门。
实施水土保持区域评估的开发区，已由开发区管理机构统一开展水土保持监测的，区域内项目可不再单独开展监测。
-/

/- 生产建设项目单独监测的触发条件和例外。可能造成严重水土流失的大中型项目触发监测要求；已实施水土保持区域评估且由开发区管理机构统一监测的区域内项目可免于单独监测。 -/
def requiresSeparateMonitoring
    (mediumOrLarge seriousLoss inAssessedZone zoneAuthorityMonitors : Bool) : Bool :=
  mediumOrLarge && seriousLoss && !(inAssessedZone && zoneAuthorityMonitors)

theorem regionalMonitoringExemptsSeparateMonitoring :
    requiresSeparateMonitoring true true true true = false := rfl

example : requiresSeparateMonitoring true true true false = true := rfl
example : requiresSeparateMonitoring true true false true = true := rfl
example : requiresSeparateMonitoring false true false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区水土保持条例»

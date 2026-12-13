import Std

/- 《呼和浩特市中心城区环城水带保护条例》
呼和浩特市人民代表大会常务委员会 · 索引公布日 2024-08-01，施行日 2024-09-01
https://flk.npc.gov.cn/detail?id=ff80818191504445019192b8d3a90ee6
-/

namespace LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市中心城区环城水带保护条例»

/- 原文
第二条　本条例适用于呼和浩特中心城区环城水带（以下简称环城水带）的规划建设、保护利用和监督管理。
本条例所称环城水带，是指北至京藏高速，南至银河南街，东至哈拉沁路、万通路，西至西二环快速路，包含东河、小黑河、扎达盖河、乌里沙河流经中心城区的河道、滨水绿地及其附属设施。
-/

/- 环城水带设施的空间范围及事项适用。对位于所列界址范围、属于列举河流中心城区河道或其滨水绿地、附属设施的对象，条例适用于规划建设、保护利用和监督管理。 -/
inductive WaterBeltActivity where
  | planningAndConstruction | protectionAndUse | supervisionAndManagement | other

def waterBeltActivityCovered (withinBoundaries listedRiverFeature : Bool) :
    WaterBeltActivity → Bool
  | .planningAndConstruction | .protectionAndUse | .supervisionAndManagement =>
      withinBoundaries && listedRiverFeature
  | .other => false

theorem boundaryForCoveredWaterBeltActivities (withinBoundaries : Bool) :
    waterBeltActivityCovered withinBoundaries true .planningAndConstruction = withinBoundaries ∧
    waterBeltActivityCovered withinBoundaries true .protectionAndUse = withinBoundaries ∧
    waterBeltActivityCovered withinBoundaries true .supervisionAndManagement = withinBoundaries := by
  simp [waterBeltActivityCovered]

example : waterBeltActivityCovered true true .supervisionAndManagement = true := rfl
example : waterBeltActivityCovered false true .protectionAndUse = false := rfl
example : waterBeltActivityCovered true false .planningAndConstruction = false := rfl

/- 原文
第十二条　市人民政府和新城区、回民区、玉泉区、赛罕区人民政府生态环境主管部门负责依法定期开展水环境监测，通报监测数据。
市人民政府和新城区、回民区、玉泉区、赛罕区人民政府水行政主管部门负责实施环城水带内水资源的管理工作，对环城水带内河道、河岸护堤、防护栏、水资源开发利用等基础情况定期进行调查，建立和完善水资源档案和动态保护体系，及时补充更新环城水带内水资源档案。
-/

/- 市及四区主管部门的监测和调查分工。市及四区生态环境主管部门定期监测水环境并通报数据，水行政主管部门定期调查环城水带水资源等基础情况。 -/
inductive WaterBeltDepartment where
  | ecology | waterAdministration

inductive WaterBeltTask where
  | periodicMonitoring | reportMonitoringData | periodicSurvey

def assignedWaterBeltTask (listedGovernment : Bool) :
    WaterBeltDepartment → WaterBeltTask → Bool
  | .ecology, .periodicMonitoring | .ecology, .reportMonitoringData
  | .waterAdministration, .periodicSurvey => listedGovernment
  | _, _ => false

theorem monitoringAndSurveyAssignedByDepartment (listedGovernment : Bool)
    (office : WaterBeltDepartment) :
    (assignedWaterBeltTask listedGovernment office .periodicMonitoring = true ∧
      assignedWaterBeltTask listedGovernment office .reportMonitoringData = true ↔
      listedGovernment = true ∧ office = .ecology) ∧
    (assignedWaterBeltTask listedGovernment office .periodicSurvey = true ↔
      listedGovernment = true ∧ office = .waterAdministration) := by
  cases office <;> simp [assignedWaterBeltTask]

example : assignedWaterBeltTask true .ecology .reportMonitoringData = true := rfl
example : assignedWaterBeltTask true .waterAdministration .periodicMonitoring = false := rfl
example : assignedWaterBeltTask false .waterAdministration .periodicSurvey = false := rfl

end LocalLaw.«内蒙古自治区».«呼和浩特市».«呼和浩特市中心城区环城水带保护条例»

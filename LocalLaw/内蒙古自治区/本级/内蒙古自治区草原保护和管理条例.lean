import Std

/- 《内蒙古自治区草原保护和管理条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0569f83213d86
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区草原保护和管理条例»

/- 原文
第四十三条　除抢险救灾和牧民搬迁的机动车辆外，禁止机动车辆离开道路在草原上行驶，破坏草原植被；因从事地质勘探、科学考察等活动确需离开道路在草原上行驶的，应当事先向所在地旗县级人民政府草原行政主管部门报告行驶区域和行驶路线，并按照报告的行驶区域和行驶路线在草原上行驶。
-/

/- 勘探考察等活动确需驾车离开道路在草原上行驶。事先向所在地旗县级政府草原行政主管部门报告区域、路线并依照报告行驶 -/
def necessaryOffRoadTravelDuties
    (areaReportedInAdvance routeReportedInAdvance followsArea followsRoute : Bool) : Bool :=
  areaReportedInAdvance && routeReportedInAdvance && followsArea && followsRoute

theorem deviationFromReportedRouteFails (areaReported routeReported followsArea : Bool) :
    necessaryOffRoadTravelDuties areaReported routeReported followsArea false = false := by
  simp [necessaryOffRoadTravelDuties]

example : necessaryOffRoadTravelDuties true true true true = true := rfl
example : necessaryOffRoadTravelDuties true false true true = false := rfl

/- 原文
第五十五条　草原监督检查人员履行监督检查职责时，有权采取下列措施：
（一）要求被检查单位或者个人提供有关草原权属的文件和资料，进行查阅或者复制；
（二）要求被检查单位或者个人对草原权属等问题作出说明；
（三）进入违法现场进行拍照、摄像和勘测；
（四）责令被检查单位或者个人停止违反草原法律、法规的行为，履行法定义务。
-/

/- 履行草原监督检查职责时的第一项措施。可以要求被检查单位或个人提供有关草原权属文件资料并查阅或复制 -/
def ownershipDocumentMeasure (onInspectionDuty relatesToGrasslandTitle : Bool) : Bool :=
  onInspectionDuty && relatesToGrasslandTitle

theorem unrelatedMaterialsOutsideFirstMeasure (onInspectionDuty : Bool) :
    ownershipDocumentMeasure onInspectionDuty false = false := by
  simp [ownershipDocumentMeasure]

example : ownershipDocumentMeasure true true = true := rfl
example : ownershipDocumentMeasure true false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区草原保护和管理条例»

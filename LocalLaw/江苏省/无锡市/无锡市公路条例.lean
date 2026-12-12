import Std

/- 《无锡市公路条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb15ed1049a5
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市公路条例»

/- 原文
第六条　国道、省道的监督管理由市交通运输主管部门负责，也可以根据实际需要依法委托县级市、区交通运输主管部门具体实施；县道、乡道的监督管理由县级市、区交通运输主管部门负责；村道的管理由镇人民政府、街道办事处负责。
交通运输主管部门所属的交通运输综合执法机构具体承担公路行政处罚以及与行政处罚相关的行政检查、行政强制等执法职能。
-/

/- 各类公路的监管和管理职责。国道、省道由市交通运输主管部门监管，可按实际需要依法委托县级市、区交通运输主管部门具体实施。县道、乡道由县级市、区交通运输主管部门监管，村道由镇人民政府、街道办事处管理。 -/
inductive RoadClass where
  | national
  | provincial
  | county
  | township
  | village

inductive ImplementingBody where
  | municipalTransport
  | countyOrDistrictTransport
  | townGovernmentOrSubdistrict
  deriving DecidableEq

def implementingBody (road : RoadClass) (needed lawfullyEntrusted : Bool) : ImplementingBody :=
  match road with
  | .national | .provincial =>
      if needed && lawfullyEntrusted then .countyOrDistrictTransport else .municipalTransport
  | .county | .township => .countyOrDistrictTransport
  | .village => .townGovernmentOrSubdistrict

theorem village_road_assignment_is_local (needed lawfullyEntrusted : Bool) :
    implementingBody .village needed lawfullyEntrusted = .townGovernmentOrSubdistrict := rfl

example : implementingBody .provincial true true = .countyOrDistrictTransport := by decide
example : implementingBody .national true false ≠ .countyOrDistrictTransport := by decide

/- 原文
第十七条　规划建设轨道交通、城市道路、河道、管道、线缆等各类设施涉及上跨、下穿或者并行于规划公路的，应当征求交通运输主管部门意见，符合公路工程技术标准和相关规定的几何尺寸和净空要求，并按照有关规定预留公路改建和扩建空间。
-/

/- 与规划公路交叉或者并行的设施规划建设。规划建设的设施上跨、下穿或并行于规划公路时，应征求交通运输主管部门意见，满足规定的几何尺寸与净空要求，并按规定预留公路改建和扩建空间。 -/
def facilityPlanningCompliant (over under parallel consulted dimensions clearance reserved : Bool) : Bool :=
  !(over || under || parallel) || (consulted && dimensions && clearance && reserved)

theorem related_facility_requires_consultation (over under parallel : Bool)
    (related : (over || under || parallel) = true) :
    facilityPlanningCompliant over under parallel false true true true = false := by
  simp [facilityPlanningCompliant, related]

example : facilityPlanningCompliant false true false true true true true = true := by decide
example : facilityPlanningCompliant true false false true true false true = false := by decide
example : facilityPlanningCompliant false false false false false false false = true := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市公路条例»

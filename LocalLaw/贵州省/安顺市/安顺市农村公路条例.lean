import Std

/- 《安顺市农村公路条例》
安顺市人民代表大会常务委员会 · 索引公布日 2023-10-16，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018badae645b3154
-/

namespace LocalLaw.«贵州省».«安顺市».«安顺市农村公路条例»

/- 原文
第五条　市人民政府交通运输主管部门主管全市农村公路工作，其所属农村公路管理机构具体负责农村公路建设、养护的行业管理和业务指导。
县级人民政府交通运输主管部门主管本辖区农村公路工作，其所属农村公路管理机构具体负责县道建设、管理、养护工作，指导乡镇人民政府、街道办事处做好乡道、村道、组道的建设、管理、养护工作。
县级以上人民政府发展和改革、财政、公安、农业农村等部门，按照职责分工，做好农村公路相关工作。
-/

/- 县级农村公路管理机构职责。县级农村公路管理机构具体负责县道建设、管理、养护，并指导乡镇、街道完成乡道、村道、组道的建设、管理、养护。 -/
def article5 (countyRoadConstruction countyRoadManagement countyRoadMaintenance guidanceForTownshipAndSubdistrict : Bool) : Bool :=
  countyRoadConstruction && countyRoadManagement && countyRoadMaintenance && guidanceForTownshipAndSubdistrict

theorem countyRoadAgencyProvidesGuidance (countyRoadConstruction countyRoadManagement countyRoadMaintenance guidanceForTownshipAndSubdistrict : Bool)
    (h : article5 countyRoadConstruction countyRoadManagement countyRoadMaintenance guidanceForTownshipAndSubdistrict = true) : guidanceForTownshipAndSubdistrict = true := by
  simp [article5, Bool.and_eq_true] at h
  exact h.2

example : article5 true true true true = true := by decide
example : article5 true true true false = false := by decide

/- 原文
第二十五条　农村公路管理机构按照农村公路养护责任清单组织编制养护计划，报本级交通运输主管部门批准实施。
-/

/- 农村公路养护计划。管理机构依据养护责任清单编制计划，并报本级交通运输主管部门批准实施。 -/
def article25 (preparedByManagementAgency basedOnResponsibilityList approvedBySameLevelTransportAuthority : Bool) : Bool :=
  preparedByManagementAgency && basedOnResponsibilityList && approvedBySameLevelTransportAuthority

theorem maintenancePlanRequiresApproval (preparedByManagementAgency basedOnResponsibilityList approvedBySameLevelTransportAuthority : Bool)
    (h : article25 preparedByManagementAgency basedOnResponsibilityList approvedBySameLevelTransportAuthority = true) : approvedBySameLevelTransportAuthority = true := by
  simp [article25, Bool.and_eq_true] at h
  exact h.2

example : article25 true true true = true := by decide
example : article25 true true false = false := by decide

/- 原文
第二十七条　农村公路应当按照国家和省的有关技术规范、操作规程进行养护，保持路基、边坡稳定，边沟、涵洞畅通，路面构造物及附属设施完好。
-/

/- 农村公路养护结果。按有关规范养护后应保持路基和边坡稳定、排水设施通畅，以及路面构造物和附属设施完好。 -/
def article27 (stableRoadbed stableSlopes clearSideDitches clearCulverts intactRoadwayStructures intactAncillaryFacilities : Bool) : Bool :=
  stableRoadbed && stableSlopes && clearSideDitches && clearCulverts && intactRoadwayStructures && intactAncillaryFacilities

theorem maintenancePreservesAncillaryFacilities (stableRoadbed stableSlopes clearSideDitches clearCulverts intactRoadwayStructures intactAncillaryFacilities : Bool)
    (h : article27 stableRoadbed stableSlopes clearSideDitches clearCulverts intactRoadwayStructures intactAncillaryFacilities = true) : intactAncillaryFacilities = true := by
  simp [article27, Bool.and_eq_true] at h
  exact h.2

example : article27 true true true true true true = true := by decide
example : article27 true true true true true false = false := by decide

/- 原文
第三十二条　客运、货运经营者应当落实安全主体责任，加强车辆动态监管，确保车辆技术状况良好，组织司乘人员开展教育培训，保障运营安全。
交通运输、公安、应急管理等相关部门应当按照职责分工对农村公路运营进行安全监管。
-/

/- 农村公路运营管理义务。客货运经营者落实主体责任，履行车辆动态监管、车况保障和司乘培训义务，有关部门依法按职责分工监管。 -/
def article32 (operatorAccountability fleetMonitoring goodVehicleCondition driverAndCrewTraining : Bool) : Bool :=
  operatorAccountability && fleetMonitoring && goodVehicleCondition && driverAndCrewTraining

theorem carrierDutiesRequireStaffTraining (operatorAccountability fleetMonitoring goodVehicleCondition driverAndCrewTraining : Bool)
    (h : article32 operatorAccountability fleetMonitoring goodVehicleCondition driverAndCrewTraining = true) : driverAndCrewTraining = true := by
  simp [article32, Bool.and_eq_true] at h
  exact h.2

example : article32 true true true true = true := by decide
example : article32 true true true false = false := by decide

/- 原文
第四十一条　国家机关及其工作人员在农村公路管理工作中有玩忽职守、滥用职权、徇私舞弊等行为尚不构成犯罪的，对直接负责的主管人员和其他直接责任人依法给予处分。
-/

/- 农村公路管理处分。管理中的国家机关及其工作人员有失职、滥权或徇私等行为且尚不构成犯罪时，对直接负责主管人员和其他直接责任人依法处分。 -/
def article41 (publicAgencyMisconduct roadManagement coveredMisconduct noncriminal directlyResponsible : Bool) : Bool :=
  publicAgencyMisconduct && roadManagement && coveredMisconduct && noncriminal && directlyResponsible

theorem roadDisciplineRequiresDirectResponsibility (publicAgencyMisconduct roadManagement coveredMisconduct noncriminal directlyResponsible : Bool)
    (h : article41 publicAgencyMisconduct roadManagement coveredMisconduct noncriminal directlyResponsible = true) : directlyResponsible = true := by
  simp [article41, Bool.and_eq_true] at h
  exact h.2

example : article41 true true true true true = true := by decide
example : article41 true true true true false = false := by decide

end LocalLaw.«贵州省».«安顺市».«安顺市农村公路条例»

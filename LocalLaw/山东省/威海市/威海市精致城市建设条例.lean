import Std

/- 《威海市精致城市建设条例》
威海市人民代表大会常务委员会 · 索引公布日 2020-09-28，施行日 2020-11-01
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
-/

namespace LocalLaw.«山东省».«威海市».«威海市精致城市建设条例»

/- 原文
第十七条　编制城市地下管线综合规划应当综合考虑城市发展远景和人民防空需要，结合地下空间开发利用、地下管线、道路交通等专项规划，合理确定工程布局、管线敷设方式、管线种类、断面形式、平面位置、竖向控制等建设要素，实现建设规模、时序与城市发展相协调。
-/

/- 城市地下管线综合规划的民用规划要求。考虑城市发展远景，结合有关专项规划，确定建设要素，并使建设规模和时序与城市发展协调。 -/
structure CivilPlanningChecks where
  considersCityOutlook : Bool
  integratesSpecializedPlans : Bool
  determinesEngineeringLayout : Bool
  determinesLayingMethod : Bool
  determinesPipeTypes : Bool
  determinesCrossSections : Bool
  determinesHorizontalPosition : Bool
  determinesVerticalControls : Bool
  coordinatesScale : Bool
  coordinatesTiming : Bool

def civilPlanningRequirements (checks : CivilPlanningChecks) : Bool :=
  checks.coordinatesTiming && checks.coordinatesScale && checks.considersCityOutlook &&
    checks.integratesSpecializedPlans && checks.determinesEngineeringLayout &&
    checks.determinesLayingMethod && checks.determinesPipeTypes &&
    checks.determinesCrossSections && checks.determinesHorizontalPosition &&
    checks.determinesVerticalControls

theorem inconsistentTimingFails (checks : CivilPlanningChecks)
    (h : checks.coordinatesTiming = false) : civilPlanningRequirements checks = false := by
  simp [civilPlanningRequirements, h]

example : civilPlanningRequirements ⟨true,true,true,true,true,true,true,true,true,true⟩ = true := rfl
example : civilPlanningRequirements ⟨true,false,true,true,true,true,true,true,true,true⟩ = false := rfl

/- 原文
第五十八条　城市道路两侧的环境和秩序管理实行"门前三包"管理责任制。
"门前三包"的责任区域和管理要求由镇人民政府、街道办事处与责任人签订"门前三包"协议确定；对"门前三包"的责任区域和管理要求有争议的，由区（县级市）城市建设管理主管部门确定。
-/

/- 城市道路两侧门前三包的确定主体。有争议时由区（县级市）城市建设管理主管部门确定；无争议时由镇政府或街道办事处与责任人签订协议确定。 -/
inductive ResponsibilityDetermination where
  | outsideScope | agreementWithResponsibleParty | districtAuthority
  deriving DecidableEq

def responsibilityDetermination (urbanRoadside disputed : Bool) : ResponsibilityDetermination :=
  if !urbanRoadside then .outsideScope
  else if disputed then .districtAuthority
  else .agreementWithResponsibleParty

theorem disputeUsesDistrictDetermination :
    responsibilityDetermination true true = .districtAuthority := rfl

example : responsibilityDetermination true false = .agreementWithResponsibleParty := rfl
example : responsibilityDetermination false true ≠ .districtAuthority := by decide

/- 原文
第六十七条　大型公园、广场，机场、车站、码头等公共场所应当配备必要的应急医疗救护物品，滨海公园还应当配备必要的救生物品，其管理服务人员应当接受必要的医疗救护和救生培训。
-/

/- 滨海公园救生物品和人员培训义务。滨海公园须另配必要救生物品，管理服务人员须接受必要救生培训。 -/
def coastalLifesavingRequirements (coastalPark equipment staffTraining : Bool) : Bool :=
  !coastalPark || (equipment && staffTraining)

theorem coastalEquipmentAloneInsufficient :
    coastalLifesavingRequirements true true false = false := rfl

example : coastalLifesavingRequirements true true true = true := rfl
example : coastalLifesavingRequirements true false true = false := rfl

end LocalLaw.«山东省».«威海市».«威海市精致城市建设条例»

import Std

/- 《烟台市海上交通安全条例》
烟台市人民代表大会常务委员会 · 索引公布日 2025-11-21，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356fe1980955
-/

namespace LocalLaw.«山东省».«烟台市».«烟台市海上交通安全条例»

/- 原文
第二十九条　客运船舶经营人应当安排安全管理人员及时纠正乘客不符合安全要求的行为，维护乘客上下船舶秩序，防止发生安全事故，发现异常情况应当及时采取应急措施。
-/

/- 仅表示客运船舶上下船乘客秩序的人员安排，不展开纠正行为和应急措施。。在客运船舶上下船的场景，经营人应安排安全管理人员维护乘客秩序。 -/
def BoardingOrderStaffRequired (passengerVessel boardingOrLeaving : Bool) : Bool :=
  passengerVessel && boardingOrLeaving
theorem boardingOrderNeedsPassengerVessel (boardingOrLeaving : Bool) :
    BoardingOrderStaffRequired false boardingOrLeaving = false := by
  cases boardingOrLeaving <;> decide
example : BoardingOrderStaffRequired true true = true := by decide
example : BoardingOrderStaffRequired true false = false := by decide

/- 原文
第四十四条　接到海上险情报告后，海上搜救成员单位根据海上险情信息和职责分工启动相应的应急预案，并采取应急处置措施。
-/

/- 仅表示接报后启动相应预案的触发条件和职责对应关系，不展开应急处置。。接到海上险情报告后，海上搜救成员单位按险情信息及职责分工启动相应预案。 -/
def ResponsePlanActivationRequired
    (reportReceived memberUnit planMatchesIncident planMatchesAssignment : Bool) : Bool :=
  reportReceived && memberUnit && planMatchesIncident && planMatchesAssignment
theorem planActivationRequiresReport (memberUnit incident assignment : Bool) :
    ResponsePlanActivationRequired false memberUnit incident assignment = false := by
  simp [ResponsePlanActivationRequired]
example : ResponsePlanActivationRequired true true true true = true := by decide
example : ResponsePlanActivationRequired true true true false = false := by decide

/- 原文
第五十四条　海上军事管辖区和军用船舶、海上设施的海上交通安全管理，军用航标的设立和管理，以及为军事目的进行作业或者水上水下活动的管理，不适用本条例。
-/

/- 仅表示本条例所列军事相关管理事项的适用排除，不表示其实际识别或管理方式。。条文所列海上军事管辖区、军用船舶或海上设施的海上交通安全管理，以及军用航标设立管理和军事目的活动管理，排除本条例适用。 -/
inductive MaritimeMatter where
  | militaryAreaTraffic
  | militaryVesselOrFacilityTraffic
  | militaryNavigationMark
  | militaryActivityManagement
  | other
def ExcludedMaritimeMatter : MaritimeMatter → Bool
  | .other => false
  | _ => true
theorem militaryActivityManagementExcluded :
    ExcludedMaritimeMatter .militaryActivityManagement = true := by decide
example : ExcludedMaritimeMatter .militaryNavigationMark = true := by decide
example : ExcludedMaritimeMatter .other = false := by decide

end LocalLaw.«山东省».«烟台市».«烟台市海上交通安全条例»

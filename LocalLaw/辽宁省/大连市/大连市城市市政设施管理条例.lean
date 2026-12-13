import Std

/- 《大连市城市市政设施管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-04-08
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市城市市政设施管理条例»

/- 原文
第十六条　因意外事故损坏城市市政设施的，责任单位或者个人在采取应急保护措施的同时，应当向城市市政设施管理机构报告。
-/

/- 意外损坏市政设施时的即时义务。意外事故造成设施损坏时，应采取应急保护措施并同时向管理机构报告 -/
def accidentalDamageResponse (accidentalDamage emergencyProtection concurrentReport : Bool) : Bool :=
  !accidentalDamage || (emergencyProtection && concurrentReport)

theorem accidentalDamageRequiresConcurrentReport (protection report : Bool) :
    accidentalDamageResponse true protection report = true ↔
      protection = true ∧ report = true := by
  simp [accidentalDamageResponse, Bool.and_eq_true]

example : accidentalDamageResponse true true true = true := by decide
example : accidentalDamageResponse true true false = false := by decide

/- 原文
第三十一条　履带车和特殊超限运输车辆需要在城市道路行驶时，应当经城市市政设施行政主管部门和公安交通管理部门批准，悬挂警示标志并采取必要的保护措施，按指定的时间、路线行驶、停车。
-/

/- 特定车辆在城市道路上行驶的审批条件。履带车和特殊超限运输车辆进入条文规定的城市道路行驶情形时，须双部门批准并落实警示、防护以及指定时间、路线、停车要求 -/
def specialRoadTravelConforms (municipalApproval trafficApproval warning protection
    designatedTime designatedRoute designatedParking : Bool) : Bool :=
  (municipalApproval && trafficApproval) && (warning && protection &&
    designatedTime && designatedRoute && designatedParking)

theorem specialRoadTravelRequiresBothApprovals
    (municipal traffic warning protection time route parking : Bool)
    (conforms : specialRoadTravelConforms municipal traffic warning protection time route parking = true) :
    municipal = true ∧ traffic = true := by
  simp only [specialRoadTravelConforms, Bool.and_eq_true] at conforms
  exact conforms.1

example : specialRoadTravelConforms true true true true true true true = true := by decide
example : specialRoadTravelConforms true false true true true true true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市城市市政设施管理条例»


/- 《大连市城市市政设施管理条例》
大连市人民代表大会常务委员会 · 索引公布日 2020-04-08，施行日 2020-04-08
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市城市市政设施管理条例».Extra34

/- 原文
第三十四条　排水设施，是指接纳、输送城市污水和雨（雪）水的管网、沟（河）渠、出水口、下水检查井、雨水井、防护堤、泵站、有调蓄功能的湖（池）及污水处理厂、污水、污泥最终处置站等及其附属设备和维护用地。
排水设施的沟（河）渠岸墙、堤脚外五米内，检查井、雨水井外沿三米内，为排水设施保护区。
-/

/- 排水设施术语与保护区边界。接纳输送城市污水雨雪水的列明设施及附属用地属排水设施；沟渠岸墙堤脚外五米内及井沿三米内属保护区 -/
def municipalDrainageFacility (listedInstallation acceptsOrConveysWasteOrRainWater : Bool) : Bool :=
  listedInstallation && acceptsOrConveysWasteOrRainWater

def drainageProtectionBoundary (riverWallOrDike : Bool) (meters : Nat) : Bool :=
  decide (meters ≤ if riverWallOrDike then 5 else 3)

theorem dalianDrainageZoneBoundaries :
    drainageProtectionBoundary true 5 = true ∧ drainageProtectionBoundary true 6 = false ∧
    drainageProtectionBoundary false 3 = true ∧ drainageProtectionBoundary false 4 = false := by decide

example : municipalDrainageFacility true true = true := by decide
example : municipalDrainageFacility true false = false := by decide

/- 原文
第四十五条　涉及防洪的排水设施管理，按《中华人民共和国防洪法》的规定执行。
-/

/- 涉及防洪的排水设施准据。涉及防洪的排水设施管理依据国家防洪法 -/
def drainageFloodLawApplies (drainageFacility floodControlRelated : Bool) : Bool :=
  drainageFacility && floodControlRelated

theorem drainageFloodLawApplicability :
    drainageFloodLawApplies true true = true ∧ drainageFloodLawApplies true false = false := by decide

example : drainageFloodLawApplies true true = true := by decide
example : drainageFloodLawApplies false true = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市城市市政设施管理条例».Extra34

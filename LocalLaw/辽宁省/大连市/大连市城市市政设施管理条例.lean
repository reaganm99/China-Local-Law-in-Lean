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

import Std

/- 《白城市农村道路交通安全管理条例》
白城市人民代表大会常务委员会 · 索引公布日 2026-03-31，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
-/

namespace LocalLaw.«吉林省».«白城市».«白城市农村道路交通安全管理条例»

/- 原文
第十二条　市、县（市、区）人民政府农业农村部门应当加强与公安机关交通管理部门联合执法力度，在日常监管、年度检验中核查拖拉机运输机组的反光标识设置情况。未粘贴反光标识的不予注册登记，不予通过检验。
-/

/- 拖拉机运输机组的注册登记和检验。未粘贴反光标识的，办理注册登记或检验均应不予通过。 -/
def refuseUnmarkedTractor (registration inspection marked : Bool) : Bool :=
  (registration || inspection) && !marked

theorem unmarked_tractor_registration_or_inspection (registration inspection : Bool) :
    refuseUnmarkedTractor registration inspection false = true ↔
      registration = true ∨ inspection = true := by
  cases registration <;> cases inspection <;> decide

example : refuseUnmarkedTractor false true false = true := by decide
example : refuseUnmarkedTractor true false true = false := by decide

/- 原文
第十四条　县（市、区）人民政府交通运输部门应当会同公安机关交通管理部门完善农村公路交通安全设施，以农村公路急弯陡坡、临水、平交路口、桥梁隧道、穿村过镇等路段为重点，开展安全隐患排查和治理。交通事故易发的农村公路平交路口、穿村过镇路段等地点应当设置醒目的安全警示标志，必要时设置车辆减速装置等设施。
-/

/- 事故易发的农村公路有关地点。事故易发地点应设置醒目警示标志，必要时再设置车辆减速装置等设施。 -/
def roadSiteDuties (accidentProne speedControlNecessary : Bool) : Bool × Bool :=
  (accidentProne, accidentProne && speedControlNecessary)

theorem rural_road_warning_and_speed_control (speedControlNecessary : Bool) :
    roadSiteDuties true speedControlNecessary = (true, speedControlNecessary) := by
  cases speedControlNecessary <;> rfl

example : roadSiteDuties true true = (true, true) := by decide
example : roadSiteDuties true false = (true, false) := by decide

end LocalLaw.«吉林省».«白城市».«白城市农村道路交通安全管理条例»

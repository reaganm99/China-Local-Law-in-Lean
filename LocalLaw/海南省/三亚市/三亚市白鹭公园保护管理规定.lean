import Std

/- 《三亚市白鹭公园保护管理规定》
三亚市人民代表大会常务委员会 · 索引公布日 2015-09-28
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市白鹭公园保护管理规定»

/- 原文
第三条　白鹭公园是公益性的城市基础设施，是改善区域性生态环境的公共绿地，是供公众游览、休憩、观赏的场所。
白鹭公园的保护管理区域为：东至凤凰路，西至临春河岸，南至椰景蓝岸小区，北至新风路、图书馆，占地面积26.7公顷。
-/

/- 公园保护管理区域的四至。东至凤凰路，西至临春河岸，南至椰景蓝岸小区，北至新风路、图书馆 -/
def parkBoundaryMatches (eastPhoenixRoad westLinchunRiver southYejingLanan northXinfengAndLibrary : Bool) : Bool :=
  eastPhoenixRoad && westLinchunRiver && southYejingLanan && northXinfengAndLibrary

theorem parkBoundaryMatches_of_conditions (e w s n : Bool) (he : e = true) (hw : w = true) (hs : s = true) (hn : n = true) :
    parkBoundaryMatches e w s n = true := by
  simp [parkBoundaryMatches, he, hw, hs, hn]

example : parkBoundaryMatches true true true true = true := by decide
example : parkBoundaryMatches true false true true = false := by decide

/- 原文
第十二条　根据《声环境质量标准》（GB3096-2008）1类标准，在白鹭公园内，6：00-22：00时段，噪声控制在55分贝以下；22:00至次日6：00时段，噪声控制在45分贝以下。
-/

/- 时段限值。按午夜起算的分钟数，用六时及二十二时切换昼夜限值 -/
def parkNoiseLimit (minuteOfDay : Fin 1440) : Nat :=
  if 360 ≤ minuteOfDay.val ∧ minuteOfDay.val < 1320 then 55 else 45

theorem park_noise_limit_at_night_start : parkNoiseLimit 1320 = 45 := by decide
example : parkNoiseLimit 1319 = 55 := by decide
example : parkNoiseLimit 1320 ≠ 55 := by decide
example : parkNoiseLimit 359 = 45 ∧ parkNoiseLimit 360 = 55 := by decide

/- 原文
第十七条　除下列车辆外，其他机动车辆和电动自行车不得进入公园：
（一）老、幼、病、残者专用的非机动车辆；
（二）正在执行公务的消防、救护、工程抢险等车辆；
（三）其他经白鹭公园管理机构批准进入的工作用车。
前款规定的车辆应当按照公园管理机构的要求行驶和停放，并注意安全。
-/

/- 通行例外。例外包括老幼病残者专用非机动车、正在执行公务的列举车辆和经批准进入的其他工作用车 -/
def parkVehicleEntryException (specialNonmotorVehicle onOfficialDuty approvedOtherWorkVehicle : Bool) : Bool :=
  specialNonmotorVehicle || onOfficialDuty || approvedOtherWorkVehicle

theorem parkVehicleEntryException_of_conditions (a : Bool) (ha : a = true) :
    parkVehicleEntryException false false a = true := by
  simp [parkVehicleEntryException, ha]

example : parkVehicleEntryException false false true = true := by decide
example : parkVehicleEntryException false false false = false := by decide

end LocalLaw.«海南省».«三亚市».«三亚市白鹭公园保护管理规定»

import Std

/- 《宿迁市农贸市场管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市农贸市场管理条例»

/- 原文
第二十五条　场内经营者、消费者进入农贸市场，应当遵守农贸市场管理规定，服从管理，在指定的区域内停放车辆。
进入农贸市场装卸货物的车辆，应当按照农贸市场有关规定在指定的时间和区域进行装卸。除装卸货物外的其他车辆不得驶入农贸市场经营区域。
-/

/- 机动车驶入经营区域和装卸。区分装卸车辆与其他车辆，装卸还须符合指定时间和区域 -/
def marketVehicleComplies (entersBusinessArea handlesCargo atSpecifiedTime inSpecifiedZone : Bool) : Bool :=
  (!entersBusinessArea || handlesCargo) &&
    (!handlesCargo || (atSpecifiedTime && inSpecifiedZone))

theorem marketLoadingConditions :
    marketVehicleComplies true true true true = true ∧
    (∀ time zone, marketVehicleComplies true false time zone = false) := by
  constructor
  · rfl
  · intro time zone
    rfl

example : marketVehicleComplies false true true true = true := rfl
example : marketVehicleComplies true true false true = false := rfl
example : marketVehicleComplies true true true false = false := rfl

/- 原文
第二十六条　农贸市场应当设置适当区域，用于农民销售自产食用农产品。以零售为主的农贸市场设置的专用区域不少于总营业面积的百分之六，并为农民经营提供便利条件和服务。
入场销售的农民可以凭居民身份证或者其他有效证件直接入场经营，并服从农贸市场管理，遵守市场经营秩序，保证销售产品的质量安全。
-/

/- 自产食用农产品销售区域。农贸市场设置适当区域，以零售为主的市场另须达到总营业面积的百分之六并提供便利条件和服务 -/
def farmerSalesAreaComplies (primarilyRetail suitableArea providesSupport : Bool)
    (dedicatedArea totalBusinessArea : Nat) : Bool :=
  suitableArea &&
    (!primarilyRetail || (decide (6 * totalBusinessArea ≤ 100 * dedicatedArea) && providesSupport))

theorem retailMarketAreaThreshold :
    farmerSalesAreaComplies true true true 13 230 = false ∧
    farmerSalesAreaComplies true true true 14 230 = true := by decide

example : farmerSalesAreaComplies true true true 6 100 = true := rfl
example : farmerSalesAreaComplies true true false 6 100 = false := rfl
example : farmerSalesAreaComplies false false true 6 100 = false := rfl

end LocalLaw.«江苏省».«宿迁市».«宿迁市农贸市场管理条例»

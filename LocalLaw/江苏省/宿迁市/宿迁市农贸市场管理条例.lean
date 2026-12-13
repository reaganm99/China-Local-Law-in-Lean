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


/- 《宿迁市农贸市场管理条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2024-12-10，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bab2a8e7cdc
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市农贸市场管理条例».Extra18

/- 原文
第十八条　农贸市场开办者应当履行下列安全生产责任：
（一）配置符合标准的消防设施、视频安防监控设备和防冲撞装置，并定期组织检验、维修，保持设施、设备正常运行；
（二）制定并落实农贸市场建（构）筑物，客货梯、燃气管道等特种设备的安全管理制度；
（三）定期对生产安全事故隐患进行排查治理，如实记录事故隐患排查治理情况，向从业人员通报并在农贸市场内公布；
（四）制定生产安全事故应急救援预案，定期组织开展应急培训和应急演练，保持消防通道畅通；
（五）法律、法规规定的其他安全生产责任。
-/

/- 开办者的排查记录及公示义务。农贸市场开办者定期排查治理隐患、如实记录并向从业人员通报及在市场内公布 -/
def marketHazardDisclosure (marketOperator regularHazardReviews accurateRecords workersNotified marketDisclosure : Bool) : Bool :=
  marketOperator && regularHazardReviews && accurateRecords && workersNotified && marketDisclosure

theorem marketHazardDisclosureBoundary :
    marketHazardDisclosure true true true true true = true ∧ marketHazardDisclosure true true true true false = false := by decide

example : marketHazardDisclosure true true true true true = true := by decide
example : marketHazardDisclosure true true true true false = false := by decide

/- 原文
第二十四条　农贸市场内不得销售、贮存、屠宰国家和省规定禁止交易的野生动物。
-/

/- 农贸市场野生动物禁售禁储禁宰。农贸市场内不得销售贮存屠宰国家和省规定禁止交易的野生动物 -/
def wildlifeTradeProhibition (inMarket nationallyOrProvinciallyBanned sale storage slaughter : Bool) : Bool :=
  inMarket && nationallyOrProvinciallyBanned && (sale || storage || slaughter)

theorem wildlifeTradeProhibitionBoundary :
    wildlifeTradeProhibition true true true true true = true ∧ wildlifeTradeProhibition true false true true true = false := by decide

example : wildlifeTradeProhibition true true true true true = true := by decide
example : wildlifeTradeProhibition true false true true true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市农贸市场管理条例».Extra18

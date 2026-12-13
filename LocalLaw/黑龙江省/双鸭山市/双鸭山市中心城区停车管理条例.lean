import Std

/- 《双鸭山市中心城区停车管理条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2022-05-16，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市中心城区停车管理条例»

/- 原文
第二十三条　接送学生高峰时段，公安机关交通管理部门应当在校园门口及周边道路合理设置临时停靠通道、临时停车泊位、即停即走泊位。
-/

/- 接送学生高峰停车安排。校园门口及周边道路的高峰安排应同时具备三类设施 -/
def schoolParkingComplies (stoppingLane temporaryBay dropOffBay : Bool) : Prop :=
  stoppingLane = true ∧ temporaryBay = true ∧ dropOffBay = true

theorem schoolParkingHasThreeFacilities (stoppingLane temporaryBay dropOffBay : Bool)
    (h : schoolParkingComplies stoppingLane temporaryBay dropOffBay) :
    dropOffBay = true := h.2.2

example : schoolParkingComplies true true true := ⟨rfl, rfl, rfl⟩
example : ¬ schoolParkingComplies true true false := by
  intro h
  cases h.2.2

/- 原文
第二十六条　公安机关交通管理部门拖移违法车辆，应当在拖离地点将车辆存放地点和接受处理通知，采取有效方式通知车辆所有人或驾驶人，同时报“110”指挥中心备案供当事人电话查询。
-/

/- 违法车辆拖移后的程序。有效通知应涵盖存放地点和接受处理通知，并完成备案 -/
def towingProcedure (location processing owner driver filed : Bool) : Prop :=
  location = true ∧ processing = true ∧ (owner = true ∨ driver = true) ∧ filed = true

theorem ownerNoticeSufficesWithFiling (driver : Bool) :
    towingProcedure true true true driver true :=
  ⟨rfl, rfl, Or.inl rfl, rfl⟩

example : towingProcedure true true false true true := ⟨rfl, rfl, Or.inr rfl, rfl⟩
example : ¬ towingProcedure true true true false false := by
  intro h
  cases h.2.2.2

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市中心城区停车管理条例»


/- 《双鸭山市中心城区停车管理条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2022-05-16，施行日 2022-07-01
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市中心城区停车管理条例».Extra4

/- 原文
第四条　机动车停车设施、停车泊位设置以建筑配建为主，路外停车为辅，道路路内停车为补充的原则。
-/

/- 设置原则。建筑配建为主，路外停车为辅，道路路内停车为补充。 -/
inductive ParkingProvision where
  | buildingAssociated
  | offStreet
  | onStreet

def provisionRank : ParkingProvision → Nat
  | .buildingAssociated => 0
  | .offStreet => 1
  | .onStreet => 2

def hasPriority (first second : ParkingProvision) : Bool :=
  provisionRank first < provisionRank second

theorem parking_setting_priority :
    hasPriority .buildingAssociated .offStreet = true ∧
    hasPriority .offStreet .onStreet = true := by decide

example : hasPriority .buildingAssociated .onStreet = true := by decide
example : hasPriority .onStreet .offStreet = false := by decide

/- 原文
第二十条　大型商场、购物中心、商品批发市场等商业区和大型医疗机构、旅游景区、客流物流集散地等周边主要路段设置的收费停车泊位，适用机动车停放服务收费管理有关规定。
-/

/- 收费停车泊位的适用规则。在条文所指地点周边的主要路段设置的收费停车泊位，适用机动车停放服务收费管理有关规定。周边地点是否落入列举及其同类范围由事实输入。 -/
def parkingFeeRulesApply (paid onMainRoad nearCoveredSite : Bool) : Bool :=
  paid && onMainRoad && nearCoveredSite

theorem paid_spaces_on_covered_main_roads (onMainRoad nearCoveredSite : Bool) :
    parkingFeeRulesApply true onMainRoad nearCoveredSite =
      (onMainRoad && nearCoveredSite) := rfl

example : parkingFeeRulesApply true true true = true := by decide
example : parkingFeeRulesApply true false true = false := by decide
example : parkingFeeRulesApply false true true = false := by decide
example : parkingFeeRulesApply true true false = false := by decide

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市中心城区停车管理条例».Extra4

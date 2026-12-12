import Std

/- 《杭州市公园管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2014-12-31
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市公园管理条例»

/- 原文
第八条　公园控制性详细规划确定的公园用地，任何单位和个人不得侵占或擅自改变其使用性质。
因特殊情况确需调整公园用地的，应报市人民政府批准，并就近补偿相应的公园用地。市人民政府批准的公园用地调整方案，应报市人大常委会备案。
-/

/- 特殊情况确需调整规划公园用地。市政府批准，就近补偿相应用地，批准后向市人大常委会备案。 -/
def AdjustmentSteps (approved nearbyCompensation filed : Bool) : Prop :=
  approved = true ∧ nearbyCompensation = true ∧ filed = true

theorem adjustment_requires_all_steps {approved compensated filed : Bool}
    (h : AdjustmentSteps approved compensated filed) :
    approved = true ∧ compensated = true ∧ filed = true :=
  h

example : AdjustmentSteps true true true := by unfold AdjustmentSteps; decide
example : ¬ AdjustmentSteps true true false := by unfold AdjustmentSteps; decide

/- 原文
第二十条　公园业主单位应加强车辆管理。除老、幼、病、残者使用其专用车辆外，其他车辆未经允许不得进入公园。经允许进入的车辆，应使其行驶和停放不影响游览和安全。
-/

/- 进入公园的车辆。老、幼、病、残者使用的专用车辆适用许可例外，经允许进入的车辆应确保行驶和停放均不影响游览及安全。 -/
def VehicleRule (specialUse permitted safeDriving safeParking : Bool) : Prop :=
  (specialUse = true ∨ permitted = true) ∧
    (permitted = true → safeDriving = true ∧ safeParking = true)

theorem ordinary_vehicle_requires_permission {permitted safeDriving safeParking : Bool}
    (h : VehicleRule false permitted safeDriving safeParking) : permitted = true := by
  rcases h.1 with special | permission
  · cases special
  · exact permission

example : VehicleRule true false true true := by unfold VehicleRule; decide
example : ¬ VehicleRule false true true false := by unfold VehicleRule; decide
example : ¬ VehicleRule false false true true := by unfold VehicleRule; decide

end LocalLaw.«浙江省».«杭州市».«杭州市公园管理条例»

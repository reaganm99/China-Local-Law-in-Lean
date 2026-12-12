import Std

/- 《浙江省渔业管理条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
-/

namespace LocalLaw.«浙江省».«本级».«浙江省渔业管理条例»

/- 原文
第十七条　海洋捕捞渔船实行船网工具指标控制。制造、更新改造、购置、进口捕捞渔船的数量、功率不得超过捕捞船网工具控制指标。捕捞渔船船网工具控制指标的分配办法按照国家规定执行。
-/

/- 海洋捕捞渔船船网工具控制指标。制造、更新改造、购置、进口的捕捞渔船数量和功率分别不得超过控制指标。 -/
def withinFleetLimits (vessels power vesselLimit powerLimit : Nat) : Prop :=
  vessels ≤ vesselLimit ∧ power ≤ powerLimit

theorem fleetLimitsMonotone {vessels power vesselLimit powerLimit newVesselLimit newPowerLimit : Nat}
    (compliant : withinFleetLimits vessels power vesselLimit powerLimit)
    (vesselIncrease : vesselLimit ≤ newVesselLimit)
    (powerIncrease : powerLimit ≤ newPowerLimit) :
    withinFleetLimits vessels power newVesselLimit newPowerLimit :=
  ⟨Nat.le_trans compliant.1 vesselIncrease, Nat.le_trans compliant.2 powerIncrease⟩

example : withinFleetLimits 3 120 3 120 := by unfold withinFleetLimits; decide
example : ¬ withinFleetLimits 3 121 3 120 := by unfold withinFleetLimits; decide
example : ¬ withinFleetLimits 4 100 3 120 := by unfold withinFleetLimits; decide

/- 原文
第四十六条　禁止在禁渔区、禁渔期进行捕捞。
除国家有关禁渔区、禁渔期规定外，县级以上人民政府可以根据本地区渔业资源和渔业生产的实际情况设立禁渔区、禁渔期。县级以上人民政府设立的禁渔区、禁渔期应当报省渔业行政主管部门批准。
-/

/- 禁渔区和禁渔期的捕捞限制。在禁渔区或禁渔期进行捕捞均属禁止。 -/
def closureBarsFishing (inClosedArea duringClosedPeriod : Bool) : Bool :=
  inClosedArea || duringClosedPeriod

theorem eitherClosureBarsFishing (inClosedArea duringClosedPeriod : Bool) :
    closureBarsFishing inClosedArea duringClosedPeriod = true ↔
      inClosedArea = true ∨ duringClosedPeriod = true := by
  simp [closureBarsFishing, Bool.or_eq_true]

example : closureBarsFishing true false = true := by decide
example : closureBarsFishing false true = true := by decide
example : closureBarsFishing false false = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省渔业管理条例»

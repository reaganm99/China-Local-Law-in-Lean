import Std

/- 《南京市道路交通安全条例》
南京市人民代表大会常务委员会 · 索引公布日 2019-01-22，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
-/

namespace LocalLaw.«江苏省».«南京市».«南京市道路交通安全条例»

/- 原文
第三十三条　设置横跨城市道路的物体，下沿距地面不得小于六米；在沿街建筑物上向人行道延伸的物体，下沿距地面不得小于二点五米，外侧边缘距车行道不得小于零点五米。
-/

/- 跨路和向人行道延伸物体的空间净距。横跨城市道路的物体至少有六米下沿净高。沿街建筑物上向人行道延伸的物体至少有二点五米下沿净高，且外侧边缘与车行道至少相距零点五米。模型以厘米为单位。 -/
inductive ClearanceCase where
  | acrossCityRoad
  | fromBuildingOverSidewalk

def meetsClearance (kind : ClearanceCase) (height setback : Nat) : Prop :=
  match kind with
  | .acrossCityRoad => 600 ≤ height
  | .fromBuildingOverSidewalk => 250 ≤ height ∧ 50 ≤ setback

theorem sidewalkProjectionFailsWithShortSetback (height setback : Nat)
    (shortSetback : setback < 50) :
    ¬ meetsClearance .fromBuildingOverSidewalk height setback := by
  intro complies
  exact Nat.not_le_of_gt shortSetback complies.2

example : meetsClearance .acrossCityRoad 600 0 := by unfold meetsClearance; decide
example : meetsClearance .fromBuildingOverSidewalk 250 50 := by unfold meetsClearance; decide
example : ¬ meetsClearance .fromBuildingOverSidewalk 250 49 := by unfold meetsClearance; decide

/- 原文
第四十二条　设有公交专用车道的，公共汽车应当在公交专用车道内行驶。转弯或者遇到障碍的，可以临时借用其他车道行驶，但转弯或者超越障碍后应当及时驶回公交专用车道。
在公交专用时段内，禁止公共汽车、校车以外的其他车辆进入公交专用车道行驶，但下列情形除外：
（一）警车、消防车、救护车、工程救险车因执行紧急任务的；
（二）未设置单独右转弯车道，机动车借用公交专用车道右转弯的；
（三）交通警察现场指挥其他车辆借用公交专用车道的。
-/

/- 第42条第二款的公交专用时段车道禁入规则。专用时段，公交车和校车以外的车辆禁入。例外为适格车辆执行紧急任务、无单独右转车道时机动车借道右转，以及交警现场指挥借道。 -/
def prohibitedBusLaneEntry (reservedTime busOrSchoolBus eligibleEmergencyVehicle
    onEmergencyDuty motorVehicle turningRight separateRightTurnLane policeOnSiteDirection : Bool) : Bool :=
  reservedTime && !busOrSchoolBus &&
    !(eligibleEmergencyVehicle && onEmergencyDuty) &&
    !(motorVehicle && turningRight && !separateRightTurnLane) && !policeOnSiteDirection

theorem separateTurnLanePrecludesTurnException (eligibleEmergencyVehicle onEmergencyDuty : Bool)
    (noEmergencyException : (eligibleEmergencyVehicle && onEmergencyDuty) = false) :
    prohibitedBusLaneEntry true false eligibleEmergencyVehicle onEmergencyDuty true true true false = true := by
  simp [prohibitedBusLaneEntry, noEmergencyException]

example : prohibitedBusLaneEntry true false false false true true true false = true := by decide
example : prohibitedBusLaneEntry true false false false true true false false = false := by decide
example : prohibitedBusLaneEntry true false true true true false true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市道路交通安全条例»

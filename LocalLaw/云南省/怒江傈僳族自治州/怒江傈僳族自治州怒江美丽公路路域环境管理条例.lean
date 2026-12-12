import Std

/- 《怒江傈僳族自治州怒江美丽公路路域环境管理条例》
怒江傈僳族自治州人民代表大会常务委员会 · 索引公布日 2021-10-30，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc147e6b565e7
-/

namespace LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州怒江美丽公路路域环境管理条例»

/- 原文
第十三条　绿道内禁止下列行为：
（一）摆摊设点、堆放物品；
（二）放养牲畜；
（三）未经批准行驶机动车；
（四）破坏、污染绿道。
-/

/- 第三项机动车通行。绿道内不得未经批准行驶机动车。 -/
def violatesGreenwayVehicleRule (onGreenway drivingMotorVehicle approved : Bool) : Prop :=
  onGreenway = true ∧ drivingMotorVehicle = true ∧ approved = false

theorem approved_vehicle_exempt (onGreenway drivingMotorVehicle : Bool) :
    ¬ violatesGreenwayVehicleRule onGreenway drivingMotorVehicle true := by
  intro violation
  exact (by decide : ¬ true = false) violation.2.2

example : violatesGreenwayVehicleRule true true false := by
  unfold violatesGreenwayVehicleRule
  decide

example : ¬ violatesGreenwayVehicleRule false true false := by
  unfold violatesGreenwayVehicleRule
  decide

/- 原文
第十六条　违反本条例第十三条规定的，由公路管理机构责令改正，并按照下列规定进行处罚：
（一）违反第一项、第二项规定的，予以警告，可以处50元以上200元以下罚款；
（二）违反第三项规定的，处200元以上1000元以下罚款；
（三）违反第四项规定情节较轻的，予以警告；情节较重的，处100元以上500元以下罚款；造成绿道损坏、污染或者影响绿道畅通的，处500元以上2000元以下罚款。
-/

/- 第二项机动车违法罚款。因未经批准在绿道内行驶机动车，处二百元以上一千元以下罚款。 -/
def isVehicleFineInRange (yuan : Nat) : Prop := 200 ≤ yuan ∧ yuan ≤ 1000

theorem vehicle_fine_above_999 (yuan : Nat) (inRange : isVehicleFineInRange yuan)
    (above : 999 < yuan) : yuan = 1000 := by
  exact Nat.le_antisymm inRange.2 above

example : isVehicleFineInRange 200 := by unfold isVehicleFineInRange; decide
example : ¬ isVehicleFineInRange 1001 := by unfold isVehicleFineInRange; decide

end LocalLaw.«云南省».«怒江傈僳族自治州».«怒江傈僳族自治州怒江美丽公路路域环境管理条例»

import Std

/- 《滨州市城区道路管理条例》
滨州市人民代表大会常务委员会 · 索引公布日 2016-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cff2d20fc0
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市城区道路管理条例»

/- 原文
第二十四条　在非机动车道、人行道及各类公共场所，应当在不影响正常交通秩序的前提下按照相关规定施划停车泊位、设置非机动车停放点。
未施划停车泊位的非机动车道和人行道禁止停放机动车。
-/

/- 道路停车。非机动车道或人行道未施划停车泊位时，禁止停放机动车。 -/
def motorParkingProhibited (nonMotorLane sidewalk markedSpace : Bool) : Bool :=
  (nonMotorLane || sidewalk) && !markedSpace

theorem unmarkedSidewalkProhibitsMotorParking (nonMotorLane : Bool) :
    motorParkingProhibited nonMotorLane true false = true := by
  cases nonMotorLane <;> rfl

example : motorParkingProhibited true false false = true := by decide
example : motorParkingProhibited false true true = false := by decide

/- 原文
第二十五条　驾驶人在道路停车泊位停放车辆,应当遵守下列规定:
（一）按照规定的时间停放;
（二）按照道路顺行方向停放;
（三）服从道路停车管理人员的指挥;
（四）因交通管制、现场管制、突发事件处置、应急抢险等特殊情况需要即时驶离车辆的,应当立即驶离。
-/

/- 道路停车。在道路泊位停放须满足规定时间、顺行和服从指挥；需要即时驶离时还须立即驶离。 -/
def parkingCompliant (timely withTraffic followsDirections mustLeave leftImmediately : Bool) : Bool :=
  timely && withTraffic && followsDirections && (!mustLeave || leftImmediately)

theorem compliantParkingLeavesWhenRequired (timely withTraffic followsDirections leftImmediately : Bool)
    (h : parkingCompliant timely withTraffic followsDirections true leftImmediately = true) :
    leftImmediately = true := by
  simpa [parkingCompliant] using (Bool.and_eq_true_iff.mp h).2

example : parkingCompliant true true true true true = true := by decide
example : parkingCompliant true true true true false = false := by decide

/- 原文
第四十条　违反本条例第二十六条，擅自设置、撤除、占用机动车道、非机动车道内的停车泊位的，由公安机关交通管理部门责令改正，逾期不改正的，可以处五百元罚款。
-/

/- 法律责任。擅自设置、撤除或占用相关车道的停车泊位的，责令改正；逾期不改正的，可以罚款五百元。 -/
def parkingSpaceFineOption (coveredLane unauthorizedChange missedCorrectionDeadline : Bool) :
    Option Nat :=
  if coveredLane && unauthorizedChange && missedCorrectionDeadline then some 500 else none

theorem noFineBeforeCorrectionDefault (coveredLane unauthorizedChange : Bool) :
    parkingSpaceFineOption coveredLane unauthorizedChange false = none := by
  simp [parkingSpaceFineOption]

example : parkingSpaceFineOption true true true = some 500 := by decide
example : parkingSpaceFineOption true false true = none := by decide

end LocalLaw.«山东省».«滨州市».«滨州市城区道路管理条例»

import Std

/- 《淮安市停车场管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市停车场管理条例»

/- 原文
第二十六条　道路停车泊位分为免费道路停车泊位和收费道路停车泊位。
道路停车泊位免费和收费的路段、时段，由公安机关交通管理部门根据停车需求和交通状况确定，并向社会公布。
在停车供需矛盾突出的区域，公安机关交通管理部门对具备夜间停车条件的道路，应当设置机动车免费临时停车路段。
收费道路停车泊位，执行政府定价或者政府指导价。
-/

/- 夜间免费临时停车路段的设置职责。停车供需矛盾突出且道路具备夜间停车条件的，由公安机关交通管理部门设置机动车免费临时停车路段 -/
def nightParkingDesignationRequired (acuteParkingShortage nightParkingSuitable : Bool) :
    Bool :=
  acuteParkingShortage && nightParkingSuitable

theorem nightParkingDutyRequiresBothConditions (shortage suitable : Bool) :
    nightParkingDesignationRequired shortage suitable = true ↔
      shortage = true ∧ suitable = true := by
  simp [nightParkingDesignationRequired]

example : nightParkingDesignationRequired true true = true := by decide
example : nightParkingDesignationRequired true false = false := by decide
example : nightParkingDesignationRequired false true = false := by decide

/- 原文
第二十八条　公安机关交通管理部门对道路停车泊位的使用情况每年至少评估一次，有下列情形之一的，应当调整或者撤除：
（一）道路交通状况发生变化，影响车辆、行人正常通行；
（二）道路周边的公共停车场能够满足停车需要；
（三）道路改造、维修、挖掘期间；
（四）因城市基础设施建设或者其他公共设施建设需要；
（五）其他需要调整或者撤除的情形。
道路停车泊位调整或者撤除后，公安机关交通管理部门应当及时恢复道路设施原状。
-/

/- 道路停车泊位评估与调整职责。公安机关交通管理部门每年至少评估一次，任一列举或兜底情形成立时应调整或撤除，实施后应及时恢复道路设施原状 -/
def parkingAdjustmentRequired
    (normalPassageAffected nearbyParkingSufficient roadWorks publicWorks otherNeed : Bool) :
    Bool :=
  normalPassageAffected || nearbyParkingSufficient || roadWorks || publicWorks || otherNeed

def parkingAuthorityComplies (annualReviews : Nat)
    (adjustmentRequired adjustedOrRemoved promptlyRestored : Bool) : Prop :=
  1 ≤ annualReviews ∧
    (adjustmentRequired = true → adjustedOrRemoved = true) ∧
    (adjustedOrRemoved = true → promptlyRestored = true)

theorem annualReviewDoesNotDischargeAdjustmentDuty (reviews : Nat)
    (normalPassageAffected nearbyParkingSufficient roadWorks publicWorks otherNeed : Bool)
    (complies : parkingAuthorityComplies reviews
      (parkingAdjustmentRequired normalPassageAffected nearbyParkingSufficient
        roadWorks publicWorks otherNeed) false false) :
    parkingAdjustmentRequired normalPassageAffected nearbyParkingSufficient
      roadWorks publicWorks otherNeed = false := by
  cases required : parkingAdjustmentRequired normalPassageAffected nearbyParkingSufficient
      roadWorks publicWorks otherNeed with
  | false => rfl
  | true => exact (complies.2.1 required).symm

example : parkingAuthorityComplies 1
    (parkingAdjustmentRequired false false true false false) true true := by
  unfold parkingAuthorityComplies parkingAdjustmentRequired
  decide

example : ¬ parkingAuthorityComplies 1
    (parkingAdjustmentRequired false false false true false) false false := by
  unfold parkingAuthorityComplies parkingAdjustmentRequired
  decide

example : ¬ parkingAuthorityComplies 1 false true false := by
  unfold parkingAuthorityComplies
  decide

end LocalLaw.«江苏省».«淮安市».«淮安市停车场管理条例»


/- 《淮安市停车场管理条例》
淮安市人民代表大会常务委员会 · 索引公布日 2021-10-08，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc62322173fa4
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市停车场管理条例».Extra31

/- 原文
第三十一条　在公共停车场、道路停车泊位，禁止下列行为：
擅自设置、拆除、损坏停车泊位和停车标志标线等停车设施与设备；
擅自在停车泊位内设置地桩、地锁、锥桶等障碍物；
不按停车泊位标示的方向停放，跨越或者超出停车泊位停放；
在免费道路停车泊位内持续停放机动车超过四十八小时。
-/

/- 免费道路停车泊位的持续停车上限。机动车在免费道路停车泊位连续停放超过四十八小时即属禁止行为 -/
def freeRoadOverstay (freeRoadSpace motorVehicle : Bool) (continuousHours : Nat) : Bool :=
  freeRoadSpace && motorVehicle && decide (48 < continuousHours)

theorem freeRoadParkingAtLimit :
    freeRoadOverstay true true 48 = false ∧ freeRoadOverstay true true 49 = true := by decide

example : freeRoadOverstay true true 50 = true := by decide
example : freeRoadOverstay false true 50 = false := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市停车场管理条例».Extra31

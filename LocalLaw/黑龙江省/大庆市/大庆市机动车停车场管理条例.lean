import Std

/- 《大庆市机动车停车场管理条例》
大庆市人民代表大会常务委员会 · 索引公布日 2020-12-28，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff8080817703add2017705119d8b05be
-/

namespace LocalLaw.«黑龙江省».«大庆市».«大庆市机动车停车场管理条例»

/- 原文
第十九条　住宅小区配建的停车场不能满足业主停车需求的，在不影响消防安全、行人和车辆通行等情况下，经业主依法共同决定，可以统筹利用业主共有场地，增设停车泊位。
住宅小区增设停车泊位的，城市管理、自然资源、住房和城乡建设、公安机关交通管理、消防救援等部门应当给予指导。
-/

/- 住宅小区利用业主共有场地增设泊位。配建停车场不足且不影响消防安全、行人和车辆通行等，并经业主依法共同决定时可以增设 -/
def mayAddSharedSpaces (existingInsufficient noAdverseImpact lawfulJointDecision : Bool) : Bool :=
  existingInsufficient && noAdverseImpact && lawfulJointDecision

theorem additionalSpacesRequireJointDecision (insufficient safe : Bool) :
    mayAddSharedSpaces insufficient safe false = false := by
  cases insufficient <;> cases safe <;> decide

example : mayAddSharedSpaces true true true = true := by decide
example : mayAddSharedSpaces true false true = false := by decide

/- 原文
第二十一条　举行大型活动或者遇有突发公共事件，公共停车场不能满足公众停车需求的，公安机关交通管理部门会同城市管理部门可以设置用于临时停车的区域。
-/

/- 大型活动和突发公共事件的临时停车区域。举行大型活动或遇突发公共事件，且公共停车场不能满足公众停车需求时，公安交管部门会同城管部门可以设置临时停车区域 -/
def maySetTemporaryArea (majorEvent publicEmergency publicParkingInsufficient : Bool) : Bool :=
  (majorEvent || publicEmergency) && publicParkingInsufficient

theorem temporaryAreaRequiresShortfall (majorEvent emergency : Bool) :
    maySetTemporaryArea majorEvent emergency false = false := by
  cases majorEvent <;> cases emergency <;> decide

example : maySetTemporaryArea true false true = true := by decide
example : maySetTemporaryArea false true true = true := by decide
example : maySetTemporaryArea true true false = false := by decide

/- 原文
第四十三条　违反本条例第二十二条第二款规定，擅自施划设置路内停车泊位并收费的，由公安机关交通管理部门责令改正，没收违法所得，并处五千元罚款。
擅自施划设置路内停车泊位但未收费，或者擅自调整路内停车泊位的，由公安机关交通管理部门责令限期改正；逾期未改正的，按照擅自施划设置或者调整的停车泊位数，处每个泊位二百元罚款，最高不超过五千元。
-/

/- 未收费擅自施划或擅自调整路内泊位逾期未改正的罚款金额。上述情形逾期未改正时，每个泊位二百元，最高五千元 -/
def overdueParkingFine (spaces : Nat) : Nat :=
  min (200 * spaces) 5000

theorem parkingFineAtCap (spaces : Nat) (enough : 25 ≤ spaces) :
    overdueParkingFine spaces = 5000 := by
  unfold overdueParkingFine
  apply Nat.min_eq_right
  omega

example : overdueParkingFine 24 = 4800 := by decide
example : overdueParkingFine 26 = 5000 := by decide

end LocalLaw.«黑龙江省».«大庆市».«大庆市机动车停车场管理条例»

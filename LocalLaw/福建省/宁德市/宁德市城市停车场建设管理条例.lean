import Std

/- 《宁德市城市停车场建设管理条例》
宁德市人民代表大会常务委员会 · 索引公布日 2018-06-06，施行日 2018-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
-/

namespace LocalLaw.«福建省».«宁德市».«宁德市城市停车场建设管理条例»

/- 原文
第二十八条　路内停车泊位可以收费，但在夜间免费停放,具体免费停放时段由公安机关交通管理部门按照道路通行情况及周边停车需求确定。
-/

/- 路内停车泊位收费。确定的夜间免费时段禁止收费 -/
def noParkingCharge (onStreet freeNightPeriod : Bool) : Bool :=
  onStreet && freeNightPeriod

theorem no_charge_during_free_period (onStreet freeNightPeriod : Bool)
    (hStreet : onStreet = true) (hPeriod : freeNightPeriod = true) :
    noParkingCharge onStreet freeNightPeriod = true := by
  simp [noParkingCharge, hStreet, hPeriod]

example : noParkingCharge true true = true := by decide
example : noParkingCharge true false = false := by decide

/- 原文
第三十七条　机动车停放者违反本条例第三十二条第二款规定，在路内停车泊位停放机动车持续超过二十四小时的，由公安机关交通管理部门责令改正，并处以一百元的罚款。机动车停放者不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，公安机关交通管理部门可以将该机动车拖移至不妨碍交通的地点或者指定的地点停放。
-/

/- 路内机动车连续停车超时。路内机动车连续停车超过二十四小时且违反第三十二条第二款时责令改正并罚一百元 -/
def overstayFine (violatesParkingRule : Bool) (continuousHours : Nat) : Nat :=
  if violatesParkingRule && decide (24 < continuousHours) then 100 else 0

theorem no_fine_at_exactly_twenty_four_hours (violatesParkingRule : Bool) :
    overstayFine violatesParkingRule 24 = 0 := by
  cases violatesParkingRule <;> decide

example : overstayFine true 25 = 100 := by decide
example : overstayFine true 24 = 0 := by decide
example : overstayFine false 25 = 0 := by decide

end LocalLaw.«福建省».«宁德市».«宁德市城市停车场建设管理条例»

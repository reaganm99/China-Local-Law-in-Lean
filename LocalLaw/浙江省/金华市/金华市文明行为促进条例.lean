import Std

/- 《金华市文明行为促进条例》
金华市人民代表大会常务委员会 · 索引公布日 2020-08-12，施行日 2020-08-12
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a662c5903dc
-/

namespace LocalLaw.«浙江省».«金华市».«金华市文明行为促进条例»

/- 原文
第十六条　文明就餐，在餐饮服务机构就餐时，两人以上倡导使用公筷公勺或者分餐。餐饮服务机构应当配备公筷公勺或者提供分餐服务。
-/

/- 第二句，餐饮服务机构义务。餐饮服务机构须配备公筷公勺或者提供分餐服务 -/
def meetsDiningServiceDuty (publicChopsticks publicSpoons separatePortions : Bool) : Bool :=
  (publicChopsticks && publicSpoons) || separatePortions

theorem separatePortionsSatisfyDiningDuty (publicChopsticks publicSpoons : Bool) :
    meetsDiningServiceDuty publicChopsticks publicSpoons true = true := by
  simp [meetsDiningServiceDuty]

example : meetsDiningServiceDuty true true false = true := by decide
example : meetsDiningServiceDuty true false false = false := by decide
example : meetsDiningServiceDuty false true false = false := by decide

/- 原文
第三十八条　本条例规定市、县（市、区）人民政府及有关部门、单位建立健全相关制度、机制或者制定具体实施办法的，应当自本条例施行之日起六个月内制定。
-/

/- 条例规定的制度、机制或实施办法的制定期限。对条例规定的制定事项，以施行日起六个月的届满日为截止日 -/
def meetsFormulationDeadline (requiredByRegulation : Bool)
    (formulationDay sixMonthDeadlineDay : Nat) : Bool :=
  !requiredByRegulation || decide (formulationDay ≤ sixMonthDeadlineDay)

theorem coveredMeasureAfterDeadlineFails (formulationDay sixMonthDeadlineDay : Nat)
    (late : sixMonthDeadlineDay < formulationDay) :
    meetsFormulationDeadline true formulationDay sixMonthDeadlineDay = false := by
  simp [meetsFormulationDeadline, Nat.not_le_of_lt late]

example : meetsFormulationDeadline true 150 151 = true := by decide
example : meetsFormulationDeadline true 151 151 = true := by decide
example : meetsFormulationDeadline true 152 151 = false := by decide

end LocalLaw.«浙江省».«金华市».«金华市文明行为促进条例»

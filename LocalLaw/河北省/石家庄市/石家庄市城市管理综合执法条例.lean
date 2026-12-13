import Std

/- 《石家庄市城市管理综合执法条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2019-05-30，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市管理综合执法条例»

/- 原文
第二十六条　城市管理综合行政执法部门对先行登记保存的工具或者有关物品应当填写登记表，并由执法人员、违法行为人或者见证人签字。违法行为人拒绝签字的，由执法人员注明。登记表一式三份，当场交付违法行为人一份。
-/

/- 登记表份数及交付。登记表一式三份，须向违法行为人当场交付一份 -/
def satisfiesRegistrationCopyRule (total deliveredOnSiteToActor : Nat) : Bool :=
  decide (total = 3 ∧ deliveredOnSiteToActor = 1)

theorem threeCopiesAndImmediateDeliverySuffice :
    satisfiesRegistrationCopyRule 3 1 = true := by decide

example : satisfiesRegistrationCopyRule 3 1 = true := by decide
example : satisfiesRegistrationCopyRule 2 1 = false := by decide
example : satisfiesRegistrationCopyRule 3 0 = false := by decide

/- 原文
第四十六条　本条例中十五日以内期限的规定是指工作日，不含法定节假日。
-/

/- 条例规定的日数期限。十五日以内的规定期限按工作日计且不含法定节假日 -/
def usesWorkingDayRule (statedDays : Nat) : Bool :=
  decide (statedDays ≤ 15)

def countsUnderShortDeadlineRule (statedDays : Nat) (workingDay legalHoliday : Bool) :
    Bool :=
  usesWorkingDayRule statedDays && workingDay && !legalHoliday

theorem holidayExcludedAtFifteenDays (workingDay : Bool) :
    countsUnderShortDeadlineRule 15 workingDay true = false := by
  cases workingDay <;> decide

example : countsUnderShortDeadlineRule 15 true false = true := by decide
example : countsUnderShortDeadlineRule 15 true true = false := by decide
example : usesWorkingDayRule 16 = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市管理综合执法条例»

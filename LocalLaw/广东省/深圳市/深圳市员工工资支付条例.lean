import Std

/- 《深圳市员工工资支付条例》
深圳市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2025-12-05
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市员工工资支付条例»

/- 原文
第十七条　用人单位以周、日、小时支付员工工资的，其工资折算按照每日工作八小时、每周工作四十小时、每月平均工作21.75日计算。
-/

/- 周、日、小时工资折算基准。按每日八小时、每周四十小时及月均二十一点七五日折算。 -/
def conversionDailyHours : Nat := 8
def conversionWeeklyHours : Nat := 40
def conversionMonthlyHundredthsOfDay : Nat := 2175

theorem weeklyHoursFiveDailyUnits :
    conversionWeeklyHours = 5 * conversionDailyHours := by decide

example : conversionMonthlyHundredthsOfDay = 2175 := by decide
example : conversionDailyHours ≠ conversionWeeklyHours := by decide

/- 原文
第十九条　实行综合计算工时工作制的员工，在综合计算工时周期内，员工实际工作时间达到正常工作时间后，用人单位安排员工工作的，视为延长工作时间，按照不低于员工本人正常工作时间工资的百分之一百五十支付员工加班工资。
用人单位安排实行综合计算工时工作制的员工在法定休假节日工作的，按照不低于员工本人正常工作时间工资的百分之三百支付员工加班工资。
-/

/- 综合计算工时下的加班工资。按安排工作的时间是否达到周期正常工时和是否为法定休假节日判断相应最低比例。 -/
def comprehensiveOvertimePercent
    (employerAssigned statutoryHoliday normalHoursReached : Bool) : Option Nat :=
  if employerAssigned then
    if statutoryHoliday then some 300
    else if normalHoursReached then some 150 else none
  else none

theorem holidayRateIndependentOfHours (reached : Bool) :
    comprehensiveOvertimePercent true true reached = some 300 := by rfl

example : comprehensiveOvertimePercent true false true = some 150 := by decide
example : comprehensiveOvertimePercent true false false = none := by decide

/- 原文
第二十条　用人单位安排实行不定时工作制的员工在法定休假节日工作的，按照不低于员工本人正常工作时间工资的百分之三百支付员工加班工资。
-/

/- 不定时工作制的法定休假节日工资。适用不定时工作制且用人单位安排法定休假节日工作的最低比例为百分之三百。 -/
def irregularHolidayPercent (irregular employerAssigned statutoryHoliday : Bool) : Option Nat :=
  if irregular && employerAssigned && statutoryHoliday then some 300 else none

theorem nonHolidayOutsideRule (irregular employerAssigned : Bool) :
    irregularHolidayPercent irregular employerAssigned false = none := by
  simp [irregularHolidayPercent]

example : irregularHolidayPercent true true true = some 300 := by decide
example : irregularHolidayPercent true false true = none := by decide

end LocalLaw.«广东省».«深圳市».«深圳市员工工资支付条例»


/- 《深圳市员工工资支付条例》
深圳市人民代表大会常务委员会 · 索引公布日 2025-12-05，施行日 2025-12-05
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市员工工资支付条例».Extra37

/- 原文
第三十七条　全日制就业劳动者最低工资以月最低工资为基本形式，非全日制就业劳动者最低工资以小时最低工资为基本形式。
-/

/- 就业类型与最低工资单位。全日制最低工资基本形式为月，非全日制为小时 -/
def minimumWageOrdinaryUnit (fullTimeEmployment monthlyMinimum partTimeEmployment hourlyMinimum : Bool) : Bool :=
  (fullTimeEmployment && monthlyMinimum) || (partTimeEmployment && hourlyMinimum)

theorem minimumWageOrdinaryUnitBoundary :
    minimumWageOrdinaryUnit true true true true = true ∧ minimumWageOrdinaryUnit true false true false = false := by decide

example : minimumWageOrdinaryUnit true true true true = true := by decide
example : minimumWageOrdinaryUnit true false true false = false := by decide

/- 原文
第四十三条　各级工会组织依法对用人单位的工资支付行为进行监督，对用人单位的违法行为有权制止并可以要求人力资源主管部门处理用人单位的违法行为。
-/

/- 工会对违法工资支付的制止和请求处理。工会依法监督支付，对违法支付有权制止并请人力资源主管部门处理 -/
def tradeUnionWageEnforcementRequest (tradeUnion employerWagePayment unlawfulPayment : Bool) : Bool :=
  tradeUnion && employerWagePayment && unlawfulPayment

theorem tradeUnionWageEnforcementRequestBoundary :
    tradeUnionWageEnforcementRequest true true true = true ∧ tradeUnionWageEnforcementRequest true true false = false := by decide

example : tradeUnionWageEnforcementRequest true true true = true := by decide
example : tradeUnionWageEnforcementRequest true true false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市员工工资支付条例».Extra37

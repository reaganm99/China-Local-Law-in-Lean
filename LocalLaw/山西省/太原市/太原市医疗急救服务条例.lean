import Std

/- 《太原市医疗急救服务条例》
太原市人民代表大会常务委员会 · 索引公布日 2020-12-01，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
-/

namespace LocalLaw.«山西省».«太原市».«太原市医疗急救服务条例»

/- 原文
第三十四条　急救中心（站）、急救网络医院不得擅自停业、终止提供医疗急救服务工作。
急救中心（站）、急救网络医院因故停业、终止提供医疗急救服务工作的，除不可抗力外，应当至少于停业、终止前两个月向卫生健康主管部门报告，卫生健康主管部门接到报告后，应当采取必要措施确保该区域内的医疗急救服务工作不受影响。
-/

/- 停业或终止的事前报告。覆盖受条例约束的机构，存在不可抗力时免于本款事前报告时限 -/
def reportTimingMet (interruptsService forceMajeure submitted : Bool) (monthsAhead : Nat) : Bool :=
  !interruptsService || forceMajeure || (submitted && decide (2 ≤ monthsAhead))

theorem twoMonthsSufficeForReport : reportTimingMet true false true 2 = true := by decide

example : reportTimingMet true false true 1 = false := by decide
example : reportTimingMet true true false 0 = true := by decide
example : reportTimingMet true false false 2 = false := by decide

/- 原文
第三十八条　任何公民、法人或者其他组织非因医疗急救需求不得擅自调用救护车，因重大活动等确需救护车进行保障的，应当向卫生健康主管部门提出申请，按照收费标准支付费用或者依据有关规定执行。
-/

/- 重大活动等确需保障的行政手续。非急救需求且确需活动保障时，应向主管部门提出申请，并按收费标准支付或按有关规定执行 -/
def eventProcedureMet (applied paidUnderStandard followedOtherRules : Bool) : Bool :=
  applied && (paidUnderStandard || followedOtherRules)

theorem paymentAloneInsufficient (otherRules : Bool) :
    eventProcedureMet false true otherRules = false := by rfl

example : eventProcedureMet true false true = true := by decide
example : eventProcedureMet true false false = false := by decide

end LocalLaw.«山西省».«太原市».«太原市医疗急救服务条例»

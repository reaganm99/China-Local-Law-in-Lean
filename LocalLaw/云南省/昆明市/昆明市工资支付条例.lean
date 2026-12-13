import Std

/- 《昆明市工资支付条例》
昆明市人民代表大会常务委员会 · 索引公布日 2019-05-31，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
-/

namespace LocalLaw.«云南省».«昆明市».«昆明市工资支付条例»

/- 原文
第二十五条　劳动者请事假的，用人单位仅可扣减事假期间的工资。
-/

/- 全文。事假仅可扣减事假期间工资。 -/
def personalLeaveDeduction25 (employeePersonalLeave employerDeduction wagesOnlyForLeavePeriod : Bool) : Bool := employeePersonalLeave && employerDeduction && wagesOnlyForLeavePeriod
theorem personalLeaveDeduction25Positive : personalLeaveDeduction25 true true true = true := rfl
example : personalLeaveDeduction25 true true true = true := rfl
example : personalLeaveDeduction25 true true false = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明市工资支付条例»

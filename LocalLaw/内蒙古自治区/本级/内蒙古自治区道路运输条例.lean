import Std

/- 《内蒙古自治区道路运输条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2022-07-28，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818182d3c73b0182d7e50d200a24
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区道路运输条例»

/- 原文
第十一条　客运经营者、危险货物运输经营者应当分别为旅客、危险货物投保承运人责任险。
投保承运人责任险的最低限额由自治区交通运输主管部门会同同级保险业监督管理部门确定；国家有规定的，按国家规定执行。
-/

/- 承运人责任险最低限额。有国家限额时适用国家限额，其余情形使用自治区有关部门共同确定的限额。 -/
def meetsCarrierInsuranceMinimum (amount regionalMinimum : Nat)
    (nationalMinimum : Option Nat) : Bool :=
  decide (nationalMinimum.getD regionalMinimum ≤ amount)

theorem national_minimum_controls (amount regional national : Nat)
    (h : national ≤ amount) :
    meetsCarrierInsuranceMinimum amount regional (some national) = true := by
  simp [meetsCarrierInsuranceMinimum, h]

example : meetsCarrierInsuranceMinimum 80 100 (some 80) = true := by decide
example : meetsCarrierInsuranceMinimum 80 100 none = false := by decide

/- 原文
第十四条　客运经营者提供服务的车辆类型、等级，应当与所售客票相符。
-/

/- 客运车辆与客票的一致性。车辆的类型与等级都须符合客票。 -/
def matchesPassengerTicket (actualKind ticketKind actualGrade ticketGrade : Nat) : Bool :=
  (actualKind == ticketKind) && (actualGrade == ticketGrade)

theorem grade_mismatch_fails (actualKind ticketKind actualGrade ticketGrade : Nat)
    (h : actualGrade ≠ ticketGrade) :
    matchesPassengerTicket actualKind ticketKind actualGrade ticketGrade = false := by
  simp [matchesPassengerTicket, h]

example : matchesPassengerTicket 1 1 2 2 = true := by decide
example : matchesPassengerTicket 1 1 2 3 = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区道路运输条例»

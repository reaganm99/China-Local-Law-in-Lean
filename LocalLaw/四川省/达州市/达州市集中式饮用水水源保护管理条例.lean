import Std

/- 《达州市集中式饮用水水源保护管理条例》
达州市人民代表大会常务委员会 · 索引公布日 2026-08-03，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0477a0f237704
-/

namespace LocalLaw.«四川省».«达州市».«达州市集中式饮用水水源保护管理条例»

/- 原文
第四十条　负有监督管理责任的部门、单位及其工作人员滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处理。
-/

/- 负有监督管理责任的部门、单位及其工作人员的行政责任。监督管理主体发生滥用职权、玩忽职守或者徇私舞弊时，对直接负责的主管人员和其他直接责任人员，由有权机关依法给予处理。 -/
def applies (hasSupervisoryDuty abuseOfPower neglectOfDuty favoritism
    directlyResponsibleSupervisor otherDirectlyResponsiblePerson : Bool) : Bool :=
  hasSupervisoryDuty && (abuseOfPower || neglectOfDuty || favoritism) &&
    (directlyResponsibleSupervisor || otherDirectlyResponsiblePerson)

theorem applies_iff_duty_misconduct_and_direct_responsibility
    (duty abuse neglect favoritism supervisor other : Bool) :
    applies duty abuse neglect favoritism supervisor other = true ↔
      duty = true ∧ (abuse = true ∨ neglect = true ∨ favoritism = true) ∧
        (supervisor = true ∨ other = true) := by
  simp [applies, Bool.and_eq_true, Bool.or_eq_true, and_assoc, or_assoc]

example : applies true false true false true false = true := by decide
example : applies true false false true false true = true := by decide
example : applies true true false false false false = false := by decide
example : applies false true false false true false = false := by decide

end LocalLaw.«四川省».«达州市».«达州市集中式饮用水水源保护管理条例»

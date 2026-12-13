import Std

/- 《亳州市文明行为促进条例》
亳州市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08507f38a2ae3
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州市文明行为促进条例»

/- 原文
第二十五条　有关机关及其工作人员在文明行为促进工作中不履行或者不正确履行本条例所规定职责的，由有权机关对负有责任的领导人员和直接责任人员依法给予处理。
-/

/- 相关人员的依法处理。有关机关及其工作人员不履行或者不正确履行规定职责时，由有权机关依法处理负有责任的领导人员和直接责任人员 -/
inductive DutyPerformance where
  | proper
  | omitted
  | improper

def dispositionRequired (performance : DutyPerformance)
    (responsibleLeader directlyResponsible : Bool) : Bool :=
  match performance with
  | .proper => false
  | .omitted | .improper => responsibleLeader || directlyResponsible

theorem properPerformancePrecludesDisposition (responsibleLeader directlyResponsible : Bool) :
    dispositionRequired .proper responsibleLeader directlyResponsible = false := by
  rfl

example : dispositionRequired .omitted true false = true := by decide
example : dispositionRequired .improper false true = true := by decide
example : dispositionRequired .improper false false = false := by decide

end LocalLaw.«安徽省».«亳州市».«亳州市文明行为促进条例»

import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十四条（节选）　由于任用不具有执法资格的人导致错案和执法过错的，在追究承办人责任的同时，追究用人失职者的责任。
用人失职责任的并行追究
-/
-- 核对无执法资格任用导致错案和执法过错时两类责任是否同时追究。
def appliesTo_cf68aa3299a4_14 (unqualifiedAppointment causedCaseAndFault handlerAccountability appointmentAccountability : Bool) : Bool :=
  unqualifiedAppointment && causedCaseAndFault && handlerAccountability && appointmentAccountability
theorem rule_cf68aa3299a4_14 : appliesTo_cf68aa3299a4_14 true true true true = true ∧ appliesTo_cf68aa3299a4_14 false true true true = false := by decide
example : appliesTo_cf68aa3299a4_14 true true true true = true := by decide
example : appliesTo_cf68aa3299a4_14 false true true true = false := by decide
example : appliesTo_cf68aa3299a4_14 true false true true = false := by decide
example : appliesTo_cf68aa3299a4_14 true true false true = false := by decide
example : appliesTo_cf68aa3299a4_14 true true true false = false := by decide

end LocalLaw.Supplement

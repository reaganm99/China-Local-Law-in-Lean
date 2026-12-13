import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c14d116d0584
原文节选
第十八条（节选）　公证员是符合公证法规定的条件，经法定任职程序，取得公证员执业证书，在公证机构从事公证业务的执业人员。
公证员执业身份
-/
-- 核对公证法条件、法定任职程序、执业证书及在公证机构从事公证业务。
def appliesTo_250f28f7f8c9_18 (statutoryQualification appointmentProcedure practiceCertificate workingAtNotaryOffice : Bool) : Bool :=
  statutoryQualification && appointmentProcedure && practiceCertificate && workingAtNotaryOffice
theorem rule_250f28f7f8c9_18 : appliesTo_250f28f7f8c9_18 true true true true = true ∧ appliesTo_250f28f7f8c9_18 false true true true = false := by decide
example : appliesTo_250f28f7f8c9_18 true true true true = true := by decide
example : appliesTo_250f28f7f8c9_18 false true true true = false := by decide
example : appliesTo_250f28f7f8c9_18 true false true true = false := by decide
example : appliesTo_250f28f7f8c9_18 true true false true = false := by decide
example : appliesTo_250f28f7f8c9_18 true true true false = false := by decide

end LocalLaw.Supplement

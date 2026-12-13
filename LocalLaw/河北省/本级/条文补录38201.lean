import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省献血条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93ba7a93127
原文节选
第三十四条（节选）　在保证急危重症患者临床用血的前提下，在本省献血的公民本人及其配偶和直系亲属享有优先用血权利。
本省捐献关联的优先权条件
-/
-- 仅核对优先权主体与前提，配偶或直系亲属均对应本省献血的公民，不作医疗判断。
def appliesTo_f605177db084_34 (emergencyNeedsMet donatedInProvince donor spouse linealRelative : Bool) : Bool :=
  emergencyNeedsMet && donatedInProvince && (donor || spouse || linealRelative)
theorem rule_f605177db084_34 : appliesTo_f605177db084_34 true true false false true = true ∧ appliesTo_f605177db084_34 false true false false true = false := by decide
example : appliesTo_f605177db084_34 true true false false true = true := by decide
example : appliesTo_f605177db084_34 true true false true false = true := by decide
example : appliesTo_f605177db084_34 true true true false false = true := by decide
example : appliesTo_f605177db084_34 false true false false true = false := by decide
example : appliesTo_f605177db084_34 true false false false true = false := by decide
example : appliesTo_f605177db084_34 true true false false false = false := by decide

end LocalLaw.Supplement

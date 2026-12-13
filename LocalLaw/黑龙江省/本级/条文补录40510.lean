import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省野生药材资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb8831041732
原文节选
第十九条（节选）　野生药材资源保护区实行谁管护、谁受益的原则，禁止他人擅自进入野生药材资源保护区采集、猎捕野生药材物种。
野生药材保护区的禁止分支
-/
-- 限他人擅入保护区采集或猎捕野生药材物种。
def appliesTo_37a3203e9b91_19 (otherPerson unauthorizedEntry collectWildMedicinal huntWildMedicinal : Bool) : Bool :=
  otherPerson && unauthorizedEntry && (collectWildMedicinal || huntWildMedicinal)
theorem rule_37a3203e9b91_19 : appliesTo_37a3203e9b91_19 true true false true = true ∧ appliesTo_37a3203e9b91_19 false true false true = false := by decide
example : appliesTo_37a3203e9b91_19 true true false true = true := by decide
example : appliesTo_37a3203e9b91_19 true true true false = true := by decide
example : appliesTo_37a3203e9b91_19 false true false true = false := by decide
example : appliesTo_37a3203e9b91_19 true false false true = false := by decide
example : appliesTo_37a3203e9b91_19 true true false false = false := by decide

end LocalLaw.Supplement

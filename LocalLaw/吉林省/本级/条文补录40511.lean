import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第十六条（节选）　对认真执行本条例有显著成绩者，经评定可给予表扬和奖励。
经评定的奖励资格
-/
-- 仅表示可表扬和奖励，不表示必然获得。
def appliesTo_de1b0fa35d92_16 (diligentImplementation outstandingResults evaluated : Bool) : Bool :=
  diligentImplementation && outstandingResults && evaluated
theorem rule_de1b0fa35d92_16 : appliesTo_de1b0fa35d92_16 true true true = true ∧ appliesTo_de1b0fa35d92_16 false true true = false := by decide
example : appliesTo_de1b0fa35d92_16 true true true = true := by decide
example : appliesTo_de1b0fa35d92_16 false true true = false := by decide
example : appliesTo_de1b0fa35d92_16 true false true = false := by decide
example : appliesTo_de1b0fa35d92_16 true true false = false := by decide

end LocalLaw.Supplement

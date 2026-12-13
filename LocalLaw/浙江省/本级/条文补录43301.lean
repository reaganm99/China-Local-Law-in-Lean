import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第三十八条（节选）　实验动物防疫有特殊要求的，按照实验动物管理的有关规定执行。
实验动物管理规定的适用分支
-/
-- 核对适用所引管理规定须属实验动物且防疫有特殊要求。
def appliesTo_9948e00ffb02_38 (experimentalAnimal specialPreventionRequirements : Bool) : Bool :=
  experimentalAnimal && specialPreventionRequirements
theorem rule_9948e00ffb02_38 : appliesTo_9948e00ffb02_38 true true = true ∧ appliesTo_9948e00ffb02_38 false true = false := by decide
example : appliesTo_9948e00ffb02_38 true true = true := by decide
example : appliesTo_9948e00ffb02_38 false true = false := by decide
example : appliesTo_9948e00ffb02_38 true false = false := by decide

end LocalLaw.Supplement

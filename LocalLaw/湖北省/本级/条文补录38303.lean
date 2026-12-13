import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第十九条（节选）　定量包装商品应当按规定的标注方式标明净含量，净含量实际值与标称值的计量偏差不得超过国家有关规定。
定量包装净含量标注与偏差
-/
-- 法定净含量标注方式和计量偏差上限由外部核实，达到上限仍属未超过。
def appliesTo_419863ec2cee_19 (prepackaged declared properMarking deviationWithinLimit : Bool) : Bool :=
  prepackaged && declared && properMarking && deviationWithinLimit
theorem rule_419863ec2cee_19 : appliesTo_419863ec2cee_19 true true true true = true ∧ appliesTo_419863ec2cee_19 false true true true = false := by decide
example : appliesTo_419863ec2cee_19 true true true true = true := by decide
example : appliesTo_419863ec2cee_19 false true true true = false := by decide
example : appliesTo_419863ec2cee_19 true false true true = false := by decide
example : appliesTo_419863ec2cee_19 true true false true = false := by decide
example : appliesTo_419863ec2cee_19 true true true false = false := by decide

end LocalLaw.Supplement

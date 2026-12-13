import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a24dd7a345a9f
原文节选
第十五条（节选）　非主要林木品种按照自愿原则，依申请进行审定，参照主要林木品种审定有关规定执行。
非主要林木品种审定
-/
-- 核对自愿依申请进入审定的分支，不判定结果。
def appliesTo_87c33af3c91a_15 (nonPrincipal voluntary applicationFiled : Bool) : Bool :=
  nonPrincipal && voluntary && applicationFiled
theorem rule_87c33af3c91a_15 : appliesTo_87c33af3c91a_15 true true true = true ∧ appliesTo_87c33af3c91a_15 false true true = false := by decide
example : appliesTo_87c33af3c91a_15 true true true = true := by decide
example : appliesTo_87c33af3c91a_15 false true true = false := by decide
example : appliesTo_87c33af3c91a_15 true false true = false := by decide
example : appliesTo_87c33af3c91a_15 true true false = false := by decide

end LocalLaw.Supplement

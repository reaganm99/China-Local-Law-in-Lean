import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十二条（节选）　出入保税区人员，凭管委会准予使用的有效证件，在指定的闸口进出。
保税区人员出入
-/
-- 凭证须获管委会准用并有效且经指定闸口进出。
def appliesTo_10d60a1ac5a5_12 (approvedDocument valid specifiedGate : Bool) : Bool :=
  approvedDocument && valid && specifiedGate
theorem rule_10d60a1ac5a5_12 : appliesTo_10d60a1ac5a5_12 true true true = true ∧ appliesTo_10d60a1ac5a5_12 false true true = false := by decide
example : appliesTo_10d60a1ac5a5_12 true true true = true := by decide
example : appliesTo_10d60a1ac5a5_12 false true true = false := by decide
example : appliesTo_10d60a1ac5a5_12 true false true = false := by decide
example : appliesTo_10d60a1ac5a5_12 true true false = false := by decide

end LocalLaw.Supplement

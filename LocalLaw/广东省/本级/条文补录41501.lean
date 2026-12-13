import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第十一条（节选）　机动车出入保税区，凭管委会签发的通行证件在指定的闸口出入，并接受海关检查。
保税区车辆出入
-/
-- 仅核对管委会通行证件和指定通道及接受检查三项。
def appliesTo_10d60a1ac5a5_11 (committeePass specifiedGate customsInspection : Bool) : Bool :=
  committeePass && specifiedGate && customsInspection
theorem rule_10d60a1ac5a5_11 : appliesTo_10d60a1ac5a5_11 true true true = true ∧ appliesTo_10d60a1ac5a5_11 false true true = false := by decide
example : appliesTo_10d60a1ac5a5_11 true true true = true := by decide
example : appliesTo_10d60a1ac5a5_11 false true true = false := by decide
example : appliesTo_10d60a1ac5a5_11 true false true = false := by decide
example : appliesTo_10d60a1ac5a5_11 true true false = false := by decide

end LocalLaw.Supplement

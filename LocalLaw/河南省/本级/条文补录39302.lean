import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十六条（节选）　已建立涉案财物统一保管、处置工作机制的，除作为证据使用的涉案财物以外，案件在移送审查起诉、审判时，原则上只移交涉案财物清单，实行清单流转、财物不动。
涉案财物清单流转一般规则
-/
-- 核对原则上只移交清单的条件，作为证据使用的财物排除。
def appliesTo_7a7a9e3bc31f_16 (unifiedCustody evidence referredForProsecution referredForTrial : Bool) : Bool :=
  unifiedCustody && !evidence && (referredForProsecution || referredForTrial)
theorem rule_7a7a9e3bc31f_16 : appliesTo_7a7a9e3bc31f_16 true false false true = true ∧ appliesTo_7a7a9e3bc31f_16 false false false true = false := by decide
example : appliesTo_7a7a9e3bc31f_16 true false false true = true := by decide
example : appliesTo_7a7a9e3bc31f_16 true false true false = true := by decide
example : appliesTo_7a7a9e3bc31f_16 false false false true = false := by decide
example : appliesTo_7a7a9e3bc31f_16 true true false true = false := by decide
example : appliesTo_7a7a9e3bc31f_16 true false false false = false := by decide

end LocalLaw.Supplement

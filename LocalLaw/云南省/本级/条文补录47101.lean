import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93c341820
原文节选
第二十三条（节选）　不得危害军事设施的安全和使用效能。
分项核对（一般保护义务）
-/
-- 限条文指明的地点与活动，仅译不得危害安全或使用效能的要求，适用与影响由外部确认。
def appliesTo_e58606bd90ad_23 (coveredActivity harmsSafety harmsUse : Bool) : Bool :=
  coveredActivity && (harmsSafety || harmsUse)
theorem rule_e58606bd90ad_23 (coveredActivity harmsSafety harmsUse : Bool) :
    appliesTo_e58606bd90ad_23 coveredActivity harmsSafety harmsUse = true ↔ coveredActivity = true ∧ (harmsSafety = true ∨ harmsUse = true) := by
  simp [appliesTo_e58606bd90ad_23]
example : appliesTo_e58606bd90ad_23 true true true = true := by decide
example : appliesTo_e58606bd90ad_23 true true false = true := by decide
example : appliesTo_e58606bd90ad_23 true false true = true := by decide
example : appliesTo_e58606bd90ad_23 true false false = false := by decide
example : appliesTo_e58606bd90ad_23 false true true = false := by decide
example : appliesTo_e58606bd90ad_23 false true false = false := by decide
example : appliesTo_e58606bd90ad_23 false false true = false := by decide
example : appliesTo_e58606bd90ad_23 false false false = false := by decide

end LocalLaw.Supplement

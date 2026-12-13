import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《海南省生态保护红线管理规定》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a8bc79664369
原文节选
第十五条（节选）　生态保护红线内自然保护地核心保护区原则上禁止人为活动，经依法批准的科学研究观测、调查监测、生态修复等法律、法规和国家有关规定允许的活动除外。
核心保护区活动原则禁令
-/
-- 限生态红线内自然保护地核心保护区，例外同时核对法定许可类别及依法批准。
def appliesTo_5b94af03ea2b_15 (insideRedLine coreArea humanActivity lawfullyApproved allowedByRules : Bool) : Bool :=
  insideRedLine && coreArea && humanActivity && !(lawfullyApproved && allowedByRules)
theorem rule_5b94af03ea2b_15 : appliesTo_5b94af03ea2b_15 true true true false false = true ∧ appliesTo_5b94af03ea2b_15 false true true false false = false := by decide
example : appliesTo_5b94af03ea2b_15 true true true false false = true := by decide
example : appliesTo_5b94af03ea2b_15 false true true false false = false := by decide
example : appliesTo_5b94af03ea2b_15 true false true false false = false := by decide
example : appliesTo_5b94af03ea2b_15 true true false false false = false := by decide
example : appliesTo_5b94af03ea2b_15 true true true true true = false := by decide

end LocalLaw.Supplement

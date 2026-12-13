import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第六十四条（节选）　自治区过去制定的有关矿山安全的法规、规章凡与本办法相抵触的，以本办法为准。
原有矿山安全规定的冲突
-/
-- 仅判断自治区过去制定的矿山安全法规规章与本办法相抵触的分支。
def appliesTo_6dd67b2d6b66_64 (priorRegionalRule mineSafety conflicts : Bool) : Bool :=
  priorRegionalRule && mineSafety && conflicts
theorem rule_6dd67b2d6b66_64 : appliesTo_6dd67b2d6b66_64 true true true = true ∧ appliesTo_6dd67b2d6b66_64 false true true = false := by decide
example : appliesTo_6dd67b2d6b66_64 true true true = true := by decide
example : appliesTo_6dd67b2d6b66_64 false true true = false := by decide
example : appliesTo_6dd67b2d6b66_64 true false true = false := by decide
example : appliesTo_6dd67b2d6b66_64 true true false = false := by decide

end LocalLaw.Supplement

import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第三十四条（节选）　禁止在引江济淮工程航道内运输国家规定禁止通过内河水域运输的剧毒化学品以及其他危险化学品。
航道运输禁令
-/
-- 限引江济淮工程航道及国家规定禁止通过内河水域运输的品类。
def appliesTo_69948308459d_34 (inDiversionChannel transport nationalInlandBan highlyToxicChemical otherHazardousChemical : Bool) : Bool :=
  inDiversionChannel && transport && nationalInlandBan && (highlyToxicChemical || otherHazardousChemical)
theorem rule_69948308459d_34 : appliesTo_69948308459d_34 true true true false true = true ∧ appliesTo_69948308459d_34 false true true false true = false := by decide
example : appliesTo_69948308459d_34 true true true false true = true := by decide
example : appliesTo_69948308459d_34 true true true true false = true := by decide
example : appliesTo_69948308459d_34 false true true false true = false := by decide
example : appliesTo_69948308459d_34 true false true false true = false := by decide
example : appliesTo_69948308459d_34 true true false false true = false := by decide
example : appliesTo_69948308459d_34 true true true false false = false := by decide

end LocalLaw.Supplement

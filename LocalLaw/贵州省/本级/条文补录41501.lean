import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十三条（节选）　禁止屠宰、经营、运输应当加施而未加施畜禽标识的动物。
未加施畜禽标识的禁令
-/
-- 限依法应加施标识的动物。
def appliesTo_77cfc6987009_23 (markRequired marked slaughter trade transport : Bool) : Bool :=
  markRequired && !marked && (slaughter || trade || transport)
theorem rule_77cfc6987009_23 : appliesTo_77cfc6987009_23 true false false false true = true ∧ appliesTo_77cfc6987009_23 false false false false true = false := by decide
example : appliesTo_77cfc6987009_23 true false false false true = true := by decide
example : appliesTo_77cfc6987009_23 true false false true false = true := by decide
example : appliesTo_77cfc6987009_23 true false true false false = true := by decide
example : appliesTo_77cfc6987009_23 false false false false true = false := by decide
example : appliesTo_77cfc6987009_23 true true false false true = false := by decide
example : appliesTo_77cfc6987009_23 true false false false false = false := by decide

end LocalLaw.Supplement

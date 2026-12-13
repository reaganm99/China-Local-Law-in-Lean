import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《黑龙江省城镇公有房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d8c0f7d08
原文节选
第三十一条（节选）　任何人不准阻碍公有房产的修缮;不准用公款、公物对住宅用房进行特殊修缮。
公有房产的特殊修缮限制
-/
-- 禁令限住宅用房特殊修缮时使用公款或公物的情形。
def appliesTo_3cb78e362f64_31 (residential specialRepair publicFunds publicProperty : Bool) : Bool :=
  residential && specialRepair && (publicFunds || publicProperty)
theorem rule_3cb78e362f64_31 : appliesTo_3cb78e362f64_31 true true false true = true ∧ appliesTo_3cb78e362f64_31 false true false true = false := by decide
example : appliesTo_3cb78e362f64_31 true true false true = true := by decide
example : appliesTo_3cb78e362f64_31 true true true false = true := by decide
example : appliesTo_3cb78e362f64_31 false true false true = false := by decide
example : appliesTo_3cb78e362f64_31 true false false true = false := by decide
example : appliesTo_3cb78e362f64_31 true true false false = false := by decide

end LocalLaw.Supplement

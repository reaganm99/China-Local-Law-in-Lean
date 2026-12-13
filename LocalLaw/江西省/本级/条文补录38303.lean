import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第二十九条（节选）　小餐饮经营者不得经营裱花蛋糕、生鲜乳制品、生食水产品以及法律、法规规定不得经营的食品。小食杂店经营者不得经营保健食品、特殊医学用途配方食品、婴幼儿配方乳粉和其他婴幼儿配方食品以及法律、法规规定不得经营的食品。
小餐饮和小食杂店经营限制
-/
-- 分别判断两类经营者明示不得经营的食品，其他法定禁止品种另核。
def appliesTo_b335a1bc4d0c_29 (smallCatering decoratedCake freshDairy rawAquatic smallGrocer healthFood specialFormula infantFormula : Bool) : Bool :=
  (smallCatering && (decoratedCake || freshDairy || rawAquatic)) || (smallGrocer && (healthFood || specialFormula || infantFormula))
theorem rule_b335a1bc4d0c_29 : appliesTo_b335a1bc4d0c_29 false false false false true false false true = true ∧ appliesTo_b335a1bc4d0c_29 false false false true false false false false = false := by decide
example : appliesTo_b335a1bc4d0c_29 false false false false true false false true = true := by decide
example : appliesTo_b335a1bc4d0c_29 false false false false true false true false = true := by decide
example : appliesTo_b335a1bc4d0c_29 false false false false true true false false = true := by decide
example : appliesTo_b335a1bc4d0c_29 true false false true false false false false = true := by decide
example : appliesTo_b335a1bc4d0c_29 true false true false false false false false = true := by decide
example : appliesTo_b335a1bc4d0c_29 true true false false false false false false = true := by decide
example : appliesTo_b335a1bc4d0c_29 false false false true false false false false = false := by decide
example : appliesTo_b335a1bc4d0c_29 true false false false false false false false = false := by decide
example : appliesTo_b335a1bc4d0c_29 false false false false false false false true = false := by decide
example : appliesTo_b335a1bc4d0c_29 false false false false true false false false = false := by decide

end LocalLaw.Supplement

import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第二十七条（节选）　屠宰厂（场、点）、交易市场、冷冻动物产品贮藏场所等的经营者，应当对入场动物、动物产品查验检疫证明、畜禽标识或者检疫标志。未经查验或者经查验不符合规定的动物、动物产品不得入场。
入场查验未通过的排除条件
-/
-- 仅译未查验或者查验不符合规定不得入场，适用原文所列场所。
def appliesTo_77cfc6987009_27 (coveredPremises incomingAnimal incomingProduct notChecked noncompliantAfterCheck : Bool) : Bool :=
  coveredPremises && (incomingAnimal || incomingProduct) && (notChecked || noncompliantAfterCheck)
theorem rule_77cfc6987009_27 : appliesTo_77cfc6987009_27 true false true false true = true ∧ appliesTo_77cfc6987009_27 false false true false true = false := by decide
example : appliesTo_77cfc6987009_27 true false true false true = true := by decide
example : appliesTo_77cfc6987009_27 true false true true false = true := by decide
example : appliesTo_77cfc6987009_27 true true false false true = true := by decide
example : appliesTo_77cfc6987009_27 true true false true false = true := by decide
example : appliesTo_77cfc6987009_27 false false true false true = false := by decide
example : appliesTo_77cfc6987009_27 true false false false true = false := by decide
example : appliesTo_77cfc6987009_27 true false true false false = false := by decide

end LocalLaw.Supplement

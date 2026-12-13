import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第二十三条（节选）　患有传染病的婴幼儿，传染期内不得进入托儿所或者幼儿园。
婴幼儿入托入园限制
-/
-- 疾病与所处期间均按外部已确认事实输入，不作医学认定。
def appliesTo_ef929c25537b_23 (infantOrToddler infectiousIllness inInfectiousPeriod nursery kindergarten : Bool) : Bool :=
  infantOrToddler && infectiousIllness && inInfectiousPeriod && (nursery || kindergarten)
theorem rule_ef929c25537b_23 : appliesTo_ef929c25537b_23 true true true false true = true ∧ appliesTo_ef929c25537b_23 false true true false true = false := by decide
example : appliesTo_ef929c25537b_23 true true true false true = true := by decide
example : appliesTo_ef929c25537b_23 true true true true false = true := by decide
example : appliesTo_ef929c25537b_23 false true true false true = false := by decide
example : appliesTo_ef929c25537b_23 true false true false true = false := by decide
example : appliesTo_ef929c25537b_23 true true false false true = false := by decide
example : appliesTo_ef929c25537b_23 true true true false false = false := by decide

end LocalLaw.Supplement

import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《浙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863b09d22b6
原文节选
第十一条（节选）　合作社名称由区域、字号、产业类别和"合作社"字样组成。
合作社名称的四项组成
-/
-- 只核对四个组成要素均存在，不推断名称登记获准。
def appliesTo_8f538e7242cf_11 (region tradeName industry cooperativeWord : Bool) : Bool :=
  region && tradeName && industry && cooperativeWord
theorem rule_8f538e7242cf_11 : appliesTo_8f538e7242cf_11 true true true true = true ∧ appliesTo_8f538e7242cf_11 false true true true = false := by decide
example : appliesTo_8f538e7242cf_11 true true true true = true := by decide
example : appliesTo_8f538e7242cf_11 false true true true = false := by decide
example : appliesTo_8f538e7242cf_11 true false true true = false := by decide
example : appliesTo_8f538e7242cf_11 true true false true = false := by decide
example : appliesTo_8f538e7242cf_11 true true true false = false := by decide

end LocalLaw.Supplement

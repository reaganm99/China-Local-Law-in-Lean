import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省著作权保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a960c4151
原文节选
第二十四条（节选）　著作权行政管理部门调解著作权纠纷，根据当事人自愿的原则，在事实清楚的基础上，分清是非，进行调解。
著作权纠纷行政调解前提
-/
-- 限著作权行政管理部门，双方自愿且事实清楚并分清是非。
def appliesTo_db26ec271489_24 (copyrightAuthority voluntary clearFacts responsibilityClarified : Bool) : Bool :=
  copyrightAuthority && voluntary && clearFacts && responsibilityClarified
theorem rule_db26ec271489_24 : appliesTo_db26ec271489_24 true true true true = true ∧ appliesTo_db26ec271489_24 false true true true = false := by decide
example : appliesTo_db26ec271489_24 true true true true = true := by decide
example : appliesTo_db26ec271489_24 false true true true = false := by decide
example : appliesTo_db26ec271489_24 true false true true = false := by decide
example : appliesTo_db26ec271489_24 true true false true = false := by decide
example : appliesTo_db26ec271489_24 true true true false = false := by decide

end LocalLaw.Supplement

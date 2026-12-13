import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116d316f1cce
原文节选
第二十八条（节选）　建设工程和军工产品不适用本条例。军工企业生产的民用产品适用本条例。
军工企业民用产品适用分支
-/
-- 限军工企业生产的民用产品，并保留建设工程排除，不将生产企业身份等同于产品属性。
def appliesTo_aa7ebbb6ff91_28 (militaryIndustryEnterprise civilianProduct constructionProject : Bool) : Bool :=
  militaryIndustryEnterprise && civilianProduct && !constructionProject
theorem rule_aa7ebbb6ff91_28 : appliesTo_aa7ebbb6ff91_28 true true false = true ∧ appliesTo_aa7ebbb6ff91_28 false true false = false := by decide
example : appliesTo_aa7ebbb6ff91_28 true true false = true := by decide
example : appliesTo_aa7ebbb6ff91_28 false true false = false := by decide
example : appliesTo_aa7ebbb6ff91_28 true false false = false := by decide
example : appliesTo_aa7ebbb6ff91_28 true true true = false := by decide

end LocalLaw.Supplement

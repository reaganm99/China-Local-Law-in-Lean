import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山东省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e28e7cf315e9a
原文节选
第八条（节选）　开发企业是以营利为目的，从事房地产开发经营的公司或者其他企业法人。
房地产开发企业概念
-/
-- 限从事房地产开发经营的公司或其他企业法人。
def appliesTo_3bf4cc48da8f_8 (profitPurpose propertyDevelopment company otherCorporateEnterprise : Bool) : Bool :=
  profitPurpose && propertyDevelopment && (company || otherCorporateEnterprise)
theorem rule_3bf4cc48da8f_8 : appliesTo_3bf4cc48da8f_8 true true false true = true ∧ appliesTo_3bf4cc48da8f_8 false true false true = false := by decide
example : appliesTo_3bf4cc48da8f_8 true true false true = true := by decide
example : appliesTo_3bf4cc48da8f_8 true true true false = true := by decide
example : appliesTo_3bf4cc48da8f_8 false true false true = false := by decide
example : appliesTo_3bf4cc48da8f_8 true false false true = false := by decide
example : appliesTo_3bf4cc48da8f_8 true true false false = false := by decide

end LocalLaw.Supplement

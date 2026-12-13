import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十条（节选）　开发区土地收益中的省、市州、县级留成部分，除有专项规定用途外，重点用于开发区基础设施建设和土地开发整治。
土地收益重点用途
-/
-- 限开发区土地收益的省市州县级留成部分，排除专项规定用途。
def appliesTo_0a3fa4418af9_30 (retainedShare designatedPurpose zoneInfrastructure landDevelopment : Bool) : Bool :=
  retainedShare && !designatedPurpose && (zoneInfrastructure || landDevelopment)
theorem rule_0a3fa4418af9_30 : appliesTo_0a3fa4418af9_30 true false false true = true ∧ appliesTo_0a3fa4418af9_30 false false false true = false := by decide
example : appliesTo_0a3fa4418af9_30 true false false true = true := by decide
example : appliesTo_0a3fa4418af9_30 true false true false = true := by decide
example : appliesTo_0a3fa4418af9_30 false false false true = false := by decide
example : appliesTo_0a3fa4418af9_30 true true false true = false := by decide
example : appliesTo_0a3fa4418af9_30 true false false false = false := by decide

end LocalLaw.Supplement

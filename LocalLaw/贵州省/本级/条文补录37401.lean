import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第十七条（节选）　开发区的土地开发、基础设施及投资项目建设，按照开发区总体规划和控制性详细规划进行。
土地开发和项目建设规划要求
-/
-- 对原文所列开发区建设事项，核对两项规划的要求是否同时满足。
def zonePlan_0a3fa4418af9_17 (zoneProject masterPlan regulatoryPlan : Bool) : Bool :=
  zoneProject && masterPlan && regulatoryPlan
theorem rule_0a3fa4418af9_17 : zonePlan_0a3fa4418af9_17 true true true = true ∧ zonePlan_0a3fa4418af9_17 true true false = false := by decide
example : zonePlan_0a3fa4418af9_17 true true true = true := by decide
example : zonePlan_0a3fa4418af9_17 true true false = false := by decide
example : zonePlan_0a3fa4418af9_17 true false true = false := by decide

end LocalLaw.Supplement

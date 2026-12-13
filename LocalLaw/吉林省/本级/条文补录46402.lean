import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a5745a90b35
原文节选
第三十条（节选）　应当遵守国家有关病原微生物实验室生物安全管理的规定。
分项核对（国家管理规定适用）
-/
-- 仅核对本条前段列明的活动未遵守所引国家生物安全管理规定的分支，活动是否列入和合规事实须从外部确认。
def appliesTo_788e56ce49a4_30 (listedActivity meetsNationalRules : Bool) : Bool :=
  listedActivity && !meetsNationalRules
theorem rule_788e56ce49a4_30 (listedActivity meetsNationalRules : Bool) :
    appliesTo_788e56ce49a4_30 listedActivity meetsNationalRules = true ↔ listedActivity = true ∧ meetsNationalRules = false := by
  simp [appliesTo_788e56ce49a4_30]
example : appliesTo_788e56ce49a4_30 true false = true := by decide
example : appliesTo_788e56ce49a4_30 true true = false := by decide
example : appliesTo_788e56ce49a4_30 false true = false := by decide
example : appliesTo_788e56ce49a4_30 false false = false := by decide

end LocalLaw.Supplement

import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7207e8b0217
原文节选
第三十条（节选）　林业有害生物虽未达到发生统计指标，但种群密度处于上升趋势的，应当采取生物、人工、物理等措施进行预防。
未达统计指标时的预防义务
-/
-- 仅判断森林管理中两项外部统计事实同时满足时的预防义务，不推导技术措施。
def appliesTo_49e360636412_30 (belowOccurrenceThreshold populationRising : Bool) : Bool :=
  belowOccurrenceThreshold && populationRising
theorem rule_49e360636412_30 : appliesTo_49e360636412_30 true true = true ∧ appliesTo_49e360636412_30 false true = false := by decide
example : appliesTo_49e360636412_30 true true = true := by decide
example : appliesTo_49e360636412_30 false true = false := by decide
example : appliesTo_49e360636412_30 true false = false := by decide

end LocalLaw.Supplement

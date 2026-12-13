import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b74610a48
原文节选
第二十八条（节选）　土地监察人员在执行公务时，应有统一的执法标志，并出示行政执法证件。
土地监察人员执行公务要求
-/
-- 仅核对公务中统一标志和出示行政执法证件两项并行要求。
def appliesTo_f912aa76fab2_28 (onDuty uniformMark credentialShown : Bool) : Bool :=
  onDuty && uniformMark && credentialShown
theorem rule_f912aa76fab2_28 : appliesTo_f912aa76fab2_28 true true true = true ∧ appliesTo_f912aa76fab2_28 false true true = false := by decide
example : appliesTo_f912aa76fab2_28 true true true = true := by decide
example : appliesTo_f912aa76fab2_28 false true true = false := by decide
example : appliesTo_f912aa76fab2_28 true false true = false := by decide
example : appliesTo_f912aa76fab2_28 true true false = false := by decide

end LocalLaw.Supplement

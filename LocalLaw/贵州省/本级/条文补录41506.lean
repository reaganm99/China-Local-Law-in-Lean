import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第二十六条（节选）　各项绿化资金，除财政拨款外，均纳入预算外资金管理，专户储存，专项用于绿化事业。
绿化资金专户管理
-/
-- 排除财政拨款后核对预算外管理专户储存和专用三项要求。
def appliesTo_e9f8a6ff89a5_26 (greeningFunds fiscalAppropriation offBudget dedicatedAccount greeningOnly : Bool) : Bool :=
  greeningFunds && !fiscalAppropriation && offBudget && dedicatedAccount && greeningOnly
theorem rule_e9f8a6ff89a5_26 : appliesTo_e9f8a6ff89a5_26 true false true true true = true ∧ appliesTo_e9f8a6ff89a5_26 false false true true true = false := by decide
example : appliesTo_e9f8a6ff89a5_26 true false true true true = true := by decide
example : appliesTo_e9f8a6ff89a5_26 false false true true true = false := by decide
example : appliesTo_e9f8a6ff89a5_26 true true true true true = false := by decide
example : appliesTo_e9f8a6ff89a5_26 true false false true true = false := by decide
example : appliesTo_e9f8a6ff89a5_26 true false true false true = false := by decide
example : appliesTo_e9f8a6ff89a5_26 true false true true false = false := by decide

end LocalLaw.Supplement

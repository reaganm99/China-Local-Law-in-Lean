import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《湖北省实施《中华人民共和国城市房地产管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e0d524b6
原文节选
第十八条（节选）　房地产交易，应当由房地产价格评估机构进行价格评估（国家定价的除外）。
房地产交易的评估一般要求
-/
-- 核对必须由房地产价格评估机构评估的一般范围，国家定价的除外。
def appliesTo_fda55aeaff0f_18 (propertyTransaction statePriced : Bool) : Bool :=
  propertyTransaction && !statePriced
theorem rule_fda55aeaff0f_18 : appliesTo_fda55aeaff0f_18 true false = true ∧ appliesTo_fda55aeaff0f_18 false false = false := by decide
example : appliesTo_fda55aeaff0f_18 true false = true := by decide
example : appliesTo_fda55aeaff0f_18 false false = false := by decide
example : appliesTo_fda55aeaff0f_18 true true = false := by decide

end LocalLaw.Supplement

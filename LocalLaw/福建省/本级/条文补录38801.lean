import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第五十六条（节选）　项目审批部门对规避招标和不按照核准事项进行招标的违法行为实施监督，并受理相关投诉。
项目审批部门的监督事项
-/
-- 核对规避招标或不按核准事项招标的违法行为，相关投诉受理另核。
def appliesTo_e6718b0a6d5c_56 (avoidsTender deviatesFromApproval : Bool) : Bool :=
  avoidsTender || deviatesFromApproval
theorem rule_e6718b0a6d5c_56 : appliesTo_e6718b0a6d5c_56 false true = true ∧ appliesTo_e6718b0a6d5c_56 false false = false := by decide
example : appliesTo_e6718b0a6d5c_56 false true = true := by decide
example : appliesTo_e6718b0a6d5c_56 true false = true := by decide
example : appliesTo_e6718b0a6d5c_56 false false = false := by decide

end LocalLaw.Supplement

import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十条（节选）　平时开发利用人民防空工程和设备、设施，其收入用于防空建设的，享受国家和省的有关优惠政策。
平时开发利用收入优惠
-/
-- 适用国家和省有关优惠政策的条件，仅处理本条所列工程、设备和设施。
def appliesTo_1ad0fbf75278_20 (peacetimeUse incomeAppliedToCivilDefense : Bool) : Bool :=
  peacetimeUse && incomeAppliedToCivilDefense
theorem rule_1ad0fbf75278_20 : appliesTo_1ad0fbf75278_20 true true = true ∧ appliesTo_1ad0fbf75278_20 false true = false := by decide
example : appliesTo_1ad0fbf75278_20 true true = true := by decide
example : appliesTo_1ad0fbf75278_20 false true = false := by decide
example : appliesTo_1ad0fbf75278_20 true false = false := by decide

end LocalLaw.Supplement

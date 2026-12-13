import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《云南省实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d79019897eb1ea00522
原文节选
第三十二条（节选）　水利工程、集中式饮用水水源、公共供水企业、自来水厂等单位应当落实反恐怖主义安全防范措施，
分项核对（单位落实责任）
-/
-- 限原文列举范围内的单位，核对首句规定的落实义务缺项，具体措施另计。
def appliesTo_476f89d34f92_32 (coveredUnit fulfilledDuty : Bool) : Bool :=
  coveredUnit && !fulfilledDuty
theorem rule_476f89d34f92_32 (coveredUnit fulfilledDuty : Bool) :
    appliesTo_476f89d34f92_32 coveredUnit fulfilledDuty = true ↔ coveredUnit = true ∧ fulfilledDuty = false := by
  simp [appliesTo_476f89d34f92_32]
example : appliesTo_476f89d34f92_32 true false = true := by decide
example : appliesTo_476f89d34f92_32 true true = false := by decide
example : appliesTo_476f89d34f92_32 false true = false := by decide
example : appliesTo_476f89d34f92_32 false false = false := by decide

end LocalLaw.Supplement

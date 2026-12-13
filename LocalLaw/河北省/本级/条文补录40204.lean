import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第三十五条（节选）　经消防安全检查合格投入使用、营业的公众聚集场所，变更场所名称、地址、消防安全责任人、使用性质的或者扩建、改建、装修的，应当重新申请消防安全检查。
公众聚集场所重新申请条件
-/
-- 限已通过检查投入使用或营业的公众聚集场所，命中任一变化即须重新申请。
def appliesTo_7f6d626aee9b_35 (previouslyApprovedAndOpen nameChanged addressChanged responsibleChanged useChanged expanded remodeled decorated : Bool) : Bool :=
  previouslyApprovedAndOpen && (nameChanged || addressChanged || responsibleChanged || useChanged || expanded || remodeled || decorated)
theorem rule_7f6d626aee9b_35 : appliesTo_7f6d626aee9b_35 true false false false false false false true = true ∧ appliesTo_7f6d626aee9b_35 false false false false false false false true = false := by decide
example : appliesTo_7f6d626aee9b_35 true false false false false false false true = true := by decide
example : appliesTo_7f6d626aee9b_35 true false false false false false true false = true := by decide
example : appliesTo_7f6d626aee9b_35 true false false false false true false false = true := by decide
example : appliesTo_7f6d626aee9b_35 true false false false true false false false = true := by decide
example : appliesTo_7f6d626aee9b_35 true false false true false false false false = true := by decide
example : appliesTo_7f6d626aee9b_35 true false true false false false false false = true := by decide
example : appliesTo_7f6d626aee9b_35 true true false false false false false false = true := by decide
example : appliesTo_7f6d626aee9b_35 false false false false false false false true = false := by decide
example : appliesTo_7f6d626aee9b_35 true false false false false false false false = false := by decide

end LocalLaw.Supplement

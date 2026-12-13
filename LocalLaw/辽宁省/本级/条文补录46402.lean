import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第十九条（节选）　矿山企业使用的下列设备、器材和防护用品，必须符合国家安全标准或者行业安全标准：
分项核对（矿山企业用品标准）
-/
-- 矿山企业使用的物品是否列入本条由外部认定，仅译国家或行业安全标准二选一的合规要求。
def appliesTo_8b7aaf407bf8_19 (listedItem nationalStandard industryStandard : Bool) : Bool :=
  listedItem && (nationalStandard || industryStandard)
theorem rule_8b7aaf407bf8_19 (listedItem nationalStandard industryStandard : Bool) :
    appliesTo_8b7aaf407bf8_19 listedItem nationalStandard industryStandard = true ↔ listedItem = true ∧ (nationalStandard = true ∨ industryStandard = true) := by
  simp [appliesTo_8b7aaf407bf8_19]
example : appliesTo_8b7aaf407bf8_19 true true true = true := by decide
example : appliesTo_8b7aaf407bf8_19 true true false = true := by decide
example : appliesTo_8b7aaf407bf8_19 true false true = true := by decide
example : appliesTo_8b7aaf407bf8_19 true false false = false := by decide
example : appliesTo_8b7aaf407bf8_19 false true true = false := by decide
example : appliesTo_8b7aaf407bf8_19 false true false = false := by decide
example : appliesTo_8b7aaf407bf8_19 false false true = false := by decide
example : appliesTo_8b7aaf407bf8_19 false false false = false := by decide

end LocalLaw.Supplement

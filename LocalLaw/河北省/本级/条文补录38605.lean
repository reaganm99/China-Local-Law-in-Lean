import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《河北省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877441d3535
原文节选
第三十六条（节选）　本规定所称"上级"是指省及辖有自治县的市。
上级的地方定义
-/
-- 市须辖有自治县，省单独满足。
def appliesTo_5756c71ddf44_36 (province city administersAutonomousCounty : Bool) : Bool :=
  province || (city && administersAutonomousCounty)
theorem rule_5756c71ddf44_36 : appliesTo_5756c71ddf44_36 false true true = true ∧ appliesTo_5756c71ddf44_36 false false false = false := by decide
example : appliesTo_5756c71ddf44_36 false true true = true := by decide
example : appliesTo_5756c71ddf44_36 true false false = true := by decide
example : appliesTo_5756c71ddf44_36 false false false = false := by decide
example : appliesTo_5756c71ddf44_36 false false true = false := by decide
example : appliesTo_5756c71ddf44_36 false true false = false := by decide

end LocalLaw.Supplement

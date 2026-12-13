import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十七条（节选）　汉字的规范书写行款为:横写由左至右，竖写由右至左。
书写行款的横竖方向
-/
-- 横写与竖写二选一，第二项真为左至右，假为右至左。
def appliesTo_9d43749ef6bb_17 (horizontal leftToRight : Bool) : Bool :=
  (horizontal && leftToRight) || (!horizontal && !leftToRight)
theorem rule_9d43749ef6bb_17 : appliesTo_9d43749ef6bb_17 false false = true ∧ appliesTo_9d43749ef6bb_17 true false = false := by decide
example : appliesTo_9d43749ef6bb_17 false false = true := by decide
example : appliesTo_9d43749ef6bb_17 true false = false := by decide
example : appliesTo_9d43749ef6bb_17 false true = false := by decide

end LocalLaw.Supplement

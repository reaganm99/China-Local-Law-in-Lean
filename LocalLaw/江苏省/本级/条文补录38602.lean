import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省发展高新技术条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc99cefc148c3
原文节选
第二条（节选）　本条例所称高新技术系高技术和知识含量高、技术先进的新技术的简称。高技术是指处于当代科学技术前沿，知识密集，技术密集，对经济和社会发展有重大影响，能较快转化成新兴产业或者能大幅度提高产业附加值的技术和技术群。
高技术分类的两条产业效果条件
-/
-- 只译高技术分支。重大影响须涉及经济和社会发展，产业转化和提高附加值为可选路径。
def appliesTo_84326c0042c0_2 (forefront knowledgeDense technologyDense majorImpact quickIndustryConversion largeAddedValueGain : Bool) : Bool :=
  forefront && knowledgeDense && technologyDense && majorImpact && (quickIndustryConversion || largeAddedValueGain)
theorem rule_84326c0042c0_2 : appliesTo_84326c0042c0_2 true true true true false true = true ∧ appliesTo_84326c0042c0_2 false true true true false true = false := by decide
example : appliesTo_84326c0042c0_2 true true true true false true = true := by decide
example : appliesTo_84326c0042c0_2 true true true true true false = true := by decide
example : appliesTo_84326c0042c0_2 false true true true false true = false := by decide
example : appliesTo_84326c0042c0_2 true false true true false true = false := by decide
example : appliesTo_84326c0042c0_2 true true false true false true = false := by decide
example : appliesTo_84326c0042c0_2 true true true false false true = false := by decide
example : appliesTo_84326c0042c0_2 true true true true false false = false := by decide

end LocalLaw.Supplement

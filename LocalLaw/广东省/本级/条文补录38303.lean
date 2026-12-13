import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十二条（节选）　因税收减免等政策造成民族自治地方财政减收的部分，在测算转移支付时作为因素给予照顾。
转移支付测算的政策性减收
-/
-- 仅核对减收作为测算照顾因素的条件，不核算实际转移额度。
def appliesTo_20b9e05bf9b0_12 (autonomousArea taxReliefOrSimilarPolicy revenueLossCaused : Bool) : Bool :=
  autonomousArea && taxReliefOrSimilarPolicy && revenueLossCaused
theorem rule_20b9e05bf9b0_12 : appliesTo_20b9e05bf9b0_12 true true true = true ∧ appliesTo_20b9e05bf9b0_12 false true true = false := by decide
example : appliesTo_20b9e05bf9b0_12 true true true = true := by decide
example : appliesTo_20b9e05bf9b0_12 false true true = false := by decide
example : appliesTo_20b9e05bf9b0_12 true false true = false := by decide
example : appliesTo_20b9e05bf9b0_12 true true false = false := by decide

end LocalLaw.Supplement

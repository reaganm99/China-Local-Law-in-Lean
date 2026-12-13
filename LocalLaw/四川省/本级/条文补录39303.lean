import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《四川省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873e92931d9
原文节选
第二十条（节选）　产品质量达不到规定标准，但仍有该类产品使用价值并符合安全卫生要求的，必须在产品或者其包装的明显部位标明"处理品"、"次品"或者"等外品"字样，方可以出厂或者销售。
处理品出厂销售的标识要求
-/
-- 出厂销售前须在产品或包装明显部位载有明列字样之一，只核对本条列明的标识分支。
def appliesTo_cbb4cd943c9c_20 (belowStandard usable meetsSafetyAndHygiene visible processed seconds offGrade : Bool) : Bool :=
  belowStandard && usable && meetsSafetyAndHygiene && visible && (processed || seconds || offGrade)
theorem rule_cbb4cd943c9c_20 : appliesTo_cbb4cd943c9c_20 true true true true false false true = true ∧ appliesTo_cbb4cd943c9c_20 false true true true false false true = false := by decide
example : appliesTo_cbb4cd943c9c_20 true true true true false false true = true := by decide
example : appliesTo_cbb4cd943c9c_20 true true true true false true false = true := by decide
example : appliesTo_cbb4cd943c9c_20 true true true true true false false = true := by decide
example : appliesTo_cbb4cd943c9c_20 false true true true false false true = false := by decide
example : appliesTo_cbb4cd943c9c_20 true false true true false false true = false := by decide
example : appliesTo_cbb4cd943c9c_20 true true false true false false true = false := by decide
example : appliesTo_cbb4cd943c9c_20 true true true false false false true = false := by decide
example : appliesTo_cbb4cd943c9c_20 true true true true false false false = false := by decide

end LocalLaw.Supplement

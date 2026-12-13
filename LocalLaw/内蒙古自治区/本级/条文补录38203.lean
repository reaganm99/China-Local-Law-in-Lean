import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三十三条（节选）　从事农牧业生产的拖拉机、联合收割机以及其他自走式农牧业机械，免征养路费。
农牧业机械免征养路费
-/
-- 限从事农牧业生产的明列机械，其他类型按原文自走式农牧业机械核实。
def appliesTo_f030eb92fbd2_33 (agriculturalProduction tractor combineHarvester otherSelfPropelled : Bool) : Bool :=
  agriculturalProduction && (tractor || combineHarvester || otherSelfPropelled)
theorem rule_f030eb92fbd2_33 : appliesTo_f030eb92fbd2_33 true false false true = true ∧ appliesTo_f030eb92fbd2_33 false false false true = false := by decide
example : appliesTo_f030eb92fbd2_33 true false false true = true := by decide
example : appliesTo_f030eb92fbd2_33 true false true false = true := by decide
example : appliesTo_f030eb92fbd2_33 true true false false = true := by decide
example : appliesTo_f030eb92fbd2_33 false false false true = false := by decide
example : appliesTo_f030eb92fbd2_33 true false false false = false := by decide

end LocalLaw.Supplement

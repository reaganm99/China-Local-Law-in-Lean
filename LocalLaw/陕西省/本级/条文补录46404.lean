import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《陕西省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433fd38357ca1
原文节选
第六十九条（节选）　医源性传播，是指由于医疗活动的开展而引起的某些传染病传播。
分项核对（医源性传播的法定关系）
-/
-- 只译定义首句限定的传播事件与医疗活动间因果关系，由外部给定相应事件类别和因果认定。
def appliesTo_cd25b39cb4e5_69 (coveredInfectiousSpread causedByMedicalActivity : Bool) : Bool :=
  coveredInfectiousSpread && causedByMedicalActivity
theorem rule_cd25b39cb4e5_69 (coveredInfectiousSpread causedByMedicalActivity : Bool) :
    appliesTo_cd25b39cb4e5_69 coveredInfectiousSpread causedByMedicalActivity = true ↔ coveredInfectiousSpread = true ∧ causedByMedicalActivity = true := by
  simp [appliesTo_cd25b39cb4e5_69]
example : appliesTo_cd25b39cb4e5_69 true true = true := by decide
example : appliesTo_cd25b39cb4e5_69 true false = false := by decide
example : appliesTo_cd25b39cb4e5_69 false true = false := by decide
example : appliesTo_cd25b39cb4e5_69 false false = false := by decide

end LocalLaw.Supplement

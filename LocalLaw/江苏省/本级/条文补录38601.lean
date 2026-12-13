import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c39577ba8
原文节选
第十五条（节选）　试用期包含在劳动合同期限内。劳动者在试用期内患病或者非因工负伤须停工治疗的，在规定的医疗期内，试用期中止。
劳动者试用期的中止
-/
-- 只判断试用期中止条件，医疗期由外部依法认定。
def appliesTo_8878110c6bcf_15 (probation illness nonWorkInjury mustStopForTreatment withinMedicalPeriod : Bool) : Bool :=
  probation && (illness || nonWorkInjury) && mustStopForTreatment && withinMedicalPeriod
theorem rule_8878110c6bcf_15 : appliesTo_8878110c6bcf_15 true false true true true = true ∧ appliesTo_8878110c6bcf_15 false false true true true = false := by decide
example : appliesTo_8878110c6bcf_15 true false true true true = true := by decide
example : appliesTo_8878110c6bcf_15 true true false true true = true := by decide
example : appliesTo_8878110c6bcf_15 false false true true true = false := by decide
example : appliesTo_8878110c6bcf_15 true false false true true = false := by decide
example : appliesTo_8878110c6bcf_15 true false true false true = false := by decide
example : appliesTo_8878110c6bcf_15 true false true true false = false := by decide

end LocalLaw.Supplement

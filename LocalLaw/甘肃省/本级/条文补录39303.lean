import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第十七条（节选）　技术合同登记机构对符合条件的技术合同予以登记，并出具技术合同登记证明；对不符合条件的不予登记，并说明理由。
技术合同登记与不登记的分支
-/
-- 同一机构就同一合同按是否符合条件，分别核对出具证明或说明理由。
def appliesTo_ee87960ac23f_17 (qualifies registered certificateIssued reasonGiven : Bool) : Bool :=
  (qualifies && registered && certificateIssued) || (!qualifies && !registered && reasonGiven)
theorem rule_ee87960ac23f_17 : appliesTo_ee87960ac23f_17 false false false true = true ∧ appliesTo_ee87960ac23f_17 true false false true = false := by decide
example : appliesTo_ee87960ac23f_17 false false false true = true := by decide
example : appliesTo_ee87960ac23f_17 true true true false = true := by decide
example : appliesTo_ee87960ac23f_17 true false false true = false := by decide
example : appliesTo_ee87960ac23f_17 false true false true = false := by decide
example : appliesTo_ee87960ac23f_17 true true false false = false := by decide
example : appliesTo_ee87960ac23f_17 false false false false = false := by decide

end LocalLaw.Supplement

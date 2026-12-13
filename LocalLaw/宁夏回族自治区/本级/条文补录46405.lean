import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十一条（节选）　预防接种异常反应，是指合格的疫苗在实施规范接种过程中或者实施规范接种后造成受种者机体组织器官、功能损害，相关各方均无过错的药品不良反应。
分项核对（异常反应定义）
-/
-- 依本条核对产品合格、规范接种中或之后、因果损害、各方无过错及药品不良反应，专业认定由外部给定。
def appliesTo_e7c441122edf_21 (qualifyingProduct duringOrAfterRegularVaccination causedInjury allWithoutFault adverseDrugReaction : Bool) : Bool :=
  qualifyingProduct && (duringOrAfterRegularVaccination && (causedInjury && (allWithoutFault && adverseDrugReaction)))
theorem rule_e7c441122edf_21 (qualifyingProduct duringOrAfterRegularVaccination causedInjury allWithoutFault adverseDrugReaction : Bool) :
    appliesTo_e7c441122edf_21 qualifyingProduct duringOrAfterRegularVaccination causedInjury allWithoutFault adverseDrugReaction = true ↔ qualifyingProduct = true ∧ (duringOrAfterRegularVaccination = true ∧ (causedInjury = true ∧ (allWithoutFault = true ∧ adverseDrugReaction = true))) := by
  simp [appliesTo_e7c441122edf_21]
example : appliesTo_e7c441122edf_21 true true true true true = true := by decide
example : appliesTo_e7c441122edf_21 true true true true false = false := by decide
example : appliesTo_e7c441122edf_21 true true true false true = false := by decide
example : appliesTo_e7c441122edf_21 true true true false false = false := by decide
example : appliesTo_e7c441122edf_21 true true false true true = false := by decide
example : appliesTo_e7c441122edf_21 true true false true false = false := by decide

end LocalLaw.Supplement

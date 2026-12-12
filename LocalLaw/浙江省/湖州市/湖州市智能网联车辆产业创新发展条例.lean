import Std

/- 《湖州市智能网联车辆产业创新发展条例》
湖州市人民代表大会常务委员会 · 索引公布日 2026-06-03，施行日 2026-07-01
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市智能网联车辆产业创新发展条例»

/- 原文
第十四条　科技、经济和信息化等部门应当推进重点实验室、概念验证中心、中试平台等创新平台建设，鼓励设立技术转移机构，促进智能网联车辆领域科技成果转化。
支持智能网联车辆领域国家、省重点研发计划项目科技成果在本市的产业化应用。
-/

/- 第二款的本市产业化应用。支持智能网联车辆领域国家或省重点研发计划项目科技成果在本市产业化应用 -/
def supportedIndustrialApplication
    (connectedVehicleField researchResult localUse nationalPlan provincialPlan : Bool) : Bool :=
  connectedVehicleField && researchResult && localUse && (nationalPlan || provincialPlan)

theorem localIndustrialApplication
    (connectedVehicleField researchResult localUse nationalPlan provincialPlan : Bool) :
    supportedIndustrialApplication connectedVehicleField researchResult localUse nationalPlan provincialPlan = true ↔
      connectedVehicleField = true ∧ researchResult = true ∧ localUse = true ∧
        (nationalPlan = true ∨ provincialPlan = true) := by
  simp [supportedIndustrialApplication, Bool.and_eq_true, Bool.or_eq_true, and_assoc]

example : supportedIndustrialApplication true true true false true = true := by decide
example : supportedIndustrialApplication true true false true false = false := by decide

/- 原文
第三十一条　市、区县人民政府及其有关部门应当对智能网联车辆产业的新技术、新产品、新业态、新模式实行包容审慎监管。
有关国家机关及其工作人员在智能网联车辆产业创新发展工作中出现失误或者偏差，但按照国家和省有关规定决策、组织实施，且勤勉尽责、未牟取私利的，不作负面评价，按照国家和省有关规定不予、免予追究责任或者从轻、减轻追究责任。
-/

/- 第二款的不作负面评价。有关机关及其工作人员在相关创新工作中出现失误或偏差，按国家和省有关规定决策并组织实施、勤勉尽责且未牟取私利的，不作负面评价 -/
def triggersNoAdverseEvaluation
    (coveredWork errorOrDeviation compliantDecision compliantImplementation diligent privateGain : Bool) : Bool :=
  coveredWork && errorOrDeviation && compliantDecision && compliantImplementation && diligent && !privateGain

theorem noAdverseEvaluation
    (coveredWork errorOrDeviation compliantDecision compliantImplementation diligent privateGain : Bool) :
    triggersNoAdverseEvaluation coveredWork errorOrDeviation compliantDecision compliantImplementation diligent privateGain = true ↔
      coveredWork = true ∧ errorOrDeviation = true ∧ compliantDecision = true ∧
      compliantImplementation = true ∧ diligent = true ∧ privateGain = false := by
  simp [triggersNoAdverseEvaluation, Bool.and_eq_true, and_assoc]

example : triggersNoAdverseEvaluation true true true true true false = true := by decide
example : triggersNoAdverseEvaluation true true true true true true = false := by decide

end LocalLaw.«浙江省».«湖州市».«湖州市智能网联车辆产业创新发展条例»

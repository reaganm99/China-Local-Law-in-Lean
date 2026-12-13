import Std

/- 《南昌市涉及国家安全事项建设项目管理条例》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612817ebab588b
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ebab588b
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市涉及国家安全事项建设项目管理条例»

/- 原文
第十三条　市国家安全机关在审查决定中提出设置安全技术防范设施要求的，建设单位应当将安全技术防范设施作为建设项目的组成部分，统一规划、设计和施工，所需费用纳入建设项目预算。
-/

/- 审查决定与建设单位责任。审查决定要求配置设施时，建设单位须统一纳入项目规划、设计、施工及预算。 -/
def reviewedProjectCompliance (reviewRequiresFacility plan design construction budget : Bool) : Bool :=
  !reviewRequiresFacility || (plan && design && construction && budget)
theorem reviewConditionIntegratedIntoProject (plan design construction budget : Bool) :
    reviewedProjectCompliance true plan design construction budget = true ↔
    plan = true ∧ design = true ∧ construction = true ∧ budget = true := by
  simp [reviewedProjectCompliance, Bool.and_eq_true, and_assoc]
example : reviewedProjectCompliance true true true true true = true := by decide
example : reviewedProjectCompliance true true true true false = false := by decide

/- 原文
第十五条　涉及国家安全事项建设项目投入使用后，建设单位或者使用单位应当保障安全技术防范设施正常运行，并按照市国家安全机关的要求建立维护国家安全责任制，支持、配合国家安全机关开展工作。
-/

/- 投入使用后的责任。投入使用后，责任单位须保障设施正常运行、建立责任制并支持配合主管机关工作。 -/
def projectPostUseCompliance (inUse operating responsibilitySystem cooperates : Bool) : Bool :=
  !inUse || (operating && responsibilitySystem && cooperates)
theorem postCommissioningResponsibilities (operating responsibilitySystem cooperates : Bool) :
    projectPostUseCompliance true operating responsibilitySystem cooperates = true ↔
    operating = true ∧ responsibilitySystem = true ∧ cooperates = true := by
  simp [projectPostUseCompliance, Bool.and_eq_true, and_assoc]
example : projectPostUseCompliance true true true true = true := by decide
example : projectPostUseCompliance true true false true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市涉及国家安全事项建设项目管理条例»

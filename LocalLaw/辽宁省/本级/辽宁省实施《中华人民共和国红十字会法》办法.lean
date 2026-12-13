import Std

/- 《辽宁省实施《中华人民共和国红十字会法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-05-29，施行日 2025-05-29
https://flk.npc.gov.cn/detail?id=ff808181971b89730197969600334d1c
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国红十字会法》办法»

/- 原文
第二条　县级以上按行政区域建立的地方各级红十字会是中国红十字会的地方组织，是从事人道主义工作的社会救助团体，在上级红十字会的指导下，协助本级人民政府开展与其职责有关的活动。
-/

/- 地方红十字会协助本级政府。检查依行政区域建立的县级以上地方红十字会在上级指导下协助开展职责相关活动的范围。 -/
def localAssistanceScope (countyOrAbove organizedByRegion guidedBySuperior
    sameLevelGovernment withinDuties : Bool) : Bool :=
  countyOrAbove && organizedByRegion && guidedBySuperior &&
    sameLevelGovernment && withinDuties

theorem article2_assistance_scope_iff (countyOrAbove organizedByRegion guidedBySuperior
    sameLevelGovernment withinDuties : Bool) :
    localAssistanceScope countyOrAbove organizedByRegion guidedBySuperior
      sameLevelGovernment withinDuties = true ↔
    countyOrAbove = true ∧ organizedByRegion = true ∧ guidedBySuperior = true ∧
      sameLevelGovernment = true ∧ withinDuties = true := by
  simp [localAssistanceScope, Bool.and_eq_true, and_assoc]

example : localAssistanceScope true true true true true = true := by decide
example : localAssistanceScope true true true false true = false := by decide

/- 原文
第五条　严格执行《中华人民共和国红十字标志使用办法》，禁止以任何形式冒用、滥用、篡改红十字标志和名称。
医疗机构以红十字会命名或者冠以红十字名称的，应当经省红十字会审批，并报中国红十字会总会备案，依法到同级卫生健康行政部门办理相关登记。
-/

/- 红十字名称审批备案与登记。仅表达冠名所涉省红十字会审批、总会备案及同级卫生健康行政部门相关登记。 -/
def namingProcedures (usesRedCrossName provincialApproval nationalFiling
    sameLevelRegistration : Bool) : Bool :=
  !usesRedCrossName || (provincialApproval && nationalFiling && sameLevelRegistration)

theorem article5_naming_procedures_iff (approved filed registered : Bool) :
    namingProcedures true approved filed registered = true ↔
      approved = true ∧ filed = true ∧ registered = true := by
  simp [namingProcedures, Bool.and_eq_true, and_assoc]

example : namingProcedures true true true true = true := by decide
example : namingProcedures true true false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国红十字会法》办法»

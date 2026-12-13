import Std

/- 《内蒙古自治区统计管理条例》
内蒙古自治区人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161285479ae13f6
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285479ae13f6
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区统计管理条例»

/- 原文
第七条　旗县级以上人民政府各部门、社会团体、企业事业组织，根据需要设置综合统计机构，不具备设置统计机构条件的单位，应当设综合统计人员，并指定统计负责人，负责组织领导和协调本单位、本部门以及管辖系统内所属单位的统计工作。在业务上接受所在地人民政府统计机构的指导。
-/

/- 不具备设置机构条件时的人员安排。条文所列单位不具备设置统计机构条件时，应设置综合统计人员并指定统计负责人。 -/
def satisfiesStatisticalStaffingFallback
    (canEstablishOffice hasGeneralStatisticalStaff designatedLead : Bool) : Bool :=
  canEstablishOffice || (hasGeneralStatisticalStaff && designatedLead)

theorem staffingFallbackRequiresBoth (hasGeneralStatisticalStaff designatedLead : Bool) :
    satisfiesStatisticalStaffingFallback false hasGeneralStatisticalStaff designatedLead = true ↔
      hasGeneralStatisticalStaff = true ∧ designatedLead = true := by
  simp [satisfiesStatisticalStaffingFallback]

example : satisfiesStatisticalStaffingFallback false true true = true := rfl
example : satisfiesStatisticalStaffingFallback false true false = false := rfl
example : satisfiesStatisticalStaffingFallback true false false = true := rfl

/- 原文
第十七条　各行政区域的国民经济、社会和科技发展基本情况的统计资料，由各级人民政府统计机关管理和提供；各主管部门和企业、事业组织的统计资料，由本部门、本单位统计机构或者统计人员管理和提供。
各主管部门上报属于国民经济、社会和科技发展的统计报表、资料，必须同时抄送同级人民政府统计机关。
-/

/- 各主管部门上报统计材料时的抄送。各主管部门上报属于国民经济、社会或科技发展的统计报表、资料，必须同时抄送同级人民政府统计机关。 -/
def concurrentCopyRequiredForDepartment
    (submitting economic social scientificTechnological : Bool) : Bool :=
  submitting && (economic || social || scientificTechnological)

theorem listedConcurrentCopyConditions
    (submitting economic social scientificTechnological : Bool) :
    concurrentCopyRequiredForDepartment submitting economic social scientificTechnological = true ↔
      submitting = true ∧ (economic = true ∨ social = true ∨ scientificTechnological = true) := by
  simp [concurrentCopyRequiredForDepartment, or_assoc]

example : concurrentCopyRequiredForDepartment true false true false = true := rfl
example : concurrentCopyRequiredForDepartment false true true true = false := rfl
example : concurrentCopyRequiredForDepartment true false false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区统计管理条例»

import Std

/- 《江苏省地下水管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2024-11-28，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
-/

namespace LocalLaw.«江苏省».«本级».«江苏省地下水管理条例»

/- 原文
第十四条　本省按照国家规定对地下水实行取水总量控制和水位控制。
省水行政主管部门应当会同自然资源、发展改革等主管部门，根据国家下达的地下水取水总量控制指标，制定本省县级以上行政区域的地下水取水总量控制指标和地下水水位控制指标，经省人民政府批准后实施，并报国务院水行政主管部门或者其授权的流域管理机构备案。
-/

/- 第二款的指标批准与备案。双指标先经省人民政府批准再实施，备案机关有两种法定路径 -/
def controlIndicatorsMeetApprovalAndFilingRequirements
    (approvedByProvinceBeforeImplementation filedWithNationalAuthority
    filedWithAuthorizedBasinAgency : Bool) : Bool :=
  approvedByProvinceBeforeImplementation &&
    (filedWithNationalAuthority || filedWithAuthorizedBasinAgency)

theorem filingCannotReplacePriorApproval (nationalFiling basinFiling : Bool) :
    controlIndicatorsMeetApprovalAndFilingRequirements false nationalFiling basinFiling =
      false := by rfl

example : controlIndicatorsMeetApprovalAndFilingRequirements true false true = true := by decide
example : controlIndicatorsMeetApprovalAndFilingRequirements true false false = false := by decide
example : controlIndicatorsMeetApprovalAndFilingRequirements false true false = false := by decide

/- 原文
第二十九条　省水行政主管部门应当会同自然资源等主管部门，统筹考虑国家公布的地下水超采区、地下水利用情况以及地质环境条件等因素，科学划定地下水禁止开采区、限制开采区，经省人民政府批准后公布，并报国务院水行政主管部门备案。
地下水禁止开采区、限制开采区划定后，确需调整的，应当按照原划定程序进行调整。
-/

/- 已划定区域确需调整时的程序。调整确有必要时，须依原划定程序履行会同、批准、公布及备案等要求 -/
def adjustmentMeetsDesignationRequirements (necessary jointDesignation
    relevantFactorsConsidered approvedBeforePublication published filed : Bool) : Bool :=
  necessary && jointDesignation && relevantFactorsConsidered &&
    approvedBeforePublication && published && filed

theorem adjustmentRequiresApprovalBeforePublication (necessary jointDesignation
    relevantFactorsConsidered published filed : Bool) :
    adjustmentMeetsDesignationRequirements necessary jointDesignation relevantFactorsConsidered
      false published filed = false := by
  cases necessary <;> cases jointDesignation <;> cases relevantFactorsConsidered <;>
    cases published <;> cases filed <;> decide

example : adjustmentMeetsDesignationRequirements true true true true true true = true := by decide
example : adjustmentMeetsDesignationRequirements true true true true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省地下水管理条例»

import Std

/- 《山西省黄河流域生态保护和高质量发展条例》
山西省人民代表大会常务委员会 · 索引公布日 2024-07-26，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019305e712a8589b
-/

namespace LocalLaw.«山西省».«本级».«山西省黄河流域生态保护和高质量发展条例»

/- 原文
第十六条　省人民政府、设区的市人民政府应当根据生态环境结构、功能、质量等区域特征，通过环境评价，在大气、水、土壤、生态、声等各生态环境要素管理分区的基础上，确定生态环境优先保护单元。
省人民政府、设区的市人民政府在生态环境质量改善压力大、资源能源消耗强度高、污染物排放集中、生态破坏严重、环境风险高的区域，通过科学识别，确定生态环境重点管控单元。
生态环境优先保护单元和生态环境重点管控单元以外的其他区域，实施一般管控，保持生态环境质量基本稳定。
-/

/- 生态环境分区。两类单元之外的区域实施一般管控 -/
def generalControlArea (priorityUnit keyUnit : Bool) : Bool :=
  !priorityUnit && !keyUnit

theorem keyUnitNotGeneral (priorityUnit : Bool) :
    generalControlArea priorityUnit true = false := by
  cases priorityUnit <;> rfl

example : generalControlArea false false = true := rfl
example : generalControlArea true false = false := rfl

/- 原文
第三十三条　省人民政府水行政主管部门会同有关部门，依照国务院水行政主管部门划定的黄河流域地下水超采区范围，编制地下水超采综合治理方案，经省人民政府批准后，依法报送备案。
-/

/- 地下水超采综合治理方案的报备程序。由省水行政主管部门会同有关部门，依照国务院水行政主管部门划定的范围编制方案，经省政府批准后报备案 -/
def overdraftPlanFilingConditions
    (jointlyPrepared followsNationalBoundary provincialApproval : Bool) : Bool :=
  provincialApproval && jointlyPrepared && followsNationalBoundary

theorem approvalRequiredForFiling
    (jointlyPrepared followsNationalBoundary : Bool) :
    overdraftPlanFilingConditions jointlyPrepared followsNationalBoundary false = false := rfl

example : overdraftPlanFilingConditions true true true = true := rfl
example : overdraftPlanFilingConditions true true false = false := rfl

end LocalLaw.«山西省».«本级».«山西省黄河流域生态保护和高质量发展条例»

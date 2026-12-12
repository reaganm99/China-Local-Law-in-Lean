import Std

/- 《新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2022-10-04，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff80818186024faf01861097c03f56ed
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法»

/- 原文
第十条　自治区人民政府应当在本级财政预算中安排中小企业发展专项资金。
州、市（地）、县（市、区）人民政府（行政公署）应当根据本地实际情况，在本级财政预算中安排中小企业发展专项资金，并向小型微型企业倾斜，为中小企业提供财政支持。
-/

/- 自治区和州、市（地）、县（市、区）本级专项资金安排。均须在本级财政预算中安排专项资金，条文还要求州、市（地）、县（市、区）的安排向小型微型企业倾斜 -/
inductive BudgetLevel where
  | autonomousRegion
  | prefectureCityOrCounty

def specialFundAllocationMet (level : BudgetLevel)
    (inOwnBudget prioritizesSmallAndMicro : Bool) : Bool :=
  match level with
  | .autonomousRegion => inOwnBudget
  | .prefectureCityOrCounty => inOwnBudget && prioritizesSmallAndMicro

theorem localAllocationRequiresSmallBusinessPriority (inOwnBudget : Bool) :
    specialFundAllocationMet .prefectureCityOrCounty inOwnBudget true = inOwnBudget ∧
    specialFundAllocationMet .prefectureCityOrCounty inOwnBudget false = false := by
  simp [specialFundAllocationMet]

example : specialFundAllocationMet .prefectureCityOrCounty true true = true := by decide
example : specialFundAllocationMet .prefectureCityOrCounty true false = false := by decide
example : specialFundAllocationMet .autonomousRegion false true = false := by decide

/- 原文
第十一条　中小企业发展专项资金的使用，由县级以上人民政府工业和信息化主管部门提出计划，同级财政部门及时安排，审计部门进行审计监督。
自治区中小企业发展专项资金具体管理办法由自治区财政部门会同自治区工业和信息化部门制定。
-/

/- 第一款专项资金使用的职责分工。县级以上工业和信息化主管部门提出计划，同级财政部门及时安排，审计部门进行审计监督 -/
def fundAdministrationMet (industryDepartmentProposed financeDepartmentActedOnTime
    auditDepartmentSupervised : Bool) : Bool :=
  industryDepartmentProposed && financeDepartmentActedOnTime && auditDepartmentSupervised

theorem fundPlanAndAllocationStillRequireAudit (auditDepartmentSupervised : Bool) :
    fundAdministrationMet true true auditDepartmentSupervised = true →
      auditDepartmentSupervised = true := by
  simp [fundAdministrationMet]

example : fundAdministrationMet true true true = true := by decide
example : fundAdministrationMet true true false = false := by decide
example : fundAdministrationMet true false true = false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区实施《中华人民共和国中小企业促进法》办法»

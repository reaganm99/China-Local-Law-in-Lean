import Std

/- 《太原市文物保护和管理办法》
太原市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612870b3b72ecc
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870b3b72ecc
-/

namespace LocalLaw.«山西省».«太原市».«太原市文物保护和管理办法»

/- 原文
第十条　全国重点文物保护单位由市文物主管部门委托专门机构负责管理。
经核定公布的省、市、县级文物保护单位，有使用人的，由文物主管部门委托使用人对文物进行保护；没有使用人的，由市或者县（市、区）文物主管部门委托专门机构、组织或者专人负责管理。
-/

/- 文物保护单位委托对象。全国重点单位由市主管部门委托专门机构，其他经核定公布的省市县级单位按有无使用人分流 -/
inductive Entrustment
  | citySpecialAgency
  | authorityToUser
  | cityOrCountyToAgencyOrganizationOrPerson
  deriving DecidableEq

def chooseEntrustment (nationalKey publishedLocal hasUser : Bool) : Option Entrustment :=
  if nationalKey then some .citySpecialAgency
  else if publishedLocal then
    if hasUser then some .authorityToUser
    else some .cityOrCountyToAgencyOrganizationOrPerson
  else none

theorem nationalKeepsSpecialAgency (publishedLocal : Bool) :
    chooseEntrustment true publishedLocal true = some .citySpecialAgency := rfl

example : chooseEntrustment false true true = some .authorityToUser := by decide
example : chooseEntrustment false true false ≠ some .authorityToUser := by decide
example : chooseEntrustment false false true = none := by decide

/- 原文
第二十四条　凡因进行基本建设和生产建设需要的考古调查、勘探、发掘，所需费用由建设单位列入建设工程预算。
-/

/- 工程预算中的考古费用。在因基本建设或生产建设而需要考古调查、勘探或发掘时，由建设单位将相关费用列入工程预算 -/
def archaeologyBudgetRequired
    (capitalConstruction productionConstruction survey exploration excavation : Bool) : Bool :=
  (capitalConstruction || productionConstruction) && (survey || exploration || excavation)

theorem budgetRequiresArchaeology (capitalConstruction productionConstruction : Bool) :
    archaeologyBudgetRequired capitalConstruction productionConstruction false false false = false := by
  simp [archaeologyBudgetRequired]

example : archaeologyBudgetRequired true false false true false = true := by decide
example : archaeologyBudgetRequired false false true false false = false := by decide
example : archaeologyBudgetRequired false true false false true = true := by decide

end LocalLaw.«山西省».«太原市».«太原市文物保护和管理办法»

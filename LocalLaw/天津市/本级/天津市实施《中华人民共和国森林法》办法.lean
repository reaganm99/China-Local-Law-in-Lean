import Std

/- 《天津市实施《中华人民共和国森林法》办法》
天津市人民代表大会常务委员会 · 索引公布日 2010-09-25，施行日 2010-09-25
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
-/

namespace LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国森林法》办法»

/- 原文
第二条　在本市行政区域内从事森林资源的培育种植、采伐利用、经营管理的，都必须遵守本办法。
-/

/- 适用范围。在天津市辖区从事列明的林业活动须遵守本办法 -/
inductive ForestActivity where
  | cultivation | harvesting | management | other
  deriving DecidableEq

def forestRulesApply (inCity : Bool) (activity : ForestActivity) : Bool :=
  inCity && decide (activity ≠ .other)

theorem forestManagementInCity : forestRulesApply true .management = true := by decide
example : forestRulesApply true .cultivation = true := by decide
example : forestRulesApply false .harvesting = false := by decide

/- 原文
第二十七条　市和区、县林业行政主管部门负责组织森林病虫害防治工作。
森林、林木经营单位或者个人，发现其经营管理的森林、林木可能发生或者已经发生病虫害，应当及时进行防治，并报告当地林业行政主管部门；发生严重森林病虫害时，当地人民政府应当采取措施，组织除治；发生危险性检疫病虫害时，经市人民政府批准，可以在发生疫情的地区设立临时性森林病虫害检疫检查站，防止疫情蔓延。
市林业行政主管部门负责规定森林植物的补充检疫对象，并负责对森林植物进行检疫。
-/

/- 组织和报告职责。市和区县林业主管部门组织工作，经营者发现可能或已发生的情形应及时向当地林业主管部门报告 -/
inductive ForestryAuthority where
  | city | districtOrCounty | other
  deriving DecidableEq

def organizesForestProtection (authority : ForestryAuthority) : Bool :=
  decide (authority ≠ .other)

def timelyLocalForestReport (managed possible occurred : Bool) : Bool :=
  managed && (possible || occurred)

def localGovernmentOrganizesResponse (seriousForestIncident : Bool) (localGovernment : Bool) : Bool :=
  seriousForestIncident && localGovernment

def approvesTemporaryQuarantineStation (cityGovernment : Bool) (dangerousQuarantineIncident : Bool) : Bool :=
  cityGovernment && dangerousQuarantineIncident

def handlesSupplementalQuarantineDesignation (authority : ForestryAuthority) : Bool :=
  decide (authority = .city)

theorem possibleIncidentRequiresReport : timelyLocalForestReport true true false = true := by decide
example : organizesForestProtection .districtOrCounty = true := by decide
example : timelyLocalForestReport false true true = false := by decide

/- 原文
第四十二条　森林火灾消防、森林病虫害防治、林业执法和森林资源的清查、保护管理所需经费，列入各级财政预算。
-/

/- 财政预算。所列林业公共事务经费纳入各级财政预算 -/
inductive ForestryExpense where
  | firefighting | pestControl | enforcement | inventory | resourceProtection | other
  deriving DecidableEq

def includedInFiscalBudgets (expense : ForestryExpense) : Bool :=
  decide (expense ≠ .other)

theorem inventoryExpenseBudgeted : includedInFiscalBudgets .inventory = true := by decide
example : includedInFiscalBudgets .enforcement = true := by decide
example : includedInFiscalBudgets .other = false := by decide

end LocalLaw.«天津市».«本级».«天津市实施《中华人民共和国森林法》办法»

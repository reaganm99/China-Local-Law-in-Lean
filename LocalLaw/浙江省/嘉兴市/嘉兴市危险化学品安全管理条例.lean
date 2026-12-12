import Std

/- 《嘉兴市危险化学品安全管理条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2022-04-02，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804efda436040a
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市危险化学品安全管理条例»

/- 原文
第二条　本市行政区域内危险化学品的生产、贮存、使用、经营、运输和废弃处置的安全管理，适用本条例。
危险化学品的具体范围，按照国务院应急管理部门会同有关部门确定、公布的目录执行。
-/

/- 行政区域适用范围。本市区域内属于条例所列事项的管理，按国务院应急管理部门会同有关部门确定并公布的目录判断对象是否属于范围 -/
def ordinanceApplies (withinCity coveredManagementMatter inOfficialCatalog : Bool) : Bool :=
  withinCity && coveredManagementMatter && inOfficialCatalog

theorem localCoveredMatterFollowsCatalog (inOfficialCatalog : Bool) :
    ordinanceApplies true true inOfficialCatalog = true ↔ inOfficialCatalog = true := by
  simp [ordinanceApplies]

example : ordinanceApplies true true true = true := rfl
example : ordinanceApplies false true true = false := rfl
example : ordinanceApplies true true false = false := rfl

/- 原文
第三条　市、县（市、区）人民政府，嘉兴经济技术开发区（国际商务区）、嘉兴港区管委会应当加强对危险化学品安全管理工作的领导，协调解决重大问题，并将所需经费纳入财政预算。
镇人民政府、街道办事处应当按照职责，加强对本区域内危险化学品安全状况的监督检查，协助人民政府有关部门依法履行危险化学品安全监督管理职责。
-/

/- 第一款所列机关的领导、协调和预算职责。市和县级人民政府及条例列明的两个管委会均有加强领导、协调解决重大问题和将所需经费纳入财政预算的职责 -/
inductive AdministrativeBody where
  | municipalGovernment | countyGovernment | developmentZoneCommittee | portZoneCommittee
  | townshipGovernment | subdistrictOffice
  deriving DecidableEq

def hasFirstParagraphDuties : AdministrativeBody → Bool
  | .municipalGovernment | .countyGovernment | .developmentZoneCommittee | .portZoneCommittee =>
    true
  | .townshipGovernment | .subdistrictOffice => false

def meetsFirstParagraphDuties (body : AdministrativeBody)
    (strengthensLeadership coordinatesMajorIssues budgetsFunds : Bool) : Bool :=
  !hasFirstParagraphDuties body ||
    (strengthensLeadership && coordinatesMajorIssues && budgetsFunds)

theorem budgetAuthorityMustDischargeAllThreeDuties (body : AdministrativeBody)
    (covered : hasFirstParagraphDuties body = true)
    (leadership coordination budget : Bool) :
    meetsFirstParagraphDuties body leadership coordination budget = true ↔
      leadership = true ∧ coordination = true ∧ budget = true := by
  simp [meetsFirstParagraphDuties, covered, and_assoc]

example : meetsFirstParagraphDuties .developmentZoneCommittee true true true = true := rfl
example : meetsFirstParagraphDuties .portZoneCommittee true true false = false := rfl
example : hasFirstParagraphDuties .townshipGovernment = false := rfl

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市危险化学品安全管理条例»

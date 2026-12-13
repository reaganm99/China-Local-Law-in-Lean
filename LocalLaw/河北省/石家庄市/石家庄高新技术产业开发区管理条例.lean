import Std

/- 《石家庄高新技术产业开发区管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2026-04-07，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄高新技术产业开发区管理条例»

/- 原文
第七条　管委会在其管理区域内行使市人民政府赋予的相关市级管理权限，并履行市人民政府明确的相当于县级的行政管理职能。
（一）贯彻执行国家、省、市有关法律、法规，依法制定和实施高新区的行政管理规定；
（二）依照市人民政府统一规划，制定并组织实施高新区科技、经济和社会发展等规划；
（三）依据有关法律、法规和政策，对高新区内的企事业单位进行指导、协调、监督和服务；
（四）负责高新区内基础设施、公用设施建设工程的规划建设与管理；
（五）负责高新区内行政事务和社会事业的管理工作；
（六）根据高质量发展需要，在权限范围内自行制定切实可行的区内政策；
（七）市人民政府授予的其他职权。
-/

/- 首款市级权限与县级职能。限于管委会管理区域，分别以市政府赋予权限和明确职能为依据 -/
def municipalPowerRoute (inRegion cityGranted : Bool) : Bool :=
  inRegion && cityGranted

def countyLevelFunctionRoute (inRegion citySpecified : Bool) : Bool :=
  inRegion && citySpecified

theorem outsideRegionBarsBothManagementRoutes (cityGranted citySpecified : Bool) :
    municipalPowerRoute false cityGranted = false ∧
    countyLevelFunctionRoute false citySpecified = false := by
  exact ⟨rfl, rfl⟩
example : municipalPowerRoute true true = true ∧
    countyLevelFunctionRoute true false = false := by decide
example : municipalPowerRoute false true = false ∧
    countyLevelFunctionRoute true true = true := by decide

/- 原文
第十三条　高新区财政实行独立核算，按照一级财政管理，独立编制预决算，并编入市本级政府预决算，报市人民代表大会审查批准，接受市人民代表大会及其常务委员会监督。
-/

/- 高新区财政预算和决算报审。独立编制的预决算还须编入市本级政府预决算，并报市人民代表大会审查批准 -/
def budgetReviewStepsMet (separatelyPrepared includedInCityBudget approvedByCityCongress : Bool) : Bool :=
  separatelyPrepared && includedInCityBudget && approvedByCityCongress

theorem separatePreparationAndApprovalDoNotReplaceCityInclusion :
    budgetReviewStepsMet true false true = false := by decide

example : budgetReviewStepsMet true true true = true := by decide
example : budgetReviewStepsMet true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄高新技术产业开发区管理条例»


/- 《石家庄高新技术产业开发区管理条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2026-04-07，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906f2fc14afc
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄高新技术产业开发区管理条例».Extra5

/- 原文
第五条　高新区重点发展人工智能、新一代通信、生物技术、化工新材料等产业，培育壮大新技术、新产品、新业态、新模式，推动数字产业化发展，推动物联网、大数据、人工智能、虚拟现实等技术应用，促进产业向智能化、高端化、绿色化发展。
-/

/- 数字产业化及明确列举的数字技术应用。推动数字产业化发展，推动物联网、大数据、人工智能、虚拟现实等技术应用 -/
inductive DigitalTechnology where
  | ai | nextGenerationCommunications | internetOfThings | bigData | virtualReality | other

def listedDigitalIndustryPriority : DigitalTechnology → Bool
  | .ai | .nextGenerationCommunications => true
  | _ => false

def listedDigitalApplication : DigitalTechnology → Bool
  | .internetOfThings | .bigData | .ai | .virtualReality => true
  | _ => false

theorem ai_is_both_industry_priority_and_application :
    listedDigitalIndustryPriority .ai = true ∧ listedDigitalApplication .ai = true := by decide

example : listedDigitalApplication .virtualReality = true := by decide
example : listedDigitalIndustryPriority .virtualReality = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄高新技术产业开发区管理条例».Extra5

import Std

/- 《运城市文明行为促进条例》
运城市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
-/

namespace LocalLaw.«山西省».«运城市».«运城市文明行为促进条例»

/- 原文
第二十一条　行政审批服务、公共资源交易、公用事业以及金融、邮政、电信、医院、交通、宾馆等行业应当将文明行为规范纳入服务标准和行业规范，发挥文明服务示范作用，提供优质高效服务。
-/

/- 所列行业的服务要求。检查是否纳入服务标准和行业规范、发挥示范作用并提供优质高效服务 -/
def serviceProviderMeetsCivilConductRequirements
    (inServiceStandards inIndustryRules demonstratesCivilService
     offersQualityEfficientService : Bool) : Bool :=
  inServiceStandards && inIndustryRules && demonstratesCivilService &&
    offersQualityEfficientService

theorem service_standards_do_not_replace_industry_rules
    (demonstrates provides : Bool) :
    serviceProviderMeetsCivilConductRequirements true false demonstrates provides = false := by
  simp [serviceProviderMeetsCivilConductRequirements]

example : serviceProviderMeetsCivilConductRequirements true true true true = true := by
  decide
example : serviceProviderMeetsCivilConductRequirements true true true false = false := by
  decide

/- 原文
第二十四条　家庭应当注重培育和传承优良家风家训，父母或者其他监护人应当以身作则，教育、引导未成年子女或者其他被监护人遵守文明行为规范。
-/

/- 家庭与监护人要求。在适用的家庭和监护关系中检查家风家训的培育传承、监护人示范和对被监护人的教育引导 -/
def familyConductRequirementsMet
    (cultivatesTraditions passesOnTraditions leadsByExample educatesAndGuides : Bool) : Bool :=
  cultivatesTraditions && passesOnTraditions && leadsByExample && educatesAndGuides

theorem guardian_education_alone_incomplete (cultivates passesOn : Bool) :
    familyConductRequirementsMet cultivates passesOn false true = false := by
  simp [familyConductRequirementsMet]

example : familyConductRequirementsMet true true true true = true := by decide
example : familyConductRequirementsMet true true true false = false := by decide

end LocalLaw.«山西省».«运城市».«运城市文明行为促进条例»

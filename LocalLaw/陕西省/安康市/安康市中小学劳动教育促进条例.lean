import Std

/- 《安康市中小学劳动教育促进条例》
安康市人民代表大会常务委员会 · 索引公布日 2025-06-10，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e92d05121fd9
-/

namespace LocalLaw.«陕西省».«安康市».«安康市中小学劳动教育促进条例»

/- 原文
第二十条　中小学校应当按照国家和省有关学校建设标准，加强劳动教育场所建设，充分利用劳动教室、实验室、实训室等校内场地设施，依托相关公共服务场所和劳动教育实践基地等社会资源，拓展劳动教育教学场所。
-/

/- 中小学校劳动教育场所。按国家与省有关建设标准加强场所建设，充分利用校内设施并依托社会资源拓展教学场所。 -/
def schoolLabourVenues (nationalStandards provincialStandards construction
    campusUse communityExpansion : Bool) : Bool :=
  nationalStandards && provincialStandards && construction && campusUse && communityExpansion

theorem communityExpansionRequired :
    schoolLabourVenues true true true true false = false := by decide

example : schoolLabourVenues true true true true true = true := by decide
example : schoolLabourVenues true false true true true = false := by decide

/- 原文
第二十七条　鼓励高等院校利用创新实验室、劳动教育实践基地等资源，建设劳动教育实践平台，为中小学校提供劳动教育支持。
-/

/- 高校劳动教育支持。将高校利用相关资源建设实践平台并支持中小学校列为鼓励事项。 -/
def encouragedUniversitySupport (university usesRelevantResources buildsPlatform
    supportsSchools : Bool) : Bool :=
  university && usesRelevantResources && buildsPlatform && supportsSchools

theorem platformAloneInsufficient :
    encouragedUniversitySupport true true true false = false := by decide

example : encouragedUniversitySupport true true true true = true := by decide
example : encouragedUniversitySupport false true true true = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市中小学劳动教育促进条例»

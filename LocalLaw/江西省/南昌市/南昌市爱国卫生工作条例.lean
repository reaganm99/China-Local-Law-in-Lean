import Std

/- 《南昌市爱国卫生工作条例》
南昌市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市爱国卫生工作条例»

/- 原文
第一条　为了加强爱国卫生工作，预防控制疾病，提升公众健康素养和健康水平，推进健康南昌建设，根据《中华人民共和国基本医疗卫生与健康促进法》、《中华人民共和国传染病防治法》、《江西省爱国卫生条例》等法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。列举加强爱国卫生工作、预防控制疾病、提升公众健康素养和健康水平及推进健康南昌建设的目标 -/
inductive Purpose where
  | publicHygiene | diseasePrevention | healthLiteracy | healthLevel | healthyNanchang | industrialDevelopment
  deriving DecidableEq

def listedPurpose (p : Purpose) : Bool :=
  [.publicHygiene, .diseasePrevention, .healthLiteracy, .healthLevel, Purpose.healthyNanchang].contains p

theorem healthLiteracyIsPurpose : listedPurpose .healthLiteracy = true := by decide
example : listedPurpose .healthyNanchang = true := by decide
example : listedPurpose .industrialDevelopment = false := by decide

/- 原文
第十七条　从事病媒生物防治作业的专业人员应当具备防止病媒生物传播疾病的知识，能够识别常见的病媒生物种类，掌握正确的病媒生物杀灭方法和安全防护方法，提供安全有效的服务。
实施病媒生物预防控制措施应当符合国家有关技术标准和操作规程，使用的药物、器械应当符合国家有关规定，保证用药安全合理，减少对人体健康和自然环境的影响。
-/

/- 专业服务和预防控制措施合规条件。归纳人员能力与服务要求，以及国家技术标准及操作规程、药械规定和减少影响等一般合规条件 -/
def measuresMeetRequirements (technicalStandards operatingRules drugsCompliant devicesCompliant
    safeReasonableUse minimizesHealthAndEnvironmentalImpact : Bool) : Bool :=
  technicalStandards && operatingRules && drugsCompliant && devicesCompliant &&
    safeReasonableUse && minimizesHealthAndEnvironmentalImpact

theorem standardsRequired (r d e s m : Bool) :
    measuresMeetRequirements false r d e s m = false := by rfl
example : measuresMeetRequirements true true true true true true = true := by decide
example : measuresMeetRequirements true true false true true true = false := by decide

def serviceRequirementsMet (preventiveKnowledge canRecognizeCommonTypes
    methodCompetence safetyCompetence safeEffectiveService : Bool) : Bool :=
  preventiveKnowledge && canRecognizeCommonTypes && methodCompetence &&
    safetyCompetence && safeEffectiveService

example : serviceRequirementsMet true true true true true = true := by decide
example : serviceRequirementsMet true true true false true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市爱国卫生工作条例»


/- 《南昌市爱国卫生工作条例》
南昌市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-04-03
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c4c154991779
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市爱国卫生工作条例».Extra39

/- 原文
第三十九条　本条例所称病媒生物，是指能够将病原体从人或者其他动物传染给人的生物，如老鼠、蚊子、苍蝇、蟑螂、臭虫等。
-/

/- 病媒生物的规制对象。能将病原体从人或其他动物传染给人的生物属本条范围 -/
def nanchangVectorDefinition (livingOrganism statutoryTransmissionToHumans humanSource animalSource : Bool) : Bool :=
  livingOrganism && statutoryTransmissionToHumans && (humanSource || animalSource)

theorem nanchangVectorDefinitionBoundary :
    nanchangVectorDefinition true true true true = true ∧ nanchangVectorDefinition true false true true = false := by decide

example : nanchangVectorDefinition true true true true = true := by decide
example : nanchangVectorDefinition true false true true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市爱国卫生工作条例».Extra39

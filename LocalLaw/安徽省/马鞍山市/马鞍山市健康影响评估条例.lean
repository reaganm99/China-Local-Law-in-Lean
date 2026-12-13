import Std

/- 《马鞍山市健康影响评估条例》
马鞍山市人民代表大会常务委员会 · 索引公布日 2026-08-05，施行日 2026-10-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a272f1635e3
-/

namespace LocalLaw.«安徽省».«马鞍山市».«马鞍山市健康影响评估条例»

/- 原文
第一条　为了落实健康优先发展战略，防范重大健康安全风险，提高公民健康水平，促进经济社会高质量发展，根据《中华人民共和国基本医疗卫生与健康促进法》和有关法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的中的健康优先与风险防范。落实健康优先发展战略，并防范重大健康安全风险。 -/
def coversHealthPriorityAndPrevention (prioritizesHealth addressesMajorHealthRisks : Bool) : Bool :=
  prioritizesHealth && addressesMajorHealthRisks

theorem coversHealthPriorityAndPreventionPositive : coversHealthPriorityAndPrevention true true = true := by decide

example : coversHealthPriorityAndPrevention true true = true := by decide
example : coversHealthPriorityAndPrevention true false = false := by decide

/- 原文
第八条　健康影响评估应当重点评估下列内容：
（一）公共卫生安全。可能导致人群传染病和感染性疾病的发生发展；可能加剧人群心脑血管疾病、癌症、慢性呼吸系统疾病、糖尿病等重大慢性病的发生发展；可能增加职业病危害、人群中毒和伤害发生的风险；可能增加其他突发公共卫生事件的风险。
（二）健康环境和生活。可能对人口高质量发展造成不利影响；可能对空气、饮用水、土壤、环境卫生等健康环境和食品安全造成不利影响；可能对人群健康生活方式、社会心理健康等造成不利影响。
（三）健康服务和保障。可能对卫生健康投入保障和医疗保险造成不利影响；可能对医疗卫生资源合理配置造成不利影响；可能对医疗卫生服务质量安全、公平性和可及性造成不利影响。
（四）法律、法规规定的其他内容。
-/

/- 健康环境评估中的空气项目。关注可能对空气环境造成的不利影响。 -/
def airImpactIsAssessmentPriority (concernsAirQuality mayAdverselyAffectAir : Bool) : Bool :=
  concernsAirQuality && mayAdverselyAffectAir

theorem airImpactIsAssessmentPriorityPositive : airImpactIsAssessmentPriority true true = true := by decide

example : airImpactIsAssessmentPriority true true = true := by decide
example : airImpactIsAssessmentPriority true false = false := by decide

/- 原文
第十七条　有关部门和单位、个人对健康影响评估过程中知悉的国家秘密、商业秘密、个人隐私和个人信息，应当依法予以保密。
-/

/- 评估过程中的个人信息保密。有关部门、单位和个人依法保密评估过程中知悉的个人信息。 -/
def requiresPersonalInformationConfidentiality (learnedDuringAssessment isPersonalInformation : Bool) : Bool :=
  learnedDuringAssessment && isPersonalInformation

theorem requiresPersonalInformationConfidentialityPositive : requiresPersonalInformationConfidentiality true true = true := by decide

example : requiresPersonalInformationConfidentiality true true = true := by decide
example : requiresPersonalInformationConfidentiality true false = false := by decide

end LocalLaw.«安徽省».«马鞍山市».«马鞍山市健康影响评估条例»

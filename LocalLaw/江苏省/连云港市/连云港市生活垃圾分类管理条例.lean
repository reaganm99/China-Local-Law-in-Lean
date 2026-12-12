import Std

/- 《连云港市生活垃圾分类管理条例》
连云港市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市生活垃圾分类管理条例»

/- 原文
第四条　本市生活垃圾分为以下四类：
（一）可回收物，是指适宜回收和可循环再利用的废弃物，包括废纸，废塑料，废金属，废玻璃，废旧纺织物，废弃电器电子产品，废纸塑铝复合包装等；
（二）有害垃圾，是指生活垃圾中的有毒有害物质，包括废电池，废荧光灯管，废温度计，废血压计，废药品及其包装物，废油漆、溶剂及其包装物，废杀虫剂、消毒剂及其包装物，废胶片及废相纸等；
（三）厨余垃圾，是指易腐烂的、含有机质的生活垃圾，包括家庭厨余垃圾、餐厨垃圾和其他厨余垃圾等；
（四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾之外的其他生活废弃物。
市人民政府应当研究制定生活垃圾分类指导目录和指南，明确和细化生活垃圾的具体分类，向全社会公布，指导居民正确分类投放生活垃圾。
市人民政府可以根据经济社会发展水平、生活垃圾特性和处理利用需要，对生活垃圾分类指导目录和指南进行调整。
-/

/- 市政府分类指导文件的制定和公布。市人民政府应制定生活垃圾分类指导目录和指南，明确和细化分类并向全社会公布 -/
def fulfillsClassificationGuidanceDuty
    (catalogueMade guideMade classificationSpecified publiclyReleased : Bool) : Bool :=
  catalogueMade && guideMade && classificationSpecified && publiclyReleased

theorem classificationGuidanceRequiresPublication (publiclyReleased : Bool) :
    fulfillsClassificationGuidanceDuty true true true publiclyReleased = publiclyReleased := by
  rfl

example : fulfillsClassificationGuidanceDuty true true true true = true := by decide
example : fulfillsClassificationGuidanceDuty true true true false = false := by decide

/- 原文
第七条　市、县（区）人民政府应当利用图书馆、公园、广场等公共教育活动场所，建设生活垃圾科普教育培训基地和生活垃圾分类宣教体验中心，配置模拟垃圾分类投放教学设施，培养公民生活垃圾分类投放意识和投放习惯。
-/

/- 市、县（区）政府生活垃圾分类教育设施职责。利用公共教育活动场所建设科普教育培训基地和宣教体验中心，并配置模拟分类投放教学设施 -/
def fulfillsWasteEducationFacilitiesDuty
    (usesPublicEducationVenues trainingBase experienceCenter teachingFacilities : Bool) : Bool :=
  usesPublicEducationVenues && trainingBase && experienceCenter && teachingFacilities

theorem wasteEducationRequiresTeachingFacilities (teachingFacilities : Bool) :
    fulfillsWasteEducationFacilitiesDuty true true true teachingFacilities = teachingFacilities := by
  rfl

example : fulfillsWasteEducationFacilitiesDuty true true true true = true := by decide
example : fulfillsWasteEducationFacilitiesDuty true true true false = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市生活垃圾分类管理条例»

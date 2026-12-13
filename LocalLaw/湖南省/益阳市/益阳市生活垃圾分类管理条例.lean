import Std

/- 《益阳市生活垃圾分类管理条例》
益阳市人民代表大会常务委员会 · 索引公布日 2022-10-11，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
-/

namespace LocalLaw.«湖南省».«益阳市».«益阳市生活垃圾分类管理条例»

/- 原文
第三条　生活垃圾分类管理遵循政府主导、全民参与、城乡统筹、因地制宜、示范引领、循序渐进的原则。
-/

/- 分类管理原则。生活垃圾分类管理遵循六项原则。 -/
def wasteManagementPrinciples (governmentLed universalParticipation urbanRuralCoordination localAdaptation demonstration gradualProgress : Bool) : Bool :=
  governmentLed && universalParticipation && urbanRuralCoordination && localAdaptation && demonstration && gradualProgress

theorem wasteManagementPrinciplesRequiresUrbanRuralCoordination (governmentLed universalParticipation urbanRuralCoordination localAdaptation demonstration gradualProgress : Bool)
    (h : wasteManagementPrinciples governmentLed universalParticipation urbanRuralCoordination localAdaptation demonstration gradualProgress = true) : urbanRuralCoordination = true := by
  cases urbanRuralCoordination <;> simp_all [wasteManagementPrinciples]

example : wasteManagementPrinciples true true true true true true = true := by decide
example : wasteManagementPrinciples true true false true true true = false := by decide

/- 原文
第九条　单位和个人应当自觉遵守生活垃圾减量与分类的规定，减少生活垃圾产生，进行分类投放，按照"谁产生、谁负责、谁付费"的原则，履行生活垃圾产生者义务，并有权对违反生活垃圾分类管理规定的行为进行劝阻、投诉和举报。
-/

/- 产生者义务。单位和个人应当减少生活垃圾产生、分类投放，并依产生者责任原则承担费用。 -/
def generatorObligations (reducesWaste sortsWaste paysAsGenerator : Bool) : Bool :=
  reducesWaste && sortsWaste && paysAsGenerator

theorem generatorObligationsRequiresSortsWaste (reducesWaste sortsWaste paysAsGenerator : Bool)
    (h : generatorObligations reducesWaste sortsWaste paysAsGenerator = true) : sortsWaste = true := by
  cases sortsWaste <;> simp_all [generatorObligations]

example : generatorObligations true true true = true := by decide
example : generatorObligations true false true = false := by decide

/- 原文
第十四条　本市生活垃圾分为以下四大基本类型：
（一）可回收物，是指适宜回收利用的生活垃圾，包括废纸、废塑料、废金属、废玻璃、废织物等；
（二）有害垃圾，是指《国家危险废物名录》中的家庭源危险废物，包括居民日常生活中产生的废荧光灯管、废温度计、废血压计、电子类危险废物、废药品、废杀虫剂和消毒剂及其容器、废油漆和溶剂及其容器、废矿物油及其容器、废胶片及废相纸、废镍镉电池、废氧化汞电池等；
（三）厨余垃圾，是指易腐烂、含有机质的生活垃圾，包括居民家庭日常生活过程中产生的食材废料、剩菜剩饭等家庭厨余垃圾，餐馆、酒店、食堂和食品生产经营者在食品加工、饮食服务、单位供餐等活动中产生的食物残渣、食品加工废料和废弃油脂等餐厨垃圾，以及农贸市场产生的果蔬菜皮等其他厨余垃圾；
（四）其他垃圾，是指除可回收物、有害垃圾、厨余垃圾外的生活垃圾。
除上述四大类外，废旧家具、家用电器等大件垃圾应当单独分类。
市、县（市、区）人民政府应当结合本地实际情况以及生活垃圾的产生特性、处理方式，按照有利于减量化、资源化和便于识别、便于分类投放的原则，组织制定生活垃圾分类指导目录和操作细则，并向社会公布。
-/

/- 分类指导目录和操作细则。市、县（市、区）人民政府组织制定分类指导目录和操作细则，并向社会公布。 -/
def classificationGuidance (catalogPrepared rulesPrepared publiclyReleased : Bool) : Bool :=
  catalogPrepared && rulesPrepared && publiclyReleased

theorem classificationGuidanceRequiresPubliclyReleased (catalogPrepared rulesPrepared publiclyReleased : Bool)
    (h : classificationGuidance catalogPrepared rulesPrepared publiclyReleased = true) : publiclyReleased = true := by
  cases publiclyReleased <;> simp_all [classificationGuidance]

example : classificationGuidance true true true = true := by decide
example : classificationGuidance true true false = false := by decide

end LocalLaw.«湖南省».«益阳市».«益阳市生活垃圾分类管理条例»

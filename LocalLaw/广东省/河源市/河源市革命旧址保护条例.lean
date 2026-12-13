import Std

/- 《河源市革命旧址保护条例》
河源市人民代表大会常务委员会 · 索引公布日 2020-12-21，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
-/

namespace LocalLaw.«广东省».«河源市».«河源市革命旧址保护条例»

/- 原文
第三条　本条例所称的革命旧址，是指见证近代以来中国人民长期革命斗争、特别是中国共产党领导的新民主主义革命与社会主义革命历程，反映革命文化的遗址、遗迹及纪念设施。主要包括：
（一）重要机构、重要会议旧址；
（二）重要人物故居、旧居、活动地或者墓地；
（三）重要事件和重大战斗遗址、遗迹；
（四）具有重要影响的烈士事迹发生地或者烈士墓地；
（五）近代以来兴建的涉及旧民主主义革命、新民主主义革命和社会主义革命的纪念碑（塔、堂）等纪念建（构）筑物。
-/

/- 革命旧址定义的共同条件。属于遗址、遗迹或纪念设施的对象须见证近代以来的革命斗争并反映革命文化。 -/
def revolutionarySiteDefinition (siteRemainsOrMemorial witnessesModernRevolution reflectsRevolutionaryCulture : Bool) : Bool :=
  siteRemainsOrMemorial && witnessesModernRevolution && reflectsRevolutionaryCulture

theorem revolutionarySiteDefinition_accepts : revolutionarySiteDefinition true true true = true := by decide

example : revolutionarySiteDefinition true true true = true := by decide
example : revolutionarySiteDefinition true true false = false := by decide

/- 原文
第三十一条　革命旧址及其保护范围内的消防设施、消防通道，应当按照消防技术标准设置。确因革命旧址的保护需要，无法按照标准和规范设置的，由市、县（区）人民政府消防救援机构会同同级有关部门制定相应的防火安全保障方案。
-/

/- 消防标准的旧址保护例外。确因旧址保护需要无法按标准规范设置时，由消防救援机构会同同级有关部门制定防火保障方案。 -/
def heritageFirePlanRequired (inSiteOrProtectedArea cannotMeetStandard preservationReason : Bool) : Bool :=
  inSiteOrProtectedArea && cannotMeetStandard && preservationReason

theorem heritageFirePlanRequired_accepts : heritageFirePlanRequired true true true = true := by decide

example : heritageFirePlanRequired true true true = true := by decide
example : heritageFirePlanRequired true true false = false := by decide

/- 原文
第三十二条　在革命旧址保护范围和建设控制地带应当严格控制新建、改建、扩建建筑物和构筑物以及进行爆破、钻探、挖掘等破坏景观、植被和改变地形地貌的作业。
因特殊情况需要进行相关工程建设的，第一类、第二类和第三类革命旧址依照有关法律法规的规定办理相关手续。属于第四类革命旧址的，应当事先征求县（区）文化行政主管部门的意见，确保革命旧址的安全。
-/

/- 第四类旧址的特殊工程建设程序。在保护范围或建设控制地带因特殊情况确需进行相关工程建设的，第四类应事先征求县区文化行政部门意见并确保安全。 -/
def fourthClassConstructionProcedure (controlledArea exceptionalProject fourthClass opinionFirst siteSafe : Bool) : Bool :=
  !(controlledArea && exceptionalProject && fourthClass) || (opinionFirst && siteSafe)

theorem fourthClassConstructionProcedure_accepts : fourthClassConstructionProcedure true true true true true = true := by decide

example : fourthClassConstructionProcedure true true true true true = true := by decide
example : fourthClassConstructionProcedure true true true false true = false := by decide

/- 原文
第四十四条　违反本条例第三十三条第一项规定，在革命旧址及其保护范围内建设污染革命旧址及其环境的设施的，或者对已有的污染革命旧址及其环境的设施未在规定的期限内完成治理的，由有关职能部门依照有关法律法规的规定给予处罚。
-/

/- 污染设施的处罚条件。在旧址及其保护范围内建设污染设施，或既有污染设施逾期未治理的，由有关职能部门依法处罚。 -/
def pollutingFacilityPenalty (inSiteOrProtectedArea newPollutingFacility existingPollutingFacility overdueNotRemediated : Bool) : Bool :=
  inSiteOrProtectedArea && (newPollutingFacility || (existingPollutingFacility && overdueNotRemediated))

theorem pollutingFacilityPenalty_accepts : pollutingFacilityPenalty true false true true = true := by decide

example : pollutingFacilityPenalty true false true true = true := by decide
example : pollutingFacilityPenalty true false true false = false := by decide

/- 原文
第四十五条　违反本条例第三十三条第二项规定，在革命旧址及其保护范围内存放易燃、易爆、易腐蚀等危及革命旧址安全的物品的，由公安机关依照有关法律法规的规定给予处罚。
-/

/- 危及旧址安全物品的处罚条件。在旧址及其保护范围内存放危及旧址安全的物品时，由公安机关依法处罚。 -/
def hazardousStoragePenalty (inSiteOrProtectedArea itemStored endangersSite : Bool) : Bool :=
  inSiteOrProtectedArea && itemStored && endangersSite

theorem hazardousStoragePenalty_accepts : hazardousStoragePenalty true true true = true := by decide

example : hazardousStoragePenalty true true true = true := by decide
example : hazardousStoragePenalty true true false = false := by decide

end LocalLaw.«广东省».«河源市».«河源市革命旧址保护条例»

import Std

/- 《天水市渭河流域生态保护条例》
天水市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
-/

namespace LocalLaw.«甘肃省».«天水市».«天水市渭河流域生态保护条例»

/- 原文
第三条　渭河流域生态保护和高质量发展，坚持党的领导，落实重在保护、要在治理的要求，加强污染防治，贯彻生态优先、绿色发展，量水而行、节水为重，因地制宜、分类施策，统筹谋划、协同推进的原则。
渭河流域实行政府主导与社会参与、流域管理与属地管理、统一管理与分级负责相结合的保护治理体制。
-/

/- 政府主导与社会参与的治理体制。流域实行政府主导与社会参与相结合的治理体制 -/
def governanceIncludesPublicParticipationRule (governmentLeadership publicParticipation : Bool) : Bool :=
  governmentLeadership && publicParticipation
theorem governanceIncludesPublicParticipation (governmentLeadership publicParticipation : Bool) : governanceIncludesPublicParticipationRule governmentLeadership publicParticipation = true → publicParticipation = true := by
  cases governmentLeadership <;> cases publicParticipation <;> decide
example : governanceIncludesPublicParticipationRule true true = true := by decide
example : governanceIncludesPublicParticipationRule true false = false := by decide

/- 原文
第十九条　市、县（区）人民政府应当严格落实国家岸线管控要求，按照管理权限组织划定河道管理范围，实施水域岸线分区管理和用途管制。
禁止在渭河干支流岸线管控范围内新建、扩建化工园区和化工项目。禁止在渭河干流岸线和重要支流岸线的管控范围内新建、改建、扩建尾矿库；但是以提升安全水平、生态环境保护水平为目的的改建除外。严格控制渭河流域以人工湖、人工湿地等形式新建人造水景观。
-/

/- 化工园区及项目的岸线管控。渭河干支流岸线管控范围内禁止新建或扩建化工园区及项目；输入中的新扩建限于上述项目 -/
def chemicalProjectBanRequiresConstructionRule (withinControlledShoreline chemicalConstructionOrExpansion : Bool) : Bool :=
  withinControlledShoreline && chemicalConstructionOrExpansion
theorem chemicalProjectBanRequiresConstruction (withinControlledShoreline chemicalConstructionOrExpansion : Bool) : chemicalProjectBanRequiresConstructionRule withinControlledShoreline chemicalConstructionOrExpansion = true → chemicalConstructionOrExpansion = true := by
  cases withinControlledShoreline <;> cases chemicalConstructionOrExpansion <;> decide
example : chemicalProjectBanRequiresConstructionRule true true = true := by decide
example : chemicalProjectBanRequiresConstructionRule true false = false := by decide

/- 原文
第二十三条　市、县（区）人民政府及其有关部门应当培育稳定、健康的森林、草原、湿地生态系统，定期开展林草、湿地资源调查监测，依法做好森林草原防火、有害生物监测预警与防治、野生动物疫源疫病监测防控，健全自然保护地、水源涵养地等各类生态保护功能区安全屏障体系，提升生态保护能力，保持森林、草原、湿地生态系统结构完整和功能稳定。
禁止乱砍滥伐、毁坏林木以及其他方式破坏植被。
-/

/- 植被破坏禁令的列举情形。禁止乱砍滥伐和毁坏林木，本模型覆盖两项列举情形 -/
def illegalLoggingSatisfiesExpressBanRule (illegalLogging treeDestruction : Bool) : Bool :=
  illegalLogging || treeDestruction
theorem illegalLoggingSatisfiesExpressBan (illegalLogging treeDestruction : Bool) : illegalLogging = true → illegalLoggingSatisfiesExpressBanRule illegalLogging treeDestruction = true := by
  cases illegalLogging <;> cases treeDestruction <;> decide
example : illegalLoggingSatisfiesExpressBanRule true false = true := by decide
example : illegalLoggingSatisfiesExpressBanRule false false = false := by decide

/- 原文
第四十五条　市、县（区）人民政府应当定期组织开展大气、水体、土壤和生物中有毒有害化学物质及放射性调查监测，组织开展环境风险评估与管控。加强重点行业重金属污染防控，在环境污染高风险领域依法建立实施环境污染强制责任保险制度，并采取风险防范和整治措施，维护生态环境安全。
-/

/- 环境风险治理的行政环节。市、县区政府组织开展环境风险评估与管控 -/
def riskAssessmentAccompaniedByControlRule (riskAssessed riskControlled : Bool) : Bool :=
  riskAssessed && riskControlled
theorem riskAssessmentAccompaniedByControl (riskAssessed riskControlled : Bool) : riskAssessmentAccompaniedByControlRule riskAssessed riskControlled = true → riskControlled = true := by
  cases riskAssessed <;> cases riskControlled <;> decide
example : riskAssessmentAccompaniedByControlRule true true = true := by decide
example : riskAssessmentAccompaniedByControlRule true false = false := by decide

/- 原文
第四十六条　市、县（区）人民政府应当在渭河流域生态环境受到污染或者可能受到污染、发生或者可能发生影响公众健康和环境安全紧急情况时，启动应急预案，依法及时公布预警信息，必要时可以责令有关企业落实限产、停产等应急响应，并采取相关治理措施，预防、控制和减少环境污染。
-/

/- 应急预案的两类启动条件。流域生态环境已受或可能受污染，或发生或可能发生相关紧急情况时，应启动预案 -/
def pollutionRiskTriggersEmergencyPlanRule (pollutionActualOrPossible qualifyingEmergencyActualOrPossible : Bool) : Bool :=
  pollutionActualOrPossible || qualifyingEmergencyActualOrPossible
theorem pollutionRiskTriggersEmergencyPlan (pollutionActualOrPossible qualifyingEmergencyActualOrPossible : Bool) : pollutionActualOrPossible = true → pollutionRiskTriggersEmergencyPlanRule pollutionActualOrPossible qualifyingEmergencyActualOrPossible = true := by
  cases pollutionActualOrPossible <;> cases qualifyingEmergencyActualOrPossible <;> decide
example : pollutionRiskTriggersEmergencyPlanRule true false = true := by decide
example : pollutionRiskTriggersEmergencyPlanRule false false = false := by decide

/- 原文
第五十二条　市、县（区）人民政府应当加强渭河流域农业面源污染防治，发展绿色生态农业，加大科技投入，推广使用安全、高效、低毒和低残留农药、有机肥以及生物可降解或者易回收农用薄膜，减少化肥和化学农药的施用，科学处置农用薄膜、肥料农药包装、农作物秸秆等农业废弃物，推进农业废弃物综合利用和无害化处理。
-/

/- 农业废弃物处置推进事项。市、县区政府推进农业废弃物综合利用和无害化处理 -/
def wasteProgramIncludesHarmlessTreatmentRule (promotesReuse promotesHarmlessTreatment : Bool) : Bool :=
  promotesReuse && promotesHarmlessTreatment
theorem wasteProgramIncludesHarmlessTreatment (promotesReuse promotesHarmlessTreatment : Bool) : wasteProgramIncludesHarmlessTreatmentRule promotesReuse promotesHarmlessTreatment = true → promotesHarmlessTreatment = true := by
  cases promotesReuse <;> cases promotesHarmlessTreatment <;> decide
example : wasteProgramIncludesHarmlessTreatmentRule true true = true := by decide
example : wasteProgramIncludesHarmlessTreatmentRule true false = false := by decide

/- 原文
第五十八条　市、县（区）人民政府应当依托渭河流域各类工业园区，加强产业融合发展，推进新型工业化建设和老工业基地产业转型升级，引导企业实施清洁化改造，完善绿色制造体系，发展新材料、新能源、生物医药、人工智能、数字经济等战略性新兴产业，推动工业产业高端化、智能化、绿色化发展。
-/

/- 工业绿色转型行政工作。市、县区政府引导企业清洁化改造，完善绿色制造体系 -/
def greenTransitionIncludesManufacturingSystemRule (guidesCleanerRetrofits improvesGreenManufacturing : Bool) : Bool :=
  guidesCleanerRetrofits && improvesGreenManufacturing
theorem greenTransitionIncludesManufacturingSystem (guidesCleanerRetrofits improvesGreenManufacturing : Bool) : greenTransitionIncludesManufacturingSystemRule guidesCleanerRetrofits improvesGreenManufacturing = true → improvesGreenManufacturing = true := by
  cases guidesCleanerRetrofits <;> cases improvesGreenManufacturing <;> decide
example : greenTransitionIncludesManufacturingSystemRule true true = true := by decide
example : greenTransitionIncludesManufacturingSystemRule true false = false := by decide

end LocalLaw.«甘肃省».«天水市».«天水市渭河流域生态保护条例»

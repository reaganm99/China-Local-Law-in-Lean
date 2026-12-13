import Std

/- 《德阳市优化营商环境条例》
德阳市人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
-/

namespace LocalLaw.«四川省».«德阳市».«德阳市优化营商环境条例»

/- 原文
第八条　本市有关国家机关依托智慧城市建设，推动优化营商环境工作数字化、智慧化转型，运用人工智能、大数据、区块链、移动互联网等现代信息技术手段，促进生产要素自由流动、政务服务流程再造、监管执法模式创新、共享协作效率提高。
-/

/- 数字化和智慧化转型。市有关国家机关依托智慧城市建设，利用现代信息技术推动优化营商环境工作转型，并促进要素流动、流程再造、执法模式创新与共享协作增效。 -/
def rule8 (smartCity modernIT transformation factorMobility serviceRedesign enforcementInnovation collaborationEfficiency : Bool) : Bool :=
  smartCity && modernIT && transformation && factorMobility && serviceRedesign && enforcementInnovation && collaborationEfficiency

theorem transformationIncludesCollaboration : rule8 true true true true true true true = true ∧ rule8 true true true true true true false = false := by decide

example : rule8 true true true true true true true = true := by decide
example : rule8 true true true true true true false = false := by decide

/- 原文
第十七条　本市执行国家统一的市场主体登记制度。市场主体登记机关应当会同公安、住房和城乡建设、税务、人力资源和社会保障、政务服务等部门，持续加强企业开办“一件事一次办”协同效能，推行企业开办“零成本·小时办”服务规范，全面推进全程电子化登记，实现企业开办服务标准化、规范化。
市和区（市、县）人民政府及其有关部门应当深化住所与经营场所登记改革，推进一照多址、一址多照，切实提高市场主体住所和经营场所登记便利化程度。
-/

/- 企业开办及住所和经营场所登记。市场主体登记执行国家统一制度，各部门协作提升一件事一次办，实行零成本小时办和全程电子化。市和区（市、县）有关机关推进一照多址和一址多照。 -/
def rule17 (nationalSystem coordination zeroCostHour electronic standardized oneLicenseManyAddresses oneAddressManyLicenses : Bool) : Bool :=
  nationalSystem && coordination && zeroCostHour && electronic && standardized && oneLicenseManyAddresses && oneAddressManyLicenses

theorem bothRegistrationReformsRequired : rule17 true true true true true true true = true ∧ rule17 true true true true true true false = false := by decide

example : rule17 true true true true true true true = true := by decide
example : rule17 true true true true true true false = false := by decide

/- 原文
第三十七条　市和区（市、县）人民政府及其有关部门应当按照鼓励创新的原则，对新技术、新产业、新业态、新模式等实行包容审慎监管，针对其性质、特点分类制定和实行相应的监管规则和标准，预留发展空间，引导其健康、规范、有序发展，对市场主体行为不得简单予以禁止或者不予监管。
-/

/- 对新形态的包容审慎监管。对新技术、新产业、新业态、新模式按性质特点分类制定和实行监管规则标准，预留发展空间并引导规范发展，禁止简单禁止或不予监管。 -/
def rule37 (classifiedStandards enforcedStandards developmentSpace developmentGuidance simpleBan noOversight : Bool) : Bool :=
  classifiedStandards && enforcedStandards && developmentSpace && developmentGuidance && !simpleBan && !noOversight

theorem simpleBanFailsEvenWithStandards : rule37 true true true true false false = true ∧ rule37 true true true true true false = false := by decide

example : rule37 true true true true false false = true := by decide
example : rule37 true true true true true false = false := by decide

/- 原文
第三十九条　本市实行以信用为基础的分级分类监管制度。
市和区（市、县）人民政府及其有关部门应当依托公共信用信息评价结果，依法建立信用评价（评级）及信用分级分类监管制度和风险监测预警机制，制定本行业、本领域信用分级分类监管标准，编制监管事项目录清单并实行动态管理，推动健全跨部门协同监管和信用奖惩机制。
-/

/- 信用分级分类监管制度。公共信用评价结果支撑依法建立信用评级、分类监管和风险监测预警，形成领域标准和动态清单，推动部门协同及信用奖惩。 -/
def rule39 (publicEvaluation lawfulRating tieredOversight riskWarning sectorStandards dynamicDirectory jointOversight incentivesAndSanctions : Bool) : Bool :=
  publicEvaluation && lawfulRating && tieredOversight && riskWarning && sectorStandards && dynamicDirectory && jointOversight && incentivesAndSanctions

theorem staticDirectoryMissesRequirement : rule39 true true true true true true true true = true ∧ rule39 true true true true true false true true = false := by decide

example : rule39 true true true true true true true true = true := by decide
example : rule39 true true true true true false true true = false := by decide

/- 原文
第四十五条　本市与成都市、眉山市、资阳市共同建设统一开放的区域市场环境：
（一）推进一体化市场主体登记绿色通道常态化运行，实行市场主体异地登记注册；
（二）推进人力资源协同发展示范区建设，联通人力资源服务平台，推行人才资质互认共享；
（三）在规定融资引导措施范围内，共同促进区域内市场主体融资便利化，鼓励金融机构加强跨区域合作，创新开发适应同城化发展需求的金融产品；
（四）加强科技创新合作，促进创新政策协同、创新资源共享、创新成果转化，鼓励市场主体、高等院校、科研院所、社会组织、个人等创新主体加强合作；
（五）推动数据资源共享专区建设，实现政务服务、公共服务、社会治理、空间地理等领域信息同城化，促进区域协同发展；
（六）推进跨区域信用信息互联共享、信用报告结果异地互认，建立跨区域守信联合激励和失信联合惩戒机制；
（七）支持行业协会商会沟通交流互认。
-/

/- 成德眉资区域市场协作。四市建设统一开放的区域市场，所列方向包括市场主体异地登记、人才资质互认、融资便利、创新协作、数据资源共享、跨域信用协同及行业协会商会交流互认。 -/
def rule45 (remoteRegistration talentRecognition financingWithinGuidance innovation dataSharing creditCooperation associationRecognition : Bool) : Bool :=
  remoteRegistration && talentRecognition && financingWithinGuidance && innovation && dataSharing && creditCooperation && associationRecognition

theorem crossRegionCreditPartOfMarketAgenda : rule45 true true true true true true true = true ∧ rule45 true true true true true false true = false := by decide

example : rule45 true true true true true true true = true := by decide
example : rule45 true true true true true false true = false := by decide

/- 原文
第四十六条　本市与成都市、眉山市、资阳市共同建设高效便捷的区域政务环境：
（一）制定通办事项清单，逐步扩大跨区域通办政务服务事项范围，依托四川省一体化政务服务平台协同完善通办服务专区，推行联网通办和集成服务，实现无差别受理、同标准办理；
（二）推进数据资源共享平台建设、政务服务信息系统整合对接和政务服务结果联网互认；
（三）开展政务服务热线协同联动，全天候受理和快速处理反馈市场主体诉求。
-/

/- 成德眉资跨区域政务协作。四市制定通办清单，依托省平台实现无差别受理和同标准办理，推进系统对接和结果互认，并联动热线全天候受理和快速反馈。 -/
def rule46 (serviceList provincialPlatform equalAcceptance sameStandard systemIntegration resultRecognition hotlineCoordination allHours quickFeedback : Bool) : Bool :=
  serviceList && provincialPlatform && equalAcceptance && sameStandard && systemIntegration && resultRecognition && hotlineCoordination && allHours && quickFeedback

theorem hotlineMustBeAvailableAroundClock : rule46 true true true true true true true true true = true ∧ rule46 true true true true true true true false true = false := by decide

example : rule46 true true true true true true true true true = true := by decide
example : rule46 true true true true true true true false true = false := by decide

/- 原文
第四十七条　本市与成都市、眉山市、资阳市共同建设公平公正的区域法治环境：
（一）在制定与市场主体生产经营活动密切相关的地方性法规、规章、规范性文件过程中，加强沟通协作；
（二）加强监管执法协同，统一监管规则标准，开展联动执法，推动监管执法信息公开共享；
（三）推进反不正当竞争执法协作、案件移送和信息共享；
（四）推进跨区域知识产权公共服务平台建设，加强知识产权保护；
（五）开展优化区域营商环境情况的人大监督、社会监督、媒体监督等工作。
-/

/- 成德眉资区域法治协作。四市的协作覆盖立法和规范性文件制定沟通、监管执法协调、反不正当竞争案件协作、知识产权公共服务和保护，以及人大、社会与媒体监督。 -/
def rule47 (rulemakingConsultation coordinatedEnforcement unfairCompetitionCooperation ipServicesAndProtection publicOversight : Bool) : Bool :=
  rulemakingConsultation && coordinatedEnforcement && unfairCompetitionCooperation && ipServicesAndProtection && publicOversight

theorem intellectualPropertyCooperationPartOfAgenda : rule47 true true true true true = true ∧ rule47 true true true false true = false := by decide

example : rule47 true true true true true = true := by decide
example : rule47 true true true false true = false := by decide

/- 原文
第五十一条　有关单位和个人在优化营商环境探索创新中出现偏差失误或者未能达到预期目标，但未违反法律、法规的强制性规定，符合改革发展方向，且相关人员勤勉尽责、未谋取私利的，可以予以免除或者减轻责任。
-/

/- 探索创新责任免除或减轻。探索创新有偏差失误或未达目标，且没有违反法律法规强制性规定、符合改革发展方向、勤勉尽责、未谋取私利的，可以免除或者减轻责任。 -/
def rule51 (mistake unmetGoal violatesMandatoryRules followsReform diligent privateGain : Bool) : Bool :=
  (mistake || unmetGoal) && !violatesMandatoryRules && followsReform && diligent && !privateGain

theorem unmetGoalCanQualifyWithoutMistake : rule51 false true false true true false = true ∧ rule51 false true false true true true = false := by decide

example : rule51 false true false true true false = true := by decide
example : rule51 false true false true true true = false := by decide

end LocalLaw.«四川省».«德阳市».«德阳市优化营商环境条例»

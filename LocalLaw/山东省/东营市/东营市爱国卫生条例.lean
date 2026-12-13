import Std

/- 《东营市爱国卫生条例》
东营市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
-/

namespace LocalLaw.«山东省».«东营市».«东营市爱国卫生条例»

/- 原文
第一条　为了加强爱国卫生工作，预防控制疾病，改善人居环境，提升人民群众健康素养和健康水平，建设健康东营，根据《中华人民共和国基本医疗卫生与健康促进法》《山东省爱国卫生工作条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的中的爱国卫生工作与人居环境。加强爱国卫生工作和改善人居环境属于立法目的 -/
def livingEnvironmentPurpose (strengthensSanitationWork improvesLivingEnvironment : Bool) : Bool :=
  strengthensSanitationWork && improvesLivingEnvironment

theorem livingEnvironmentPurposeExample : livingEnvironmentPurpose true true = true := by decide

example : livingEnvironmentPurpose true true ≠ false := by decide
example : livingEnvironmentPurpose true false = false := by decide

/- 原文
第二条　本市行政区域内开展的爱国卫生工作及其监督管理活动适用本条例。
爱国卫生工作主要包括卫生城镇创建、健康城镇建设、健康东营行动、城乡环境卫生综合整治、病媒生物预防控制、健康教育与健康促进、控制吸烟等内容。
-/

/- 地域及事项适用。本市爱国卫生工作及其监督管理适用本条例 -/
def patrioticSanitationScope (inCity sanitationWork oversight : Bool) : Bool :=
  inCity && (sanitationWork || oversight)

theorem patrioticSanitationScopeExample : patrioticSanitationScope true false true = true := by decide

example : patrioticSanitationScope true false true ≠ false := by decide
example : patrioticSanitationScope false true true = false := by decide

/- 原文
第九条　市、县（区）爱国卫生运动委员会（以下简称爱卫会）由本级人民政府有关部门和相关单位组成，负责组织、统筹、协调、监督本行政区域内的爱国卫生工作。其主要职责是：
（一）宣传贯彻实施有关爱国卫生工作的法律、法规、规章和政策；
（二）制定本行政区域内爱国卫生工作规划、计划和标准；
（三）指导检查成员单位履行职责，开展爱国卫生工作监督检查和考核评比；
（四）组织动员全社会参加爱国卫生活动，开展健康教育和健康促进，倡导文明健康、绿色环保的生活方式；
（五）组织实施卫生城镇创建和健康城镇建设；
（六）推进城乡环境卫生综合整治、饮用水水质改善、厕所改造和粪便无害化处理；
（七）组织开展病媒生物预防控制工作，定期开展病媒生物预防控制检查；
（八）组织开展爱国卫生工作学习培训、交流合作；
（九）完成其他爱国卫生工作。
爱卫会办公室是本级爱卫会的办事机构，设在卫生健康主管部门，负责爱卫会的日常工作。
-/

/- 爱卫会办公室设置与日常职责。办公室设在卫生健康主管部门，负责本级爱卫会日常工作 -/
def committeeOfficeArrangement (withinHealthAuthority handlesCommitteeDailyWork : Bool) : Bool :=
  withinHealthAuthority && handlesCommitteeDailyWork

theorem committeeOfficeArrangementExample : committeeOfficeArrangement true true = true := by decide

example : committeeOfficeArrangement true true ≠ false := by decide
example : committeeOfficeArrangement true false = false := by decide

/- 原文
第十七条　健康教育和健康促进包括以下活动：
（一）各级人民政府应当加强健康公园、健康步道、健康场馆等场所的建设、管理和维护，提高公共健身设施利用率，组织开展形式多样的健身活动；
（二）机关、团体、企业事业单位和其他组织应当组织开展符合人群特点的健身和体育竞赛活动，培养职工自我保健能力，鼓励用人单位开展健康知识普及、健康检查和健康指导；
（三）医疗卫生机构应当组织医务人员学习掌握健康科普知识，在提供医疗卫生服务时，对患者开展健康教育；
（四）学校、托幼机构应当开展健康教育活动，普及健康知识，培养学生、幼儿健康的行为习惯和生活方式；
（五）报刊、广播、电视、网络等媒体应当开设健康知识和健康教育栏目，发布健康公益广告，开展健康知识宣传，在重大传染病疫情发生时，按照规定发布有关信息，配合做好相关健康教育工作；
（六）车站、机场、广场、公园、商场、集贸市场等人员密集的公共场所应当设置健康教育宣传栏等宣传平台，在重大传染病疫情发生时，按照疫情防控要求加强出入人员的健康管理。
-/

/- 学校与托幼机构健康教育。学校、托幼机构应当开展健康教育、普及健康知识 -/
def schoolHealthEducation (schoolOrChildcare conductsEducation sharesHealthKnowledge : Bool) : Bool :=
  !schoolOrChildcare || (conductsEducation && sharesHealthKnowledge)

theorem schoolHealthEducationExample : schoolHealthEducation true true true = true := by decide

example : schoolHealthEducation true true true ≠ false := by decide
example : schoolHealthEducation true true false = false := by decide

/- 原文
第二十条　城市市区内的医院、影剧院、体育馆、机场、港口、会议室等公共场所室内及公共交通工具内，除指定地点外，禁止吸烟。
未成年人集中活动的场所，禁止吸烟。
禁止吸烟的场所应当设有明显的禁烟标志。
-/

/- 禁烟场所与指定地点。城市市区内所列室内公共场所及公共交通工具内在指定地点以外禁烟；未成年人集中活动场所禁烟 -/
def smokingProhibited (minorsGather coveredUrbanIndoorOrTransit designatedSpot : Bool) : Bool :=
  minorsGather || (coveredUrbanIndoorOrTransit && !designatedSpot)

theorem smokingProhibitedExample : smokingProhibited true true true = true := by decide

example : smokingProhibited true true true ≠ false := by decide
example : smokingProhibited false true true = false := by decide

/- 原文
第二十四条　各级人民政府应当完善医疗废物集中处置和污水处理等设施建设；推进生活垃圾分类投放、分类收集、分类运输、分类处理，实施垃圾源头减量、资源化利用和再生资源回收；建立建筑垃圾全过程管理制度，加强建筑垃圾处置设施、场所建设，推进综合利用，保障处置安全，防止污染环境。
-/

/- 生活垃圾分类链条。政府推进生活垃圾分类投放、收集、运输、处理 -/
def sortedDomesticWasteChain (deposit collection transportation processing : Bool) : Bool :=
  deposit && collection && transportation && processing

theorem sortedDomesticWasteChainExample : sortedDomesticWasteChain true true true true = true := by decide

example : sortedDomesticWasteChain true true true true ≠ false := by decide
example : sortedDomesticWasteChain true true false true = false := by decide

/- 原文
第二十八条　市、县（区）人民政府应当开展以环境治理为主、药物消杀为辅的病媒生物预防控制工作，完善病媒生物监测和评估机制。
机关、团体、企业事业单位和其他组织应当落实病媒生物预防控制措施，清除病媒生物孳生地，有效开展病媒生物消杀，将病媒生物密度控制在国家标准规定的范围内。
公共场所经营者应当配备安全、有效的预防控制蚊、蝇、蟑螂、鼠和其他病媒生物的设施设备以及废弃物存放专用设施设备，并保证相关设施设备的正常使用，及时清运废弃物。
村（居）民应当做好住宅内的病媒生物预防控制工作。
-/

/- 公共场所废弃物管理。公共场所经营者配备废弃物存放专用设施设备、保证正常使用并及时清运 -/
def venueWasteManagement (publicVenueOperator dedicatedStorage equipmentOperational promptRemoval : Bool) : Bool :=
  !publicVenueOperator || (dedicatedStorage && equipmentOperational && promptRemoval)

theorem venueWasteManagementExample : venueWasteManagement true true true true = true := by decide

example : venueWasteManagement true true true true ≠ false := by decide
example : venueWasteManagement true true true false = false := by decide

end LocalLaw.«山东省».«东营市».«东营市爱国卫生条例»


/- 《东营市爱国卫生条例》
东营市人民代表大会常务委员会 · 索引公布日 2023-12-04，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf65b28c2854
-/

namespace LocalLaw.«山东省».«东营市».«东营市爱国卫生条例».Extra41

/- 原文
第四十一条　本条例所称病媒生物是指能够将病原体从人或者其他动物传播给人的生物，如蚊、蝇、蟑螂、鼠等。
-/

/- 全文。病媒生物指能够将病原体从人或其他动物传播给人的生物。 -/
def vectorDefinition41 (organism fromHuman fromOtherAnimal transmitsPathogen toHuman : Bool) : Bool := organism && (fromHuman || fromOtherAnimal) && transmitsPathogen && toHuman
theorem vectorDefinition41Positive : vectorDefinition41 true false true true true = true := rfl
example : vectorDefinition41 true false true true true = true := rfl
example : vectorDefinition41 true false true true false = false := rfl

end LocalLaw.«山东省».«东营市».«东营市爱国卫生条例».Extra41

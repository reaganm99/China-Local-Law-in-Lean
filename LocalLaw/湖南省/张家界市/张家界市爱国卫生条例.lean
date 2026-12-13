import Std

/- 《张家界市爱国卫生条例》
张家界市人民代表大会常务委员会 · 索引公布日 2019-04-08，施行日 2019-05-01
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef7e0a8662d50
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市爱国卫生条例»

/- 原文
第三条　爱国卫生工作实行政府领导、部门负责、群众参与、科学治理、社会监督的原则。
-/

/- 爱国卫生工作原则。爱国卫生工作实行政府领导、部门负责、群众参与、科学治理、社会监督。本模型检查政府领导和部门负责。 -/
def healthGovernancePrinciplesRule (governmentLeadership departmentResponsibility : Bool) : Bool :=
  governmentLeadership && departmentResponsibility
theorem healthGovernancePrinciples (governmentLeadership : Bool) : healthGovernancePrinciplesRule governmentLeadership false = false := by
  cases governmentLeadership <;> rfl
example : healthGovernancePrinciplesRule true true = true := by decide
example : healthGovernancePrinciplesRule true false = false := by decide

/- 原文
第四条　市、县（区）人民政府统一领导本行政区域内的爱国卫生工作，设立爱国卫生运动委员会（以下简称爱卫会），将爱国卫生工作纳入国民经济和社会发展规划，加强卫生基础设施和爱国卫生工作队伍建设，提高公共卫生服务和管理水平。
-/

/- 地方政府的组织和规划义务。市、县（区）人民政府设立爱卫会并将爱国卫生工作纳入国民经济和社会发展规划。 -/
def healthPlanningDutiesRule (committeeEstablished includedInDevelopmentPlan : Bool) : Bool :=
  committeeEstablished && includedInDevelopmentPlan
theorem healthPlanningDuties (committeeEstablished : Bool) : healthPlanningDutiesRule committeeEstablished false = false := by
  cases committeeEstablished <;> rfl
example : healthPlanningDutiesRule true true = true := by decide
example : healthPlanningDutiesRule true false = false := by decide

/- 原文
第五条　市、县（区）人民政府应当对在爱国卫生工作中做出显著成绩的单位和个人，给予表彰和奖励。
鼓励和支持社会力量从事下列活动:
（一）投资卫生基础设施、农村改水改厕、病媒生物预防控制、健康促进与教育等项目建设;
（二）开展爱国卫生科学研究，推广先进适用技术;
（三）组织志愿服务组织和志愿者参与爱国卫生工作。
-/

/- 对显著成绩的表彰奖励。市、县（区）人民政府应当对在爱国卫生工作中做出显著成绩的单位和个人予以表彰和奖励。 -/
def healthWorkRecognitionRule (unitOrIndividual notableAchievement : Bool) : Bool :=
  unitOrIndividual && notableAchievement
theorem healthWorkRecognition (unitOrIndividual : Bool) : healthWorkRecognitionRule unitOrIndividual false = false := by
  cases unitOrIndividual <;> rfl
example : healthWorkRecognitionRule true true = true := by decide
example : healthWorkRecognitionRule true false = false := by decide

/- 原文
第七条　公民有享受良好公共环境卫生、免于健康危害的权利，有参加爱国卫生活动、自觉维护公共环境卫生的义务。
-/

/- 公民爱国卫生义务。公民应参加爱国卫生活动并自觉维护公共环境卫生。 -/
def citizenSanitationDutiesRule (participates maintainsPublicSanitation : Bool) : Bool :=
  participates && maintainsPublicSanitation
theorem citizenSanitationDuties (participates : Bool) : citizenSanitationDutiesRule participates false = false := by
  cases participates <;> rfl
example : citizenSanitationDutiesRule true true = true := by decide
example : citizenSanitationDutiesRule true false = false := by decide

/- 原文
第十二条　爱卫会应当建立委员会会议、工作报告、重大事项协调、督查和社会监督等制度，健全爱国卫生工作机制，组织协调社会各方共同做好爱国卫生工作。
在发生传染病疫情、突发公共卫生事件和自然灾害时，爱卫会应当加强协调，动员公众参与爱国卫生工作，推动落实联防联控、群防群治的具体措施。
-/

/- 爱卫会制度建设。爱卫会应建立委员会会议、工作报告等制度。本模型检查会议和报告制度。 -/
def committeeMeetingReportingRule (meetingSystem reportingSystem : Bool) : Bool :=
  meetingSystem && reportingSystem
theorem committeeMeetingReporting (meetingSystem : Bool) : committeeMeetingReportingRule meetingSystem false = false := by
  cases meetingSystem <;> rfl
example : committeeMeetingReportingRule true true = true := by decide
example : committeeMeetingReportingRule true false = false := by decide

/- 原文
第十四条　国家机关、社会组织、企业事业单位、村（居）民委员会应当按照国家和省健康促进与教育工作要求，采取多种形式开展健康促进与教育工作。
卫生健康主管部门应当加强对健康促进与教育的技术指导、培训和监测评价。
医疗卫生机构应当加强对传染病、慢性非传染性疾病、意外伤害等的防治知识和技能的培训、宣传。
企业应当对管理和作业人员进行有针对性的健康培训，控制职业伤害、职业病及相关疾病的发生。
学校、学前教育机构应当按照国家和省有关要求开展健康教育活动，加强健康心理辅导，培养学生健康的生活方式和行为习惯，提高学生自我保健能力和健康水平。
-/

/- 健康促进与教育工作要求。国家机关、社会组织、企业事业单位和村（居）民委员会应按国家和省的要求以多种形式开展健康促进与教育。 -/
def healthEducationFormatsRule (followsNationalAndProvincialRequirements usesMultipleFormats : Bool) : Bool :=
  followsNationalAndProvincialRequirements && usesMultipleFormats
theorem healthEducationFormats (followsNationalAndProvincialRequirements : Bool) : healthEducationFormatsRule followsNationalAndProvincialRequirements false = false := by
  cases followsNationalAndProvincialRequirements <;> rfl
example : healthEducationFormatsRule true true = true := by decide
example : healthEducationFormatsRule true false = false := by decide

/- 原文
第十六条　报刊、广播、电视、网站等媒介应当积极开展卫生知识宣传和健康教育。在传染病流行或者突发公共卫生事件期间，开展卫生防疫的舆论引导和防病知识宣传活动，配合做好相关健康教育工作。
车站、机场、商场、广场、公园、酒店、影剧院、集贸市场等公共场所以及居民小区应当设置健康教育宣传栏，开展健康知识宣传。
-/

/- 场所健康宣传。所列公共场所和居民小区应设置健康教育宣传栏并开展健康知识宣传。 -/
def healthEducationDisplayRule (displayInstalled knowledgePublicized : Bool) : Bool :=
  displayInstalled && knowledgePublicized
theorem healthEducationDisplay (displayInstalled : Bool) : healthEducationDisplayRule displayInstalled false = false := by
  cases displayInstalled <;> rfl
example : healthEducationDisplayRule true true = true := by decide
example : healthEducationDisplayRule true false = false := by decide

/- 原文
第二十条　市、县（区）人民政府应当加强城乡生活垃圾的收集、运输、处置设施建设，逐步实行生活垃圾分类收集和无害化处理。
乡镇人民政府、街道办事处、村（居）民委员会应当组织做好农村生活垃圾收集处置设施建设和管理工作，推行农村生活垃圾户集、村收、乡镇转运、县（区）处理，落实专门保洁人员。村民委员会应当通过制订村规民约，组织动员村民参与庭院卫生整治和公益卫生活动，保持庭院和村庄卫生整洁。
医疗卫生、电子、放射性等需要特殊处理的垃圾，按照有关法律法规规章的规定处理。
-/

/- 农村生活垃圾转运和处理。农村生活垃圾推行户集、村收、乡镇转运和县（区）处理。本模型检查后两个环节。 -/
def ruralWasteTransferChainRule (townshipTransfer countyProcessing : Bool) : Bool :=
  townshipTransfer && countyProcessing
theorem ruralWasteTransferChain (townshipTransfer : Bool) : ruralWasteTransferChainRule townshipTransfer false = false := by
  cases townshipTransfer <;> rfl
example : ruralWasteTransferChainRule true true = true := by decide
example : ruralWasteTransferChainRule true false = false := by decide

/- 原文
第二十七条　集贸市场的开办者应当设置符合卫生要求的公厕、垃圾站和供排水等公共卫生设施，配备相适应的保洁人员，建立健全卫生、消毒、检验检疫、无害化处理制度。
在活禽经营区域应当配备与宰杀规模相适应的消毒、通风和无害化处理等设施、设备，规范活禽交易屠宰行为，逐步实现活禽集中宰杀、冷链配送、生鲜入市。
-/

/- 集贸市场公共设施和保洁。集贸市场开办者应设置符合卫生要求的公厕、垃圾站和供排水等设施，并配备相适应的保洁人员。 -/
def marketPublicSanitationRule (compliantPublicFacilities adequateCleaningStaff : Bool) : Bool :=
  compliantPublicFacilities && adequateCleaningStaff
theorem marketPublicSanitation (compliantPublicFacilities : Bool) : marketPublicSanitationRule compliantPublicFacilities false = false := by
  cases compliantPublicFacilities <;> rfl
example : marketPublicSanitationRule true true = true := by decide
example : marketPublicSanitationRule true false = false := by decide

/- 原文
第二十八条　食品小作坊、小餐饮和食品摊贩从事生产经营活动，应当诚信自律，配备防蝇、防鼠、防虫、防尘、防腐设施，保证生产经营的食品卫生、无毒、无害。严禁出售病死、毒死或来源不明的畜禽肉品和水产品，以及腐乱、霉变和受污染的食品。
-/

/- 畜禽肉品和水产品的销售禁令。禁止出售来源不明的畜禽肉品和水产品。 -/
def unknownOriginSaleRule (meatOrAquaticProduct originUnknown : Bool) : Bool :=
  meatOrAquaticProduct && originUnknown
theorem unknownOriginSale (meatOrAquaticProduct : Bool) : unknownOriginSaleRule meatOrAquaticProduct false = false := by
  cases meatOrAquaticProduct <;> rfl
example : unknownOriginSaleRule true true = true := by decide
example : unknownOriginSaleRule true false = false := by decide

/- 原文
第三十一条　病媒生物预防控制工作实行单位责任制。国家机关、社会组织、企业事业单位、村（居）民委员会等应当落实病媒生物预防控制措施，清除病媒生物孳生地，将病媒生物密度控制在国家规定的标准范围内。
居民应当做好住宅内的病媒生物预防控制。
-/

/- 病媒生物预防控制的单位责任。所列机关、社会组织、企业事业单位及村（居）委会等实行单位责任制，负责落实本单位预防控制措施。 -/
def vectorUnitAccountabilityRule (measuresImplemented coveredUnit : Bool) : Bool :=
  measuresImplemented && coveredUnit
theorem vectorUnitAccountability (measuresImplemented : Bool) : vectorUnitAccountabilityRule measuresImplemented false = false := by
  cases measuresImplemented <;> rfl
example : vectorUnitAccountabilityRule true true = true := by decide
example : vectorUnitAccountabilityRule true false = false := by decide

/- 原文
第三十二条　医疗卫生机构、学校、宾馆、饭店、单位食堂等人员聚集场所，粮库、集贸市场、食品生产经营场所、建筑工地、管道井、公共厕所、废品收购贮存点、垃圾中转站、垃圾处理场等易孳生病媒生物的场所，其经营管理者或者开办者应当建立健全病媒生物预防控制制度，确定专人负责病媒生物预防控制工作，并设置病媒生物预防控制设施。
-/

/- 重点场所防控制度和责任人员。所列场所的经营管理者或开办者应建立健全防控制度，并确定专人负责。 -/
def venueControlAdministrationRule (managementSystem designatedPerson : Bool) : Bool :=
  managementSystem && designatedPerson
theorem venueControlAdministration (managementSystem : Bool) : venueControlAdministrationRule managementSystem false = false := by
  cases managementSystem <;> rfl
example : venueControlAdministrationRule true true = true := by decide
example : venueControlAdministrationRule true false = false := by decide

/- 原文
第三十六条　市、县（区）人民政府应当按照国家和省有关要求，完善传染病防控体系建设，合理布局基层医疗卫生服务机构，营造健康环境，优化健康服务，促进卫生服务模式从疾病管理向健康管理转变，提高人民群众健康水平。
-/

/- 基层医疗卫生服务机构布局。市、县（区）人民政府应按国家和省有关要求合理布局基层医疗卫生服务机构。 -/
def primaryCareLayoutRule (followsNationalAndProvincialRequirements reasonableFacilityDistribution : Bool) : Bool :=
  followsNationalAndProvincialRequirements && reasonableFacilityDistribution
theorem primaryCareLayout (followsNationalAndProvincialRequirements : Bool) : primaryCareLayoutRule followsNationalAndProvincialRequirements false = false := by
  cases followsNationalAndProvincialRequirements <;> rfl
example : primaryCareLayoutRule true true = true := by decide
example : primaryCareLayoutRule true false = false := by decide

end LocalLaw.«湖南省».«张家界市».«张家界市爱国卫生条例»

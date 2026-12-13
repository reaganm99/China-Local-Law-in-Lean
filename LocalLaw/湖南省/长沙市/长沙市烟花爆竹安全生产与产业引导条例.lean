import Std

/- 《长沙市烟花爆竹安全生产与产业引导条例》
长沙市人民代表大会常务委员会 · 索引公布日 2021-08-18，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86dcfe4208db
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市烟花爆竹安全生产与产业引导条例»

/- 原文
第一条　为了加强烟花爆竹安全生产工作，预防和减少生产安全事故，引导烟花爆竹产业健康发展，根据《中华人民共和国安全生产法》《烟花爆竹安全管理条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。取预防减少生产安全事故与引导产业健康发展两个目的。 -/
def industryPurposes (preventAccidents guideIndustry : Bool) : Bool :=
  preventAccidents && guideIndustry

theorem industryPurposes_rule (preventAccidents guideIndustry : Bool) (ha : preventAccidents = true) (hb : guideIndustry = true) : industryPurposes preventAccidents guideIndustry = true := by
  simp [industryPurposes, *]

example : industryPurposes true true = true := by decide
example : industryPurposes true false = false := by decide

/- 原文
第二条　本市烟花爆竹生产企业（以下简称生产企业）的安全生产、监督管理及产业引导工作，适用本条例。
-/

/- 生产企业地域范围。适用于本市生产企业的相关事项。 -/
def coveredProducer (withinChangsha isProducer : Bool) : Bool :=
  withinChangsha && isProducer

theorem coveredProducer_rule (withinChangsha isProducer : Bool) (ha : withinChangsha = true) (hb : isProducer = true) : coveredProducer withinChangsha isProducer = true := by
  simp [coveredProducer, *]

example : coveredProducer true true = true := by decide
example : coveredProducer true false = false := by decide

/- 原文
第五条　烟花爆竹行业协会根据章程建立行业自律机制，参与本行业发展规划和相关标准的研究与制定，总结推广新技术和先进管理经验，组织开展经贸交易活动，促进企业安全生产和产业提质发展。
-/

/- 协会职责。取按章程建立自律机制及参与行业发展规划研究制定。 -/
def listedAssociationRole (establishesSelfDiscipline participatesInPlanning : Bool) : Bool :=
  establishesSelfDiscipline || participatesInPlanning

theorem listedAssociationRole_rule (participatesInPlanning : Bool) : listedAssociationRole true participatesInPlanning = true := by
  simp [listedAssociationRole, *]

example : listedAssociationRole true false = true := by decide
example : listedAssociationRole false false = false := by decide

/- 原文
第十七条　生产企业应当建立安全风险分级管控和事故隐患排查治理双重预防机制，定期重点排查下列隐患，并建立台账：
（一）工房建设是否符合烟花爆竹工程设计安全规范；
（二）工（库）房使用是否符合设计用途要求;
（三）生产产品是否超药量、超范围、超级别；
（四）安全通道是否畅通；
（五）原材料是否属于违禁药种；
（六）待修机械设备内是否残存药物；
（七）余废药物是否及时、安全处置；
（八）试验性燃放是否安全；
（九）机械设备是否符合相关安全要求；
（十）防雷、防火、防爆、防静电等安全设施、器材、生产设备、电气设备是否符合国家标准和规范；
（十一）其它重大隐患。
生产企业应当建立隐患报告和举报奖励制度，鼓励从业人员及时发现、报告和消除隐患。
-/

/- 报告和奖励制度。生产企业应建立隐患报告和举报奖励制度。 -/
def hazardReportingSystem (reportsEstablished rewardsEstablished : Bool) : Bool :=
  reportsEstablished && rewardsEstablished

theorem hazardReportingSystem_rule (reportsEstablished rewardsEstablished : Bool) (ha : reportsEstablished = true) (hb : rewardsEstablished = true) : hazardReportingSystem reportsEstablished rewardsEstablished = true := by
  simp [hazardReportingSystem, *]

example : hazardReportingSystem true true = true := by decide
example : hazardReportingSystem true false = false := by decide

/- 原文
第十九条　生产企业应当建立烟花爆竹流向管理制度和应用烟花爆竹流向管理信息系统，如实记录其生产、储存的烟花爆竹、黑火药、引火线及易制爆原材料的数量、流向，并将烟花爆竹、黑火药、引火线的流向信息及时录入应急管理部门烟花爆竹流向管理信息系统，将易制爆原材料流向的信息及时录入公安部门易制爆危险化学品流向信息管理系统。
生产企业应当采取必要的安全防范措施，防止黑火药、引火线及易制爆原材料丢失或者被盗；发现丢失或者被盗的，应当立即向当地应急管理部门和公安部门报告。
-/

/- 遗失或被盗的报告对象。发生遗失或被盗时立即向本地应急管理部门和公安部门报告。 -/
def reportedToBothDepartments (emergencyDepartmentNotified publicSecurityDepartmentNotified : Bool) : Bool :=
  emergencyDepartmentNotified && publicSecurityDepartmentNotified

theorem reportedToBothDepartments_rule (emergencyDepartmentNotified publicSecurityDepartmentNotified : Bool) (ha : emergencyDepartmentNotified = true) (hb : publicSecurityDepartmentNotified = true) : reportedToBothDepartments emergencyDepartmentNotified publicSecurityDepartmentNotified = true := by
  simp [reportedToBothDepartments, *]

example : reportedToBothDepartments true true = true := by decide
example : reportedToBothDepartments true false = false := by decide

/- 原文
第二十条　生产企业转产、停产或者解散的，应当采取科学有效的措施及时、安全处置库存的烟花爆竹、黑火药、烟火药、引火线及易制爆原材料，清理生产场所和机械设备。
生产企业恢复生产前，应当制定复产方案，全面组织员工教育培训，完成工（库）房清理和危险性废物的处理，做好机械设备调试及防静电、防雷、防爆、防火等安全设施性能检测查验等准备工作。
-/

/- 复产准备的管理事项。复产前制定复产方案并全面组织员工教育培训。 -/
def restartAdministrativePreparation (restartPlanPrepared employeeEducationOrganized : Bool) : Bool :=
  restartPlanPrepared && employeeEducationOrganized

theorem restartAdministrativePreparation_rule (restartPlanPrepared employeeEducationOrganized : Bool) (ha : restartPlanPrepared = true) (hb : employeeEducationOrganized = true) : restartAdministrativePreparation restartPlanPrepared employeeEducationOrganized = true := by
  simp [restartAdministrativePreparation, *]

example : restartAdministrativePreparation true true = true := by decide
example : restartAdministrativePreparation true false = false := by decide

/- 原文
第二十一条　长沙市及浏阳市、宁乡市人民政府应当遵循分级负责、属地监管的原则，建立政府统一领导、部门依法监管、行业自律、生产企业承担主体责任、职工参与、社会监督的烟花爆竹安全生产监督管理工作机制。
-/

/- 监管原则。应遵循分级负责和属地监管原则。 -/
def regulatoryPrinciples (tieredResponsibility territorialOversight : Bool) : Bool :=
  tieredResponsibility && territorialOversight

theorem regulatoryPrinciples_rule (tieredResponsibility territorialOversight : Bool) (ha : tieredResponsibility = true) (hb : territorialOversight = true) : regulatoryPrinciples tieredResponsibility territorialOversight = true := by
  simp [regulatoryPrinciples, *]

example : regulatoryPrinciples true true = true := by decide
example : regulatoryPrinciples true false = false := by decide

/- 原文
第二十二条　长沙市及浏阳市、宁乡市人民政府应当加强烟花爆竹安全监管队伍建设，烟花爆竹产区所在的乡镇人民政府、街道办事处要明确管理人员；加强安全监管人员业务知识和相关法律法规培训，不断提高安全监管能力和执法水平。
-/

/- 基层管理人员。产区所在的乡镇政府和街道办事处应明确管理人员。 -/
def localStaffAssignment (locatedInProductionArea isTownshipOrSubdistrict : Bool) : Bool :=
  locatedInProductionArea && isTownshipOrSubdistrict

theorem localStaffAssignment_rule (locatedInProductionArea isTownshipOrSubdistrict : Bool) (ha : locatedInProductionArea = true) (hb : isTownshipOrSubdistrict = true) : localStaffAssignment locatedInProductionArea isTownshipOrSubdistrict = true := by
  simp [localStaffAssignment, *]

example : localStaffAssignment true true = true := by decide
example : localStaffAssignment true false = false := by decide

/- 原文
第二十四条　长沙市及浏阳市、宁乡市人民政府及其有关部门应当充分运用互联网、大数据等技术手段，加强监管信息归集共享和关联整合，推行信息化监管、移动监管、预警防控，推广应用全面覆盖烟花爆竹安全生产监控指标，出现隐患时能及时、自动报警的监管系统，提升监管的精准化、智能化水平。
生产企业不得关闭、破坏直接关系生产安全的监控、报警、防护、救生设备、设施，或者篡改、隐瞒、销毁其相关数据、信息。
-/

/- 监管信息管理。取监管信息归集共享与关联整合。 -/
def regulatoryInformationWork (collectAndShare integrateRelatedInformation : Bool) : Bool :=
  collectAndShare && integrateRelatedInformation

theorem regulatoryInformationWork_rule (collectAndShare integrateRelatedInformation : Bool) (ha : collectAndShare = true) (hb : integrateRelatedInformation = true) : regulatoryInformationWork collectAndShare integrateRelatedInformation = true := by
  simp [regulatoryInformationWork, *]

example : regulatoryInformationWork true true = true := by decide
example : regulatoryInformationWork true false = false := by decide

/- 原文
第二十八条　浏阳市、宁乡市人民政府应当建立生产企业分类管理制度，对烟花爆竹、引火线、黑火药生产企业进行分类管理。
-/

/- 分类管理主体。浏阳和宁乡两市人民政府均属条文规定的建立主体。 -/
def classificationAuthorities (liuyangIncluded ningxiangIncluded : Bool) : Bool :=
  liuyangIncluded && ningxiangIncluded

theorem classificationAuthorities_rule (liuyangIncluded ningxiangIncluded : Bool) (ha : liuyangIncluded = true) (hb : ningxiangIncluded = true) : classificationAuthorities liuyangIncluded ningxiangIncluded = true := by
  simp [classificationAuthorities, *]

example : classificationAuthorities true true = true := by decide
example : classificationAuthorities true false = false := by decide

/- 原文
第二十九条　浏阳市、宁乡市人民政府应当规划建设烟花爆竹处置场（燃放试验场）并制定管理办法，规范非法生产、废弃的烟花爆竹销毁等行为。
-/

/- 规划及管理办法。取两市人民政府规划建设及制定管理办法的职责。 -/
def disposalSiteAdministration (plansConstruction adoptsManagementRules : Bool) : Bool :=
  plansConstruction && adoptsManagementRules

theorem disposalSiteAdministration_rule (plansConstruction adoptsManagementRules : Bool) (ha : plansConstruction = true) (hb : adoptsManagementRules = true) : disposalSiteAdministration plansConstruction adoptsManagementRules = true := by
  simp [disposalSiteAdministration, *]

example : disposalSiteAdministration true true = true := by decide
example : disposalSiteAdministration true false = false := by decide

/- 原文
第三十条　乡镇人民政府、街道办事处可以依法查处本行政区域内生产企业违反烟花爆竹安全生产法律法规的行为。
-/

/- 属地查处。取乡镇政府、街道办事处查处本区生产企业违法行为的适用条件。 -/
def localEnforcementAvailable (isTownshipOrSubdistrict coveredViolationInTerritory : Bool) : Bool :=
  isTownshipOrSubdistrict && coveredViolationInTerritory

theorem localEnforcementAvailable_rule (isTownshipOrSubdistrict coveredViolationInTerritory : Bool) (ha : isTownshipOrSubdistrict = true) (hb : coveredViolationInTerritory = true) : localEnforcementAvailable isTownshipOrSubdistrict coveredViolationInTerritory = true := by
  simp [localEnforcementAvailable, *]

example : localEnforcementAvailable true true = true := by decide
example : localEnforcementAvailable true false = false := by decide

/- 原文
第三十一条　长沙市及浏阳市、宁乡市人民政府应当按照烟花爆竹产业发展规划，推进产业结构调整，引导烟花爆竹产业实现安全环保、传承创新和文旅融合发展。
-/

/- 产业结构调整。应按产业发展规划推进产业结构调整。 -/
def industrialAdjustment (followsIndustryPlan advancesRestructuring : Bool) : Bool :=
  followsIndustryPlan && advancesRestructuring

theorem industrialAdjustment_rule (followsIndustryPlan advancesRestructuring : Bool) (ha : followsIndustryPlan = true) (hb : advancesRestructuring = true) : industrialAdjustment followsIndustryPlan advancesRestructuring = true := by
  simp [industrialAdjustment, *]

example : industrialAdjustment true true = true := by decide
example : industrialAdjustment true false = false := by decide

/- 原文
第三十八条　注重对烟花爆竹地理标志产品的创建、保护和宣传，建设"浏阳花炮"文化博物馆，举办中国（浏阳）国际花炮文化节和焰火燃放展示活动，提升地理标志产品在国内外市场的认知度和长沙市作为全球烟花爆竹主产区的知名度。
-/

/- 文化推广。取文化博物馆建设与文化节举办。 -/
def listedCulturalPromotion (museumConstruction festivalOrganization : Bool) : Bool :=
  museumConstruction || festivalOrganization

theorem listedCulturalPromotion_rule (festivalOrganization : Bool) : listedCulturalPromotion true festivalOrganization = true := by
  simp [listedCulturalPromotion, *]

example : listedCulturalPromotion true false = true := by decide
example : listedCulturalPromotion false false = false := by decide

/- 原文
第三十九条　支持大中专院校开设烟花爆竹相关课程，培养烟花爆竹科研和生产专业人才。
支持行业协会、生产企业与院校开展从业人员培训合作，提高产业人员技术水平。
加强工艺美术系列、注册安全工程师等烟花爆竹行业专业技术人才的培养、使用工作。
制定人才引进优惠政策，吸引优秀人才来本市烟花爆竹行业就业、创业。
-/

/- 人才引进。通过人才引进优惠政策吸引人才在长沙相关产业就业或创业。 -/
def localTalentRecruitment (preferentialPolicy localEmploymentOrEntrepreneurship : Bool) : Bool :=
  preferentialPolicy && localEmploymentOrEntrepreneurship

theorem localTalentRecruitment_rule (preferentialPolicy localEmploymentOrEntrepreneurship : Bool) (ha : preferentialPolicy = true) (hb : localEmploymentOrEntrepreneurship = true) : localTalentRecruitment preferentialPolicy localEmploymentOrEntrepreneurship = true := by
  simp [localTalentRecruitment, *]

example : localTalentRecruitment true true = true := by decide
example : localTalentRecruitment true false = false := by decide

/- 原文
第四十条　长沙市及浏阳市、宁乡市人民政府应当安排资金用于烟花爆竹产业的技术创新，改进产品生产工艺，研发新产品。
建立健全产学研融合机制，搭建烟花爆竹产业科研平台及项目孵化基地，制定成果推广应用工作指南。
鼓励烟花爆竹产业与文化、旅游、演艺等产业的融合，构建新型焰火文化旅游产业链。
-/

/- 文旅融合。取鼓励产业融合及构建文化旅游产业链。 -/
def culturalTourismIntegration (encouragesIntegration buildsCultureTourismChain : Bool) : Bool :=
  encouragesIntegration && buildsCultureTourismChain

theorem culturalTourismIntegration_rule (encouragesIntegration buildsCultureTourismChain : Bool) (ha : encouragesIntegration = true) (hb : buildsCultureTourismChain = true) : culturalTourismIntegration encouragesIntegration buildsCultureTourismChain = true := by
  simp [culturalTourismIntegration, *]

example : culturalTourismIntegration true true = true := by decide
example : culturalTourismIntegration true false = false := by decide

/- 原文
第四十二条　支持生产企业、行业协会、科研机构发挥烟花爆竹主产区优势，开展烟花爆竹安全、质量、生产、经营、运输相关标准研究，积极参与国际、国家标准的制定。
制定涉药机械产品安全质量、主要原材料、模压工艺烟花环保控制标准、安全环保烟花等地方标准或者团体标准，促进行业标准化水平的提高。
推动烟花爆竹国际标准化合作与交流，推进国内标准与国外标准的转化运用。
-/

/- 标准化合作。取推动国际标准化合作及交流。 -/
def internationalStandardsWork (promotesCooperation promotesExchange : Bool) : Bool :=
  promotesCooperation || promotesExchange

theorem internationalStandardsWork_rule (promotesExchange : Bool) : internationalStandardsWork true promotesExchange = true := by
  simp [internationalStandardsWork, *]

example : internationalStandardsWork true false = true := by decide
example : internationalStandardsWork false false = false := by decide

/- 原文
第四十四条　负有烟花爆竹安全生产和产业引导职责的部门及其工作人员，在工作中滥用职权、玩忽职守、徇私舞弊的，依法给予处理。
-/

/- 依法处理。负有相关职责的部门及其工作人员出现所列职务违法情形时依法处理。 -/
def officialAccountability (hasRelevantDuties listedMisconduct : Bool) : Bool :=
  hasRelevantDuties && listedMisconduct

theorem officialAccountability_rule (hasRelevantDuties listedMisconduct : Bool) (ha : hasRelevantDuties = true) (hb : listedMisconduct = true) : officialAccountability hasRelevantDuties listedMisconduct = true := by
  simp [officialAccountability, *]

example : officialAccountability true true = true := by decide
example : officialAccountability true false = false := by decide

end LocalLaw.«湖南省».«长沙市».«长沙市烟花爆竹安全生产与产业引导条例»

import Std

/- 《上海市动物防疫条例》
上海市人民代表大会常务委员会 · 索引公布日 2022-10-28，施行日 2022-12-01
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
-/

namespace LocalLaw.«上海市».«本级».«上海市动物防疫条例»

/- 原文
第一条　为了加强对动物防疫活动的管理，预防、控制、净化、消灭动物疫病，促进养殖业健康发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据《中华人民共和国动物防疫法》等法律、行政法规的规定，结合本市实际，制定本条例。
-/

/- 制定依据和立法目的。条例依据动物防疫法等法律行政法规，结合本市实际，旨在加强动物防疫活动管理 -/
def animalRegulationPurpose (hasStatutoryBasis aimsToStrengthenAdministration : Bool) : Bool := hasStatutoryBasis && aimsToStrengthenAdministration

theorem animalRegulationPurposeRule (hasStatutoryBasis : Bool) : animalRegulationPurpose hasStatutoryBasis false = false := by simp [animalRegulationPurpose]

example : animalRegulationPurpose true true = true := by decide
example : animalRegulationPurpose true false = false := by decide

/- 原文
第二条　本条例适用于本市行政区域内动物防疫及其监督管理活动。
进出境动物、动物产品的检疫，适用《中华人民共和国进出境动植物检疫法》等相关法律、行政法规的规定。国家对实验动物防疫有特殊要求的，按照实验动物管理的有关规定执行。
-/

/- 地域及事项适用范围。本市行政区域内动物防疫监督管理活动适用本条例 -/
def localAnimalHealthOversight (withinShanghai animalHealthOversight : Bool) : Bool := withinShanghai && animalHealthOversight

theorem localAnimalHealthOversightRule (withinShanghai : Bool) : localAnimalHealthOversight withinShanghai false = false := by simp [localAnimalHealthOversight]

example : localAnimalHealthOversight true true = true := by decide
example : localAnimalHealthOversight true false = false := by decide

/- 原文
第三条　动物防疫实行预防为主，预防与控制、净化、消灭相结合的工作方针，坚持综合防治、依法检疫、重点控制、全程监管的工作原则。
-/

/- 全程监管原则。动物防疫坚持依法检疫和全程监管等工作原则 -/
def animalHealthOversightPrinciples (inspectionAccordingToLaw oversightThroughout : Bool) : Bool := inspectionAccordingToLaw && oversightThroughout

theorem animalHealthOversightPrinciplesRule (inspectionAccordingToLaw : Bool) : animalHealthOversightPrinciples inspectionAccordingToLaw false = false := by simp [animalHealthOversightPrinciples]

example : animalHealthOversightPrinciples true true = true := by decide
example : animalHealthOversightPrinciples true false = false := by decide

/- 原文
第四条　市、区人民政府对动物防疫工作实行统一领导，将动物防疫工作纳入国民经济和社会发展规划及年度计划，采取有效措施，稳定基层机构队伍，加强动物防疫队伍建设，建立健全动物防疫体系，制定并组织实施动物疫病防治规划。
乡镇人民政府、街道办事处应当组织群众做好本辖区的动物疫病预防与控制工作，并配备相应的动物防疫管理人员。村民委员会、居民委员会协助做好动物防疫工作，引导村民、居民依法履行动物防疫义务。
-/

/- 规划与年度计划。市区人民政府应将动物防疫工作同时纳入国民经济和社会发展规划及年度计划 -/
def animalHealthPlanning (inDevelopmentPlan inAnnualPlan : Bool) : Bool := inDevelopmentPlan && inAnnualPlan

theorem animalHealthPlanningRule (inDevelopmentPlan : Bool) : animalHealthPlanning inDevelopmentPlan false = false := by simp [animalHealthPlanning]

example : animalHealthPlanning true true = true := by decide
example : animalHealthPlanning true false = false := by decide

/- 原文
第五条　市、区农业农村部门是本行政区域内动物防疫工作的行政主管部门。未设置农业农村部门的相关区的动物防疫工作由区市场监督管理部门负责。市、区农业农村部门和相关区市场监督管理部门统称为动物防疫主管部门。市动物防疫主管部门应当加强对区动物防疫主管部门的业务指导、技术支持和工作监督。
发展改革、市场监管、卫生健康、绿化市容、商务、公安、交通、城管执法、财政、规划资源、生态环境、海关等有关部门在各自职责范围内，做好动物防疫工作。
-/

/- 未设农业农村部门的区。未设农业农村部门的相关区由区市场监督管理部门主管动物防疫工作 -/
def marketRegulatorResponsible (hasAgricultureDepartment : Bool) : Bool := !hasAgricultureDepartment

theorem marketRegulatorResponsibleRule : marketRegulatorResponsible true = false := by simp [marketRegulatorResponsible]

example : marketRegulatorResponsible false = true := by decide
example : marketRegulatorResponsible true = false := by decide

/- 原文
第六条　市、区人民政府应当明确承担动物卫生监督和动物疫病预防控制工作职责的机构。
动物卫生监督机构负责动物、动物产品的检疫工作。
动物疫病预防控制机构承担动物疫病的监测、检测、诊断、流行病学调查、疫情报告以及其他预防、控制等技术工作；承担动物疫病净化、消灭的技术工作。
动物防疫主管部门应当加强对动物卫生监督机构、动物疫病预防控制机构的指导和监督。
-/

/- 机构明确义务。市区人民政府应明确承担动物卫生监督及动物疫病预防控制工作职责的机构 -/
def animalHealthAgenciesDesignated (supervisionAgencyDesignated preventionAgencyDesignated : Bool) : Bool := supervisionAgencyDesignated && preventionAgencyDesignated

theorem animalHealthAgenciesDesignatedRule (supervisionAgencyDesignated : Bool) : animalHealthAgenciesDesignated supervisionAgencyDesignated false = false := by simp [animalHealthAgenciesDesignated]

example : animalHealthAgenciesDesignated true true = true := by decide
example : animalHealthAgenciesDesignated true false = false := by decide

/- 原文
第七条　市、区人民政府应当将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫和无害化处理，流浪犬、猫的管控和处置，以及监督管理等所需经费纳入本级财政预算。
-/

/- 本级财政预算。市区政府应将相关监督管理和流浪犬猫管控处置所需经费纳入本级财政预算 -/
def animalHealthBudget (oversightFundedLocally strayAnimalManagementFundedLocally : Bool) : Bool := oversightFundedLocally && strayAnimalManagementFundedLocally

theorem animalHealthBudgetRule (oversightFundedLocally : Bool) : animalHealthBudget oversightFundedLocally false = false := by simp [animalHealthBudget]

example : animalHealthBudget true true = true := by decide
example : animalHealthBudget true false = false := by decide

/- 原文
第八条　从事动物饲养、屠宰、经营、隔离、运输以及动物产品生产、经营、加工、贮藏等与动物和动物产品相关活动的单位和个人，应当依照国家和本市的规定，做好免疫、消毒、检测、隔离、净化、消灭、无害化处理等动物防疫工作，承担动物防疫相关责任，防止疫病传播。
-/

/- 相关经营活动的责任主体。从事相关活动的单位和个人按国家和本市规定承担动物防疫相关责任 -/
def regulatedAnimalBusinessDuty (coveredAnimalRelatedActivity unitOrIndividual : Bool) : Bool := coveredAnimalRelatedActivity && unitOrIndividual

theorem regulatedAnimalBusinessDutyRule (coveredAnimalRelatedActivity : Bool) : regulatedAnimalBusinessDuty coveredAnimalRelatedActivity false = false := by simp [regulatedAnimalBusinessDuty]

example : regulatedAnimalBusinessDuty true true = true := by decide
example : regulatedAnimalBusinessDuty true false = false := by decide

/- 原文
第九条　本市鼓励科研院所、高等学校、企业等创新研发动物疫病诊断、净化、防控技术，开展针对常见、多发动物疫病的新型生物兽药、兽用中药和兽用疫苗等的研制，为提升动物疫病防控水平提供技术支撑。
本市完善基层动物防疫人才培养、引进以及生活待遇保障等制度，对长期在基层服务的动物防疫人员在职称评审、晋升以及聘用中予以政策倾斜。
-/

/- 基层人员待遇。对长期在基层服务的动物防疫人员在职称评审、晋升和聘用中给予政策倾斜 -/
def grassrootsPreference (longTermGrassrootsService animalHealthWorker : Bool) : Bool := longTermGrassrootsService && animalHealthWorker

theorem grassrootsPreferenceRule (longTermGrassrootsService : Bool) : grassrootsPreference longTermGrassrootsService false = false := by simp [grassrootsPreference]

example : grassrootsPreference true true = true := by decide
example : grassrootsPreference true false = false := by decide

/- 原文
第十条　本市推动建立长江三角洲区域以及与其他省市动物防疫工作协同机制，在动物检验检疫、防疫风险评估、疫情分析预警、无规定动物疫病区和无规定动物疫病生物安全隔离区建设等方面，开展协作及信息交流，保障区域公共卫生安全。
市域外农场行政管理机构、市动物防疫主管部门应当加强与农场所在地政府沟通，推进落实域外农场的动物防疫工作。
-/

/- 域外农场联系。市域外农场行政管理机构和市动物防疫主管部门应与农场所在地政府加强沟通 -/
def externalFarmLiaison (cityExternalFarmAdministratorCoordinates cityAnimalHealthAuthorityCoordinates : Bool) : Bool := cityExternalFarmAdministratorCoordinates && cityAnimalHealthAuthorityCoordinates

theorem externalFarmLiaisonRule (cityExternalFarmAdministratorCoordinates : Bool) : externalFarmLiaison cityExternalFarmAdministratorCoordinates false = false := by simp [externalFarmLiaison]

example : externalFarmLiaison true true = true := by decide
example : externalFarmLiaison true false = false := by decide

/- 原文
第十一条　市动物防疫主管部门根据国内外和本市动物疫情以及保护养殖业发展和人体健康的需要，可以会同市卫生健康、绿化市容、海关等部门开展本市动物疫病风险评估，并落实动物疫病预防、控制、净化、消灭等措施。
市动物防疫主管部门可以根据国家要求或者风险评估情况，作出禁止或者限制特定动物、动物产品调入或者调出本市的决定。对于禁止或者限制的特定动物、动物产品，任何单位和个人不得擅自调入或者调出本市。
-/

/- 跨市调入调出决定权限。市动物防疫主管部门可以根据国家要求或者风险评估情况作出调入调出限制决定 -/
def movementRestrictionBasis (nationalRequirement riskAssessment : Bool) : Bool := nationalRequirement || riskAssessment

theorem movementRestrictionBasisRule (riskAssessment : Bool) : movementRestrictionBasis true riskAssessment = true := by simp [movementRestrictionBasis]

example : movementRestrictionBasis true false = true := by decide
example : movementRestrictionBasis false false = false := by decide

/- 原文
第十二条　市动物防疫主管部门按照国家规定，制定本市动物疫病强制免疫计划；根据本市动物疫病流行情况，以及对养殖业和人体健康的危害程度，提出增加实施强制免疫的动物疫病病种和区域，报市人民政府批准后执行，并报国务院农业农村主管部门备案。
动物防疫主管部门负责组织实施动物疫病强制免疫计划，对饲养动物的单位和个人履行强制免疫义务的情况进行监督检查，评估本行政区域的强制免疫计划实施情况和效果，并将评估结果向社会公布。乡镇人民政府、街道办事处组织本辖区饲养动物的单位和个人做好强制免疫，协助做好监督检查；村民委员会、居民委员会协助做好相关工作。
饲养动物的单位和个人应当履行动物疫病强制免疫义务，按照强制免疫计划和技术规范，对动物实施免疫接种，并按照国家有关规定，建立免疫档案、加施畜禽标识，确保可追溯。
-/

/- 增加强制免疫病种和区域的程序。提出增列病种和区域后报市人民政府批准后执行并报国务院农业农村主管部门备案 -/
def expandedPlanAdministrativeProcedure (municipalGovernmentApproval filedWithNationalAgricultureDepartment : Bool) : Bool := municipalGovernmentApproval && filedWithNationalAgricultureDepartment

theorem expandedPlanAdministrativeProcedureRule (municipalGovernmentApproval : Bool) : expandedPlanAdministrativeProcedure municipalGovernmentApproval false = false := by simp [expandedPlanAdministrativeProcedure]

example : expandedPlanAdministrativeProcedure true true = true := by decide
example : expandedPlanAdministrativeProcedure true false = false := by decide

/- 原文
第十三条　市动物防疫主管部门应当根据国家动物疫病监测计划，结合本市动物疫病流行特点，制定本市动物疫病监测计划。区动物防疫主管部门结合本行政区域实际情况，制定动物疫病监测计划实施方案。
绿化市容部门应当根据国家和本市有关规定，对候鸟等野生动物携带病原体的情况实施监测。
动物防疫、卫生健康、海关等部门按照各自职责，共同做好动物疫病或者人畜共患传染病的监测预警工作。
-/

/- 区级实施方案。区动物防疫主管部门结合本行政区域实际制定动物疫病监测计划实施方案 -/
def districtMonitoringPlan (districtAuthorityFormulates reflectsDistrictCircumstances : Bool) : Bool := districtAuthorityFormulates && reflectsDistrictCircumstances

theorem districtMonitoringPlanRule (districtAuthorityFormulates : Bool) : districtMonitoringPlan districtAuthorityFormulates false = false := by simp [districtMonitoringPlan]

example : districtMonitoringPlan true true = true := by decide
example : districtMonitoringPlan true false = false := by decide

/- 原文
第十四条　本市支持动物饲养场建设无规定动物疫病生物安全隔离区，支持饲养动物的单位和个人开展动物疫病净化。
对于通过国家或者市级无规定动物疫病生物安全隔离区评估或者达到国家规定的净化标准的，市、区人民政府可以给予政策支持和经费补助。
-/

/- 政策支持与经费补助。通过国家或市级生物安全隔离区评估，或达到国家净化标准的，市区人民政府可以给予政策支持和经费补助 -/
def governmentSupportEligible (nationalAssessment municipalAssessment nationalStandardMet : Bool) : Bool := nationalAssessment || municipalAssessment || nationalStandardMet

theorem governmentSupportEligibleRule (nationalStandardMet : Bool) : governmentSupportEligible false true nationalStandardMet = true := by simp [governmentSupportEligible]

example : governmentSupportEligible false true false = true := by decide
example : governmentSupportEligible false false false = false := by decide

/- 原文
第十五条　动物饲养场所、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所应当符合国家规定的动物防疫条件，开办者应当提前向所在地的区动物防疫主管部门提出申请，提交相关材料，经审查合格的可以依法取得动物防疫条件合格证。进境动物隔离场所还应当符合海关的要求。
动物饲养场所、动物隔离场所、动物屠宰加工场所、动物和动物产品无害化处理场所应当通过建立车辆清洗消毒烘干中心等方式，保证运输动物、动物产品的车辆符合国家规定的动物防疫要求。
-/

/- 防疫条件合格证申请。开办者应提前向所在地的区动物防疫主管部门申请并提交相关材料 -/
def facilityCertificateApplication (appliedInAdvanceToLocalDistrictAuthority submittedMaterials : Bool) : Bool := appliedInAdvanceToLocalDistrictAuthority && submittedMaterials

theorem facilityCertificateApplicationRule (appliedInAdvanceToLocalDistrictAuthority : Bool) : facilityCertificateApplication appliedInAdvanceToLocalDistrictAuthority false = false := by simp [facilityCertificateApplication]

example : facilityCertificateApplication true true = true := by decide
example : facilityCertificateApplication true false = false := by decide

/- 原文
第十六条　本市对饲养的犬只实施狂犬病强制免疫。
区动物防疫主管部门应当按照合理布局、方便接种的原则设置狂犬病免疫点。狂犬病免疫点应当与动物诊疗区域有物理隔离，相对独立。
狂犬病免疫点对犬只实施免疫接种，应当建立免疫档案，记录相关信息，出具市动物疫病预防控制机构统一制式的狂犬病免疫证明。
饲养犬只的单位和个人凭狂犬病免疫证明向所在地公安部门办理养犬登记。携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳等措施，防止犬只伤人、疫病传播。
鼓励对饲养的猫实施狂犬病免疫，具体要求参照犬只的有关规定执行。
-/

/- 养犬登记程序。养犬单位或个人凭狂犬病免疫证明向所在地公安部门办理养犬登记 -/
def dogRegistrationProcedure (holdsRabiesCertificate registersWithLocalPolice : Bool) : Bool := holdsRabiesCertificate && registersWithLocalPolice

theorem dogRegistrationProcedureRule (holdsRabiesCertificate : Bool) : dogRegistrationProcedure holdsRabiesCertificate false = false := by simp [dogRegistrationProcedure]

example : dogRegistrationProcedure true true = true := by decide
example : dogRegistrationProcedure true false = false := by decide

/- 原文
第十七条　区公安、动物防疫等部门应当按照本市有关犬类管理的规定，做好本辖区流浪犬的相关管理工作。
街道办事处、乡镇人民政府组织协调居民委员会、村民委员会，采取必要措施，做好本辖区流浪犬、猫的管控和处置，防止疫病传播。区公安、动物防疫等部门加强对流浪犬、猫管控和处置的指导和支持。
鼓励相关行业协会、物业服务企业等参与对流浪犬、猫的管理。
-/

/- 流浪犬猫管控协调。街道办和乡镇政府组织协调居民委员会和村民委员会做好管控处置 -/
def strayAnimalCoordination (coordinatesResidentsCommittee coordinatesVillagersCommittee : Bool) : Bool := coordinatesResidentsCommittee && coordinatesVillagersCommittee

theorem strayAnimalCoordinationRule (coordinatesResidentsCommittee : Bool) : strayAnimalCoordination coordinatesResidentsCommittee false = false := by simp [strayAnimalCoordination]

example : strayAnimalCoordination true true = true := by decide
example : strayAnimalCoordination true false = false := by decide

/- 原文
第十八条　在商场等公共场所开设室内动物展示及互动体验场馆，提供观赏、接触、投喂动物等经营服务，按照国家和本市规定应当取得行政许可、办理相关手续的，应当依法办理，并接受相关部门的检查；其中涉及受保护野生动物的，还应当取得人工繁育许可证。
室内动物展示及互动体验场馆的经营者应当按照国家和本市规定，取得相关动物的检疫证明或者进境动物检疫合格证明，确保饲养动物的区域与其他区域相对独立，并根据动物的规模和种类，配备必要的专业防疫人员、设施设备和药物耗材，对动物采取免疫、检测、消毒、驱虫、隔离、防逃逸等有效防疫措施，避免动物传播疫病。
行政许可证、动物检疫证明等材料应当在经营场所的显著位置予以公示。
商场等公共场所的经营者应当对行政许可证、动物检疫证明等材料进行核实。
-/

/- 文书公示。经营场所显著位置应公示行政许可证和动物检疫证明等材料 -/
def indoorExhibitionDisclosure (licenseProminentlyDisplayed quarantineCertificateProminentlyDisplayed : Bool) : Bool := licenseProminentlyDisplayed && quarantineCertificateProminentlyDisplayed

theorem indoorExhibitionDisclosureRule (licenseProminentlyDisplayed : Bool) : indoorExhibitionDisclosure licenseProminentlyDisplayed false = false := by simp [indoorExhibitionDisclosure]

example : indoorExhibitionDisclosure true true = true := by decide
example : indoorExhibitionDisclosure true false = false := by decide

/- 原文
第二十条　市、区人民政府应当根据上级重大动物疫情应急预案和本地区的实际情况，分别制定市、区重大动物疫情应急预案，定期开展培训和演练。动物防疫主管部门按照不同动物疫病病种及其流行特点和危害程度，结合本行政区域实际，分别制定实施方案。
动物防疫主管部门应当根据重大动物疫情应急预案的要求，科学储备应对重大动物疫情所需的生物制品、诊断试剂、消毒药物、防护用品、防疫器械、交通和通讯工具等应急物资，并建立相应的管理制度，保障应急物资的及时供应。
-/

/- 地方政府应急预案的制定依据。市区政府分别结合上级应急预案及本地区实际制定应急预案 -/
def emergencyPlanBasis (reflectsSuperiorPlan reflectsLocalCircumstances : Bool) : Bool := reflectsSuperiorPlan && reflectsLocalCircumstances

theorem emergencyPlanBasisRule (reflectsSuperiorPlan : Bool) : emergencyPlanBasis reflectsSuperiorPlan false = false := by simp [emergencyPlanBasis]

example : emergencyPlanBasis true true = true := by decide
example : emergencyPlanBasis true false = false := by decide

/- 原文
第二十一条　重大动物疫情发生后，市、区人民政府根据重大动物疫情应急预案，成立市级或者区级重大动物疫情应急处置指挥部，统一领导、指挥本市或者本区的重大动物疫情应急处置工作。
市动物防疫主管部门综合协调本市重大动物疫情的应急处置工作；公安、卫生健康、绿化市容、商务、市场监管、海关等有关部门和相关区人民政府、乡镇人民政府、街道办事处应当按照各自职责，共同做好重大动物疫情应急所需的物资紧急调度和运输、应急经费安排、疫区群众救济、人的疫病防治、动物及其产品市场监管、出入境检验检疫等工作。
-/

/- 行政经费安排职责。重大动物疫情发生后有关部门和地方政府按各自职责共同做好应急经费安排 -/
def emergencyFundingArrangement (majorOutbreakOccurred actorHasBudgetResponsibility : Bool) : Bool := majorOutbreakOccurred && actorHasBudgetResponsibility

theorem emergencyFundingArrangementRule (majorOutbreakOccurred : Bool) : emergencyFundingArrangement majorOutbreakOccurred false = false := by simp [emergencyFundingArrangement]

example : emergencyFundingArrangement true true = true := by decide
example : emergencyFundingArrangement true false = false := by decide

/- 原文
第二十三条　市、区人民政府可以根据重大动物疫病疫情防控工作需要，在一定区域、一定时间内禁止畜禽活体交易。
-/

/- 活体交易临时禁止的适用范围。在依法设定的禁止区域及期限内，禁止畜禽活体交易 -/
def liveTradeBanApplies (withinDesignatedArea withinDesignatedPeriod : Bool) : Bool := withinDesignatedArea && withinDesignatedPeriod

theorem liveTradeBanAppliesRule (withinDesignatedArea : Bool) : liveTradeBanApplies withinDesignatedArea false = false := by simp [liveTradeBanApplies]

example : liveTradeBanApplies true true = true := by decide
example : liveTradeBanApplies true false = false := by decide

/- 原文
第二十四条　本市支持畜禽就近屠宰，采用冷链物流运输动物产品。除种畜、仔畜和符合"点对点"调运条件的畜禽外，逐步减少跨省份调运活畜禽。
畜禽调运应当直接运抵动物检疫合格证明标明的目的地，途中不得销售、调换、增减或者无正当理由转运。
-/

/- 畜禽调运的到达要求。畜禽调运应直接运抵检疫合格证明标明的目的地 -/
def transportDestinationCompliance (arrivesDirectly matchesCertificateDestination : Bool) : Bool := arrivesDirectly && matchesCertificateDestination

theorem transportDestinationComplianceRule (arrivesDirectly : Bool) : transportDestinationCompliance arrivesDirectly false = false := by simp [transportDestinationCompliance]

example : transportDestinationCompliance true true = true := by decide
example : transportDestinationCompliance true false = false := by decide

/- 原文
第二十五条　通过道路向本市运输动物、动物产品的，应当经市人民政府设立的指定通道进入，并接受查证、验物、消毒等监督检查措施，经检查合格盖章后，方可进入本市。未经指定通道检查的，任何单位和个人不得接收。市动物防疫主管部门负责指定通道的管理，配备与指定通道监督检查工作相适应的执法人员以及辅助人员。
在非指定通道发现运输动物、动物产品的，由公安检查站、交通运政检查站交所在地的区动物防疫主管部门处理。非指定通道未设任何检查站的，由所在地的区人民政府设置公告牌、指示牌和禁令牌，必要时落实相关人员进行值勤检查。
-/

/- 接收限制。任何单位和个人不得接收未经指定通道检查的动物或动物产品 -/
def receiptBar (coveredShipment inspectedAtDesignatedChannel : Bool) : Bool := coveredShipment && !inspectedAtDesignatedChannel

theorem receiptBarRule (coveredShipment : Bool) : receiptBar coveredShipment true = false := by simp [receiptBar]

example : receiptBar true false = true := by decide
example : receiptBar true true = false := by decide

/- 原文
第二十七条　动物饲养场（户）、动物隔离场所的病死动物由区动物防疫主管部门负责组织统一收集，送交动物和动物产品无害化处理场所处理。
动物饲养场因开展无规定动物疫病生物安全隔离区建设或者动物疫病净化，需要自行集中处理病死动物的，经区动物防疫主管部门批准，可以建设符合相关规定的自用的无害化处理场所。
不具备无害化处理能力的生产经营、科研教学、动物诊疗等单位，应当按照国家和本市有关规定，将需要无害化处理的动物、动物产品及其相关物品送交相关无害化处理场所，委托其进行处理。委托进行无害化处理的，相关单位应当与无害化处理场所签订合同，明确双方的权利义务。
任何单位和个人不得买卖、屠宰、加工、随意弃置病死动物、病害动物产品。
-/

/- 委托处理合同。委托无害化处理时，相关单位须与处理场所订立明确双方权利义务的合同 -/
def disposalServiceContract (contractWithDisposalFacility setsOutRightsAndDuties : Bool) : Bool := contractWithDisposalFacility && setsOutRightsAndDuties

theorem disposalServiceContractRule (contractWithDisposalFacility : Bool) : disposalServiceContract contractWithDisposalFacility false = false := by simp [disposalServiceContract]

example : disposalServiceContract true true = true := by decide
example : disposalServiceContract true false = false := by decide

/- 原文
第二十八条　财政对养殖环节的死亡动物、屠宰环节的病死动物和病害动物产品的无害化处理提供补助。具体补助标准和办法，由财政部门会同动物防疫主管部门制定。
对其他需要无害化处理的病死动物和病害动物产品，由处理场所按一定标准向委托人收取费用，收费标准应当公开，实行明码标价。
-/

/- 委托处理收费公示。其他病死动物和病害动物产品委托处理的收费标准应公开并明码标价 -/
def disposalFeesDisclosed (feeStandardPublic pricesClearlyMarked : Bool) : Bool := feeStandardPublic && pricesClearlyMarked

theorem disposalFeesDisclosedRule (feeStandardPublic : Bool) : disposalFeesDisclosed feeStandardPublic false = false := by simp [disposalFeesDisclosed]

example : disposalFeesDisclosed true true = true := by decide
example : disposalFeesDisclosed true false = false := by decide

/- 原文
第二十九条　从事动物诊疗活动的机构，应当具备国家规定的条件，并取得区动物防疫主管部门颁发的动物诊疗许可证。
动物诊疗机构应当在诊疗场所的显著位置悬挂动物诊疗许可证，公示从业人员基本情况和诊疗收费标准，并定期向颁发动物诊疗许可证的部门报告动物疫病诊疗情况。
动物诊疗机构应当按照规定落实防疫措施，做好诊疗活动中的安全防护、检验检测、消毒卫生、隔离、病死动物和诊疗废弃物处置等工作，不得在动物诊疗区域内从事动物销售、美容、寄养等其他经营活动。
本市对动物诊疗机构实施监督量化分级管理，具体办法由市动物防疫主管部门制定。
-/

/- 诊疗收费公示及许可证悬挂。动物诊疗机构应在显著位置悬挂许可证并公示诊疗收费标准 -/
def veterinaryClinicDisclosure (licenseProminentlyPosted feeStandardPublished : Bool) : Bool := licenseProminentlyPosted && feeStandardPublished

theorem veterinaryClinicDisclosureRule (licenseProminentlyPosted : Bool) : veterinaryClinicDisclosure licenseProminentlyPosted false = false := by simp [veterinaryClinicDisclosure]

example : veterinaryClinicDisclosure true true = true := by decide
example : veterinaryClinicDisclosure true false = false := by decide

/- 原文
第三十条　本市按照国家规定实行官方兽医任命制度。官方兽医由市动物防疫主管部门按照程序确认，由动物防疫主管部门任命。官方兽医依法履行动物、动物产品检疫职责，任何单位和个人不得拒绝或者阻碍。
本市推进兽医社会化服务发展，支持执业兽医、乡村兽医以及取得相应资质的机构和组织依法参与动物免疫、动物诊疗、检疫辅助等工作。
动物防疫主管部门可以根据工作需要和有关要求，购买兽医社会化服务。
-/

/- 官方兽医任命流程。官方兽医由市动物防疫主管部门按程序确认，再由动物防疫主管部门任命 -/
def officialVeterinarianAppointment (confirmedByCityAuthority appointedByAnimalHealthAuthority : Bool) : Bool := confirmedByCityAuthority && appointedByAnimalHealthAuthority

theorem officialVeterinarianAppointmentRule (confirmedByCityAuthority : Bool) : officialVeterinarianAppointment confirmedByCityAuthority false = false := by simp [officialVeterinarianAppointment]

example : officialVeterinarianAppointment true true = true := by decide
example : officialVeterinarianAppointment true false = false := by decide

/- 原文
第三十一条　本市依托政务服务"一网通办"和城市运行"一网统管"平台，推进动物防疫工作数字化转型，实现饲养、屠宰、经营、运输、无害化处理等全链条可追溯，以及动物疫病监测、重大动物疫情和人畜共患传染病疫情处置、动物防疫违法行为等信息互通与共享，提高动物疫病防控工作效能。
-/

/- 政务平台依托。本市依托一网通办和一网统管推进动物防疫工作数字化 -/
def animalHealthDigitalGovernance (usesGovernmentServicePlatform usesCityOperationsPlatform : Bool) : Bool := usesGovernmentServicePlatform && usesCityOperationsPlatform

theorem animalHealthDigitalGovernanceRule (usesGovernmentServicePlatform : Bool) : animalHealthDigitalGovernance usesGovernmentServicePlatform false = false := by simp [animalHealthDigitalGovernance]

example : animalHealthDigitalGovernance true true = true := by decide
example : animalHealthDigitalGovernance true false = false := by decide

end LocalLaw.«上海市».«本级».«上海市动物防疫条例»

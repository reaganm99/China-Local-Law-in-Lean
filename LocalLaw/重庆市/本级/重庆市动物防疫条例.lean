import Std

/- 《重庆市动物防疫条例》
重庆市人民代表大会常务委员会 · 索引公布日 2023-09-27，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4ac2e73e0669
-/

namespace LocalLaw.«重庆市».«本级».«重庆市动物防疫条例»

/- 原文
第一条　为了加强对动物防疫活动的管理，预防、控制、净化、消灭动物疫病，促进养殖业高质量发展，防控人畜共患传染病，保障公共卫生安全和人体健康，根据《中华人民共和国动物防疫法》《重大动物疫情应急条例》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法依据与目的。选取制定条例时结合本市实际及维护公共卫生和人体健康的目的 -/
def animalHealthLegislativeBasis (lawBasis localContext healthPurpose : Bool) : Bool :=
  lawBasis && localContext && healthPurpose

theorem animalHealthLegislativeBasisRequiresHealthpurpose (healthPurpose : Bool) :
    animalHealthLegislativeBasis true true healthPurpose = healthPurpose := by
  cases healthPurpose <;> rfl

example : animalHealthLegislativeBasis true true true = true := by decide
example : animalHealthLegislativeBasis true true false = false := by decide

/- 原文
第二条　本市行政区域的动物防疫及其监督管理活动，适用本条例。
进出境动物、动物产品的检疫，依照有关进出境动物检疫法律、行政法规的规定执行。
-/

/- 地域与事项范围。本市区域内防疫及其监督管理适用本条例，进出境检疫依照专门规范执行 -/
def localAnimalHealthScope (inMunicipality regulatedActivity domesticMatter : Bool) : Bool :=
  inMunicipality && regulatedActivity && domesticMatter

theorem localAnimalHealthScopeRequiresDomesticmatter (domesticMatter : Bool) :
    localAnimalHealthScope true true domesticMatter = domesticMatter := by
  cases domesticMatter <;> rfl

example : localAnimalHealthScope true true true = true := by decide
example : localAnimalHealthScope true true false = false := by decide

/- 原文
第三条　市、区县（自治县）人民政府统一领导本行政区域的动物防疫工作，将动物防疫工作纳入本级国民经济和社会发展规划，制定并组织实施动物疫病防治规划，加强动物防疫队伍和基础设施建设，建立健全动物防疫体系。
乡镇人民政府和街道办事处组织群众做好本辖区的动物疫病预防与控制工作，村民委员会、居民委员会予以协助。
-/

/- 政府工作规划。市、区县政府统一领导，并纳入本级发展规划、制定组织实施防治规划 -/
def localAnimalHealthPlan (governmentLead developmentPlan implementationPlan : Bool) : Bool :=
  governmentLead && developmentPlan && implementationPlan

theorem localAnimalHealthPlanRequiresImplementationplan (implementationPlan : Bool) :
    localAnimalHealthPlan true true implementationPlan = implementationPlan := by
  cases implementationPlan <;> rfl

example : localAnimalHealthPlan true true true = true := by decide
example : localAnimalHealthPlan true true false = false := by decide

/- 原文
第四条　市、区县（自治县）人民政府农业农村主管部门主管本行政区域的动物防疫工作。
发展改革、公安、财政、规划自然资源、生态环境、城市管理、交通、商务、文化旅游、卫生健康、应急管理、市场监管、数据、林业、海关、邮政管理等部门和单位在各自职责范围内做好动物防疫工作。
-/

/- 主管部门职责。市、区县农业农村主管部门主管本辖区动物防疫工作 -/
def animalHealthAuthority (agricultureDepartment localJurisdiction : Bool) : Bool :=
  agricultureDepartment && localJurisdiction

theorem animalHealthAuthorityRequiresLocaljurisdiction (localJurisdiction : Bool) :
    animalHealthAuthority true localJurisdiction = localJurisdiction := by
  cases localJurisdiction <;> rfl

example : animalHealthAuthority true true = true := by decide
example : animalHealthAuthority true false = false := by decide

/- 原文
第五条　市、区县（自治县）人民政府动物卫生监督机构负责动物、动物产品的检疫工作。
市、区县（自治县）人民政府动物疫病预防控制机构承担动物疫病的监测、检测、诊断、流行病学调查、疫情报告以及其他预防、控制等技术工作；承担动物疫病净化、消灭的技术工作。
乡镇、街道承担动物疫病防控职责的机构，负责辖区内动物产地检疫、动物疫病监测报告以及动物免疫、病死动物无害化处理的指导、监督等相关工作。
-/

/- 检疫职责分配。市、区县动物卫生监督机构负责动物和动物产品的检疫工作 -/
def animalQuarantineAssignment (healthSupervisionOffice animalOrProductQuarantine : Bool) : Bool :=
  healthSupervisionOffice && animalOrProductQuarantine

theorem animalQuarantineAssignmentRequiresAnimalorproductquarantine (animalOrProductQuarantine : Bool) :
    animalQuarantineAssignment true animalOrProductQuarantine = animalOrProductQuarantine := by
  cases animalOrProductQuarantine <;> rfl

example : animalQuarantineAssignment true true = true := by decide
example : animalQuarantineAssignment true false = false := by decide

/- 原文
第六条　从事动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏等活动的单位和个人，应当依法做好免疫、消毒、检测、隔离、净化、消灭、无害化处理等动物防疫工作，承担动物防疫相关责任。
-/

/- 主体合规责任。从事所列活动的单位和个人依法履行动物防疫责任 -/
def animalOperatorDuty (listedActivity organizationOrIndividual : Bool) : Bool :=
  listedActivity && organizationOrIndividual

theorem animalOperatorDutyRequiresOrganizationorindividual (organizationOrIndividual : Bool) :
    animalOperatorDuty true organizationOrIndividual = organizationOrIndividual := by
  cases organizationOrIndividual <;> rfl

example : animalOperatorDuty true true = true := by decide
example : animalOperatorDuty true false = false := by decide

/- 原文
第七条　本市加强成渝地区双城经济圈以及与其他省、自治区、直辖市的动物防疫工作协作，建立健全动物疫病预防与控制、动物检验与检疫、动物防疫执法与监督管理等方面的合作机制，推进信息交流、资源共享、联防联控。
各区县（自治县）应当加强动物防疫工作协同，实现信息交流、资源共享、联防联控、执法协作，保障区域公共卫生安全。
-/

/- 区县协作。区县间动物防疫协作包括信息交流、资源共享、联防联控及执法协作 -/
def districtAnimalHealthCooperation (informationSharing resourceSharing jointPrevention enforcementCoordination : Bool) : Bool :=
  informationSharing && resourceSharing && jointPrevention && enforcementCoordination

theorem districtAnimalHealthCooperationRequiresEnforcementcoordination (enforcementCoordination : Bool) :
    districtAnimalHealthCooperation true true true enforcementCoordination = enforcementCoordination := by
  cases enforcementCoordination <;> rfl

example : districtAnimalHealthCooperation true true true true = true := by decide
example : districtAnimalHealthCooperation true true true false = false := by decide

/- 原文
第八条　本市加强动物防疫数字化建设，提升动物免疫、检疫、监测、执法监督、无害化处理等动物防疫工作数字化管理水平，实现饲养、屠宰、经营、运输、无害化处理等全链条可追溯，以及动物疫病监测、重大动物疫情和人畜共患传染病疫情处置、违法行为查处等信息互通与共享，推进动物防疫整体智治。
市人民政府农业农村主管部门应当会同市数据主管部门等单位建立健全统一、高效、兼容、便捷的动物防疫数字化系统。
-/

/- 市级系统建设。市农业农村主管部门会同市数据主管部门等单位建设数字化系统 -/
def animalHealthSystemCoordination (agricultureDepartmentLead cityDataDepartmentJoint : Bool) : Bool :=
  agricultureDepartmentLead && cityDataDepartmentJoint

theorem animalHealthSystemCoordinationRequiresCitydatadepartmentjoint (cityDataDepartmentJoint : Bool) :
    animalHealthSystemCoordination true cityDataDepartmentJoint = cityDataDepartmentJoint := by
  cases cityDataDepartmentJoint <;> rfl

example : animalHealthSystemCoordination true true = true := by decide
example : animalHealthSystemCoordination true false = false := by decide

/- 原文
第九条　各级人民政府和有关部门、新闻媒体，应当加强动物防疫法律法规和动物防疫知识的宣传，增强社会公众的动物防疫意识。
从事动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏、运输等活动的单位，应当加强对本单位职工动物防疫法律法规和动物防疫知识的教育培训。
-/

/- 单位教育培训。从事所列活动的单位应开展本单位职工的动物防疫法规和知识教育培训 -/
def animalHealthStaffTraining (legalEducation knowledgeEducation : Bool) : Bool :=
  legalEducation && knowledgeEducation

theorem animalHealthStaffTrainingRequiresKnowledgeeducation (knowledgeEducation : Bool) :
    animalHealthStaffTraining true knowledgeEducation = knowledgeEducation := by
  cases knowledgeEducation <;> rfl

example : animalHealthStaffTraining true true = true := by decide
example : animalHealthStaffTraining true false = false := by decide

/- 原文
第十条　市人民政府农业农村主管部门应当根据国务院农业农村主管部门确定的强制免疫动物疫病病种和区域，制定本市强制免疫计划；根据本市动物疫病流行情况，增加实施强制免疫的动物疫病病种和区域，报市人民政府批准后执行，并报国务院农业农村主管部门备案。
区县（自治县）人民政府农业农村主管部门应当根据本市动物疫病强制免疫计划，结合本行政区域动物疫病流行情况，制定动物疫病强制免疫实施方案并组织实施和监督检查，定期对本行政区域的强制免疫计划实施情况和效果进行评估，并向社会公布评估结果。
乡镇人民政府、街道办事处应当按照动物疫病强制免疫计划和实施方案，组织本辖区饲养动物的单位和个人做好动物疫病强制免疫、消毒等工作，协助做好监督检查；村民委员会、居民委员会协助做好相关工作。
-/

/- 新增事项审批备案。市级增加强制免疫病种和区域需经市政府批准后执行，并报国务院农业农村主管部门备案 -/
def additionalPlanAdministration (approvedBeforeExecution filedNationally : Bool) : Bool :=
  approvedBeforeExecution && filedNationally

theorem additionalPlanAdministrationRequiresFilednationally (filedNationally : Bool) :
    additionalPlanAdministration true filedNationally = filedNationally := by
  cases filedNationally <;> rfl

example : additionalPlanAdministration true true = true := by decide
example : additionalPlanAdministration true false = false := by decide

/- 原文
第十四条　市人民政府制定并组织实施本行政区域的无规定动物疫病区建设方案。区县（自治县）人民政府应当按照方案加强无规定动物疫病区建设。
鼓励和支持动物饲养场开展动物疫病净化，建设无规定动物疫病生物安全隔离区。
-/

/- 建设方案行政职责。由市政府制定并实施建设方案，区县政府按方案加强建设 -/
def animalDiseaseZonePlanning (cityAdoptsAndImplements districtFollowsPlan : Bool) : Bool :=
  cityAdoptsAndImplements && districtFollowsPlan

theorem animalDiseaseZonePlanningRequiresDistrictfollowsplan (districtFollowsPlan : Bool) :
    animalDiseaseZonePlanning true districtFollowsPlan = districtFollowsPlan := by
  cases districtFollowsPlan <;> rfl

example : animalDiseaseZonePlanning true true = true := by decide
example : animalDiseaseZonePlanning true false = false := by decide

/- 原文
第十六条　动物饲养场和隔离场所、动物屠宰加工场所、动物诊疗机构、动物和动物产品集中无害化处理场所以及其他饲养动物的单位和个人，应当按照规定将动物防疫相关信息录入动物防疫数字化系统。
-/

/- 信息录入职责。列明场所、机构或其他饲养动物的单位和个人应按规定录入有关信息 -/
def animalHealthDataEntry (listedResponsibleActor enteredInSystem : Bool) : Bool :=
  listedResponsibleActor && enteredInSystem

theorem animalHealthDataEntryRequiresEnteredinsystem (enteredInSystem : Bool) :
    animalHealthDataEntry true enteredInSystem = enteredInSystem := by
  cases enteredInSystem <;> rfl

example : animalHealthDataEntry true true = true := by decide
example : animalHealthDataEntry true false = false := by decide

/- 原文
第十七条　市、区县（自治县）人民政府农业农村、卫生健康、林业等有关部门应当建立重大动物疫病、人畜共患传染病、野生动物疫病等联防联控机制，及时相互通报信息。
-/

/- 部门间通报。农业农村、卫生健康、林业等部门建立联防联控机制并及时相互通报信息 -/
def interdepartmentalNotice (jointMechanism timelyMutualNotice : Bool) : Bool :=
  jointMechanism && timelyMutualNotice

theorem interdepartmentalNoticeRequiresTimelymutualnotice (timelyMutualNotice : Bool) :
    interdepartmentalNotice true timelyMutualNotice = timelyMutualNotice := by
  cases timelyMutualNotice <;> rfl

example : interdepartmentalNotice true true = true := by decide
example : interdepartmentalNotice true false = false := by decide

/- 原文
第二十条　市、区县（自治县）人民政府根据上级重大动物疫情应急预案和本地区的实际情况，制定重大动物疫情应急预案，报上一级人民政府农业农村主管部门备案，并抄送上一级人民政府应急管理部门。
市、区县（自治县）人民政府应当加强动物疫情应急基础设施、队伍建设以及物资储备，开展应急演练。
-/

/- 预案备案和抄送。市、区县政府将应急预案向上一级农业农村主管部门备案并抄送应急管理部门 -/
def emergencyPlanRouting (filedWithSuperiorAgriculture copiedToSuperiorEmergency : Bool) : Bool :=
  filedWithSuperiorAgriculture && copiedToSuperiorEmergency

theorem emergencyPlanRoutingRequiresCopiedtosuperioremergency (copiedToSuperiorEmergency : Bool) :
    emergencyPlanRouting true copiedToSuperiorEmergency = copiedToSuperiorEmergency := by
  cases copiedToSuperiorEmergency <;> rfl

example : emergencyPlanRouting true true = true := by decide
example : emergencyPlanRouting true false = false := by decide

/- 原文
第二十五条　集中无害化处理场所应当建立设施设备运行管理、清洗消毒、人员防护、生物安全、安全生产和应急处理等制度，安装视频监控设备，并建立台账，详细记录病死动物和病害动物产品的种类、数量（重量）、来源、运输车辆、交接情况、处理产物销售情况等信息。
-/

/- 处理场所台账。选取场所台账中的来源、交接情况与处理产物销售记录 -/
def treatmentLedger (sourceRecorded handoverRecorded salesRecorded : Bool) : Bool :=
  sourceRecorded && handoverRecorded && salesRecorded

theorem treatmentLedgerRequiresSalesrecorded (salesRecorded : Bool) :
    treatmentLedger true true salesRecorded = salesRecorded := by
  cases salesRecorded <;> rfl

example : treatmentLedger true true true = true := by decide
example : treatmentLedger true true false = false := by decide

/- 原文
第二十六条　执业兽医、乡村兽医应当按照所在地人民政府和农业农村主管部门的要求，参加动物疫病预防、控制和动物疫情扑灭等活动。
-/

/- 兽医参与责任主体。按所在地政府和农业农村部门的要求参加有关工作，责任主体为执业兽医或乡村兽医 -/
def veterinarianParticipation (locallyRequired coveredVeterinarian : Bool) : Bool :=
  locallyRequired && coveredVeterinarian

theorem veterinarianParticipationRequiresCoveredveterinarian (coveredVeterinarian : Bool) :
    veterinarianParticipation true coveredVeterinarian = coveredVeterinarian := by
  cases coveredVeterinarian <;> rfl

example : veterinarianParticipation true true = true := by decide
example : veterinarianParticipation true false = false := by decide

/- 原文
第二十八条　区县（自治县）人民政府和乡镇人民政府、街道办事处根据动物检疫工作需要，可以聘请符合条件的执业兽医、乡村兽医或者其他动物防疫技术人员，协助官方兽医实施动物、动物产品检疫。
动物饲养场、动物屠宰加工场所的执业兽医或者动物防疫技术人员，应当协助官方兽医实施动物、动物产品检疫。
-/

/- 聘请检疫辅助人员。区县、乡镇政府和街道可按检疫需要聘请符合条件的人员协助官方兽医 -/
def quarantineAssistantAppointment (eligibleAuthority quarantineNeed qualifiedAssistant : Bool) : Bool :=
  eligibleAuthority && quarantineNeed && qualifiedAssistant

theorem quarantineAssistantAppointmentRequiresQualifiedassistant (qualifiedAssistant : Bool) :
    quarantineAssistantAppointment true true qualifiedAssistant = qualifiedAssistant := by
  cases qualifiedAssistant <;> rfl

example : quarantineAssistantAppointment true true true = true := by decide
example : quarantineAssistantAppointment true true false = false := by decide

/- 原文
第二十九条　屠宰、出售、运输动物以及出售、运输动物产品前，货主应当按照规定申报检疫；申报检疫的，应当提交申报单以及国务院农业农村主管部门规定的其他材料，并对申报材料的真实性负责。
动物卫生监督机构或者乡镇、街道承担动物疫病防控职责的机构接到检疫申报后，应当及时指派官方兽医对动物、动物产品实施检疫；检疫合格的，出具检疫证明、加施检疫标志。实施检疫的官方兽医应当在检疫证明、检疫标志上签字或者盖章，并对检疫结论负责。
-/

/- 检疫申报材料。货主申报检疫时提交申报单及国家部门规定的其他材料，并对材料真实性负责 -/
def quarantineDeclarationDocuments (declarationForm otherRequiredMaterials ownerAcceptsResponsibility : Bool) : Bool :=
  declarationForm && otherRequiredMaterials && ownerAcceptsResponsibility

theorem quarantineDeclarationDocumentsRequiresOwneracceptsresponsibility (ownerAcceptsResponsibility : Bool) :
    quarantineDeclarationDocuments true true ownerAcceptsResponsibility = ownerAcceptsResponsibility := by
  cases ownerAcceptsResponsibility <;> rfl

example : quarantineDeclarationDocuments true true true = true := by decide
example : quarantineDeclarationDocuments true true false = false := by decide

/- 原文
第三十一条　从市外输入动物的，货主应当在运输前，将输入动物的种类、数量、产地、用途、运输路线、接收单位等信息录入动物防疫数字化系统。
-/

/- 跨市输入的信息录入时点。从市外输入动物时由货主在运输前向指定系统录入信息 -/
def incomingAnimalRecord (fromOutsideCity enteredByOwner enteredBeforeTransport : Bool) : Bool :=
  fromOutsideCity && enteredByOwner && enteredBeforeTransport

theorem incomingAnimalRecordRequiresEnteredbeforetransport (enteredBeforeTransport : Bool) :
    incomingAnimalRecord true true enteredBeforeTransport = enteredBeforeTransport := by
  cases enteredBeforeTransport <;> rfl

example : incomingAnimalRecord true true true = true := by decide
example : incomingAnimalRecord true true false = false := by decide

/- 原文
第三十四条　销售动物及动物产品实行检疫证明公示制，经营者应当采取张贴公告、电子数据信息查询等方式，将销售动物及动物产品的检疫证明信息进行公示。
-/

/- 销售时公示证明。销售动物及产品的经营者公示检疫证明信息，可用公告或电子查询等方式 -/
def quarantineCertificateDisclosure (coveredSale operatorMakesPublic : Bool) : Bool :=
  coveredSale && operatorMakesPublic

theorem quarantineCertificateDisclosureRequiresOperatormakespublic (operatorMakesPublic : Bool) :
    quarantineCertificateDisclosure true operatorMakesPublic = operatorMakesPublic := by
  cases operatorMakesPublic <;> rfl

example : quarantineCertificateDisclosure true true = true := by decide
example : quarantineCertificateDisclosure true false = false := by decide

/- 原文
第三十五条　市、区县（自治县）人民政府应当按照本级政府职责，将动物疫病的监测、预防、控制、净化、消灭，动物、动物产品的检疫和病死动物的无害化处理，以及监督管理所需经费纳入本级预算。
市、区县（自治县）人民政府应当按照本级政府职责，建立动物疫病防控物资储备制度，储备动物疫情应急处置所需物资。
-/

/- 政府预算责任。市、区县政府依本级职责将检疫及监督管理经费纳入本级预算 -/
def animalHealthBudget (sameLevelResponsibility quarantineFunded supervisionFunded : Bool) : Bool :=
  sameLevelResponsibility && quarantineFunded && supervisionFunded

theorem animalHealthBudgetRequiresSupervisionfunded (supervisionFunded : Bool) :
    animalHealthBudget true true supervisionFunded = supervisionFunded := by
  cases supervisionFunded <;> rfl

example : animalHealthBudget true true true = true := by decide
example : animalHealthBudget true true false = false := by decide

/- 原文
第三十七条　支持单位和个人参与动物防疫的宣传教育、疫情报告、志愿服务和捐赠等活动。支持培育动物防疫社会化服务主体，探索建立政府购买动物防疫社会化服务机制。
鼓励保险机构开展动物疫病保险业务，支持饲养动物的单位和个人参加动物疫病保险。
-/

/- 保险支持事项。鼓励保险机构开展动物疫病保险业务并支持饲养者参保 -/
def animalDiseaseInsuranceSupport (insurerEncouragement keeperParticipationSupport : Bool) : Bool :=
  insurerEncouragement && keeperParticipationSupport

theorem animalDiseaseInsuranceSupportRequiresKeeperparticipationsupport (keeperParticipationSupport : Bool) :
    animalDiseaseInsuranceSupport true keeperParticipationSupport = keeperParticipationSupport := by
  cases keeperParticipationSupport <;> rfl

example : animalDiseaseInsuranceSupport true true = true := by decide
example : animalDiseaseInsuranceSupport true false = false := by decide

/- 原文
第三十九条　市、区县（自治县）人民政府农业农村主管部门应当会同人力社保、财政、卫生健康等部门，对从事动物疫病预防、检疫、监督检查、现场处理疫情的人员，在工作中接触动物疫病病原体的人员，以及专职从事和直接接触有毒有害物质工作的人员，按照国家有关规定，采取有效的安全卫生防护、医疗保健措施，落实畜牧兽医医疗卫生津贴、农业有毒有害保健津贴等相关待遇。
有关单位应当依法为动物防疫人员缴纳工伤保险费。对因参与动物防疫工作致病、致残、死亡的人员，按照国家有关规定给予补助或者抚恤。
-/

/- 工伤保险缴费。有关单位应依法为动物防疫人员缴纳工伤保险费 -/
def animalHealthWorkerInsurance (responsibleEmployer animalHealthWorker insuranceContribution : Bool) : Bool :=
  responsibleEmployer && animalHealthWorker && insuranceContribution

theorem animalHealthWorkerInsuranceRequiresInsurancecontribution (insuranceContribution : Bool) :
    animalHealthWorkerInsurance true true insuranceContribution = insuranceContribution := by
  cases insuranceContribution <;> rfl

example : animalHealthWorkerInsurance true true true = true := by decide
example : animalHealthWorkerInsurance true true false = false := by decide

/- 原文
第四十一条　在动物饲养、屠宰、经营、隔离、运输、诊疗以及动物产品生产、经营、加工、贮藏、运输等活动中，存在重大动物疫情的发生、传播、蔓延隐患，未及时采取措施消除的，市、区县（自治县）人民政府农业农村主管部门可以对相关单位法定代表人或者主要负责人进行责任约谈。
-/

/- 责任约谈行政条件。存在重大疫情隐患且未及时采取措施消除时，主管部门可约谈法定代表人或主要负责人 -/
def animalHealthAccountabilityMeeting (coveredActivity majorRisk remediationOverdue : Bool) : Bool :=
  coveredActivity && majorRisk && remediationOverdue

theorem animalHealthAccountabilityMeetingRequiresRemediationoverdue (remediationOverdue : Bool) :
    animalHealthAccountabilityMeeting true true remediationOverdue = remediationOverdue := by
  cases remediationOverdue <;> rfl

example : animalHealthAccountabilityMeeting true true true = true := by decide
example : animalHealthAccountabilityMeeting true true false = false := by decide

/- 原文
第四十二条　本市各级人民政府、有关部门和单位的工作人员在动物防疫工作中滥用职权、玩忽职守或者徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 处分适用范围。本市政府、有关部门和单位工作人员在工作中滥用职权、玩忽职守或徇私舞弊，依法给予处分 -/
def animalHealthStaffDiscipline (coveredStaff misconductInAnimalHealthWork : Bool) : Bool :=
  coveredStaff && misconductInAnimalHealthWork

theorem animalHealthStaffDisciplineRequiresMisconductinanimalhealthwork (misconductInAnimalHealthWork : Bool) :
    animalHealthStaffDiscipline true misconductInAnimalHealthWork = misconductInAnimalHealthWork := by
  cases misconductInAnimalHealthWork <;> rfl

example : animalHealthStaffDiscipline true true = true := by decide
example : animalHealthStaffDiscipline true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市动物防疫条例»

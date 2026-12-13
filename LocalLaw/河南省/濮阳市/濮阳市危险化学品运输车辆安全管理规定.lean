import Std

/- 《濮阳市危险化学品运输车辆安全管理规定》
濮阳市人民代表大会常务委员会 · 索引公布日 2025-08-18，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa7180959b4
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市危险化学品运输车辆安全管理规定»

/- 原文
第一条　为了加强危险化学品运输车辆安全管理，规范危险化学品运输行为，保障人民群众生命财产安全，保护环境，根据《中华人民共和国道路运输条例》、《危险化学品安全管理条例》、《河南省道路运输条例》等有关法律、法规，结合本市实际，制定本规定。
-/

/- 立法目的中的公众保护和环境保护。保障人民群众生命财产安全、保护环境属于立法目的。 -/
def publicEnvironmentPurposes (protectsLivesAndProperty protectsEnvironment : Bool) : Bool :=
  protectsLivesAndProperty && protectsEnvironment

theorem publicEnvironmentPurposesRequiresBoth (protectsLivesAndProperty protectsEnvironment : Bool) :
    publicEnvironmentPurposes protectsLivesAndProperty protectsEnvironment = true ↔ protectsLivesAndProperty = true ∧ protectsEnvironment = true := by
  cases protectsLivesAndProperty <;> cases protectsEnvironment <;> decide

example : publicEnvironmentPurposes true true = true := by decide
example : publicEnvironmentPurposes true false = false := by decide

/- 原文
第二条　本市行政区域内危险化学品运输车辆在运输、装卸、停放、清洗等相关作业活动中的安全监督管理，适用本规定。
本规定所称危险化学品，是指具有毒害、腐蚀、爆炸、燃烧、助燃等性质，对人体、设施、环境具有危害的剧毒化学品和其他化学品，具体范围依照国务院有关部门依法确定并公布的目录执行。
本规定所称危险化学品运输车辆，是指满足特定技术条件和要求，从事危险化学品运输的载货汽车。
法律、法规对危险化学品运输车辆另有规定的，从其规定。
-/

/- 首款的地域及监管事项。本市行政区域内涉及规定所列车辆相关作业的安全监督管理适用本规定。 -/
def localSupervisionScope (withinCity supervisesCoveredOperations : Bool) : Bool :=
  withinCity && supervisesCoveredOperations

theorem localSupervisionScopeRequiresBoth (withinCity supervisesCoveredOperations : Bool) :
    localSupervisionScope withinCity supervisesCoveredOperations = true ↔ withinCity = true ∧ supervisesCoveredOperations = true := by
  cases withinCity <;> cases supervisesCoveredOperations <;> decide

example : localSupervisionScope true true = true := by decide
example : localSupervisionScope true false = false := by decide

/- 原文
第五条　从事危险化学品运输的企业或者单位应当具备法律、法规等规定的条件，依法取得危险货物道路运输许可，并符合下列要求：
（一）具有符合国家标准和要求，并经检验合格的危险化学品运输车辆及设备，确保车载卫星定位装置和智能视频监控报警装置正常运行；
（二）具备满足管理需求的办公场所和符合国家、行业、地方标准等要求的停车场地；
（三）配备与运输的危险化学品性质相适应的安全防护、应急救援、环境保护和消防设施设备；
（四）足额配备具有从业资格的驾驶人员、装卸管理人员和押运人员，以及经过岗前培训并且考试合格的专职安全管理人员和专职动态监控人员，对从业人员和安全管理人员进行经常性安全教育、法制教育和定期岗位技术培训；
（五）强化和落实安全生产主体责任，建立健全全员安全生产责任制和安全生产规章制度，制定危险化学品事故应急救援预案，并定期组织演练；
（六）按照国家有关规定维护、检测、使用和管理危险化学品运输车辆，确保车辆技术状况良好；
（七）法律、法规规定的其他要求。
-/

/- 首句的经营准入前提。有关企业或单位须具备法律法规等规定条件并依法取得危险货物道路运输许可。 -/
def carrierEntryPrerequisites (meetsLegalConditions hasLawfulLicense : Bool) : Bool :=
  meetsLegalConditions && hasLawfulLicense

theorem carrierEntryPrerequisitesRequiresBoth (meetsLegalConditions hasLawfulLicense : Bool) :
    carrierEntryPrerequisites meetsLegalConditions hasLawfulLicense = true ↔ meetsLegalConditions = true ∧ hasLawfulLicense = true := by
  cases meetsLegalConditions <;> cases hasLawfulLicense <;> decide

example : carrierEntryPrerequisites true true = true := by decide
example : carrierEntryPrerequisites true false = false := by decide

/- 原文
第七条　危险化学品运输过程中，驾驶人员应当确保罐式车辆罐体、可移动罐柜、罐式集装箱的关闭装置处于关闭状态，遵守道路交通安全法律、法规规定，按照指定的行车时间和路线运输危险化学品，不得超速驾驶、疲劳驾驶。
押运人员应当对危险化学品运输进行全程监管。
驾驶人员、押运人员应当确保车辆卫星定位、智能视频监控报警等动态监控装置正常运行，运输全程通讯畅通。
驾驶人员、押运人员不得非法卸载、分装或者并车装载所运输危险化学品。
装卸管理人员应当按照安全作业规程对危险化学品运输作业进行现场监督，确保装卸安全。
-/

/- 装卸管理人员的监督职责。装卸管理人员应按照安全作业规程进行现场监督。 -/
def handlingManagerOversight (onSiteOversight followsSafetyProcedures : Bool) : Bool :=
  onSiteOversight && followsSafetyProcedures

theorem handlingManagerOversightRequiresBoth (onSiteOversight followsSafetyProcedures : Bool) :
    handlingManagerOversight onSiteOversight followsSafetyProcedures = true ↔ onSiteOversight = true ∧ followsSafetyProcedures = true := by
  cases onSiteOversight <;> cases followsSafetyProcedures <;> decide

example : handlingManagerOversight true true = true := by decide
example : handlingManagerOversight true false = false := by decide

/- 原文
第八条　危险化学品运输车辆应当符合国家标准的安全技术条件，并按照国家规定定期进行安全技术检验。罐式车辆的罐体、可移动罐柜、罐式集装箱应当由具备资质的检验检测机构进行安全性能和核定容积检验。
危险化学品运输车辆应当专车专用，不得使用运输有毒、感染性、腐蚀性危险化学品的车辆运输普通货物。
禁止使用报废的、擅自改装的、检测不合格的、车辆技术等级达不到一级的和其他不符合国家规定的车辆从事危险化学品运输。
-/

/- 首款的车辆检验行政要求。车辆须符合国家标准的安全技术条件，且依国家规定定期接受安全技术检验。 -/
def vehicleInspectionRequirements (meetsNationalSafetyStandards periodicInspectionsAsRequired : Bool) : Bool :=
  meetsNationalSafetyStandards && periodicInspectionsAsRequired

theorem vehicleInspectionRequirementsRequiresBoth (meetsNationalSafetyStandards periodicInspectionsAsRequired : Bool) :
    vehicleInspectionRequirements meetsNationalSafetyStandards periodicInspectionsAsRequired = true ↔ meetsNationalSafetyStandards = true ∧ periodicInspectionsAsRequired = true := by
  cases meetsNationalSafetyStandards <;> cases periodicInspectionsAsRequired <;> decide

example : vehicleInspectionRequirements true true = true := by decide
example : vehicleInspectionRequirements true false = false := by decide

/- 原文
第九条　危险化学品运输车辆应当悬挂或者喷涂符合国家标准的警示标志，随车携带与所载运介质相匹配的安全防护用品、应急救援器材和道路运输安全卡。
-/

/- 警示标志与随车安全卡。应悬挂或者喷涂符合国家标准的警示标志，并随车携带道路运输安全卡。 -/
def markingAndCardRequirements (hasStandardWarningMark carriesRoadSafetyCard : Bool) : Bool :=
  hasStandardWarningMark && carriesRoadSafetyCard

theorem markingAndCardRequirementsRequiresBoth (hasStandardWarningMark carriesRoadSafetyCard : Bool) :
    markingAndCardRequirements hasStandardWarningMark carriesRoadSafetyCard = true ↔ hasStandardWarningMark = true ∧ carriesRoadSafetyCard = true := by
  cases hasStandardWarningMark <;> cases carriesRoadSafetyCard <;> decide

example : markingAndCardRequirements true true = true := by decide
example : markingAndCardRequirements true false = false := by decide

/- 原文
第十条　危险化学品装货人应当在充装或者装载前查验以下事项，不符合要求的，不得充装或者装载：
（一）车辆是否具有有效行驶证和道路运输证，充装或者装载剧毒化学品的是否具有公安机关核发的剧毒化学品道路运输通行证；
（二）驾驶人员、押运人员是否具有有效资质证件；
（三）运输车辆、罐式车辆罐体、可移动罐柜、罐式集装箱是否在检验合格有效期内；
（四）所充装或者装载的危险化学品是否与运单载明的事项相一致；
（五）是否按照运输车辆的核定载质量装载危险化学品；
（六）所充装的危险化学品是否在罐式车辆罐体的适装介质列表范围内，或者满足可移动罐柜导则、罐式集装箱适用代码的要求；
（七）法律、法规规定的其他要求。
收货人应当及时收货，并按照安全操作规程进行卸货作业。
-/

/- 充装或装载前的人员资质查验。装货人须在充装或装载前查验驾驶人员和押运人员资质证件是否有效。 -/
def personnelCredentialCheck (validDriverCredential validEscortCredential : Bool) : Bool :=
  validDriverCredential && validEscortCredential

theorem personnelCredentialCheckRequiresBoth (validDriverCredential validEscortCredential : Bool) :
    personnelCredentialCheck validDriverCredential validEscortCredential = true ↔ validDriverCredential = true ∧ validEscortCredential = true := by
  cases validDriverCredential <;> cases validEscortCredential <;> decide

example : personnelCredentialCheck true true = true := by decide
example : personnelCredentialCheck true false = false := by decide

/- 原文
第十一条　危险化学品运输企业或者单位应当到具有污染物处理能力的机构对罐式车辆罐体、可移动罐柜、罐式集装箱进行清洗（置换）作业。废气、污水等污染物应当集中收集，消除污染，不得随意排放，污染环境。
鼓励有条件的危险化学品运输企业或者单位建设具有污染物处理能力的清洗场所，并对社会开放。
-/

/- 污染物集中管理。废气污水等污染物应集中收集并消除污染。 -/
def pollutionCollectionRequirements (pollutantsCollectedCentrally pollutionEliminated : Bool) : Bool :=
  pollutantsCollectedCentrally && pollutionEliminated

theorem pollutionCollectionRequirementsRequiresBoth (pollutantsCollectedCentrally pollutionEliminated : Bool) :
    pollutionCollectionRequirements pollutantsCollectedCentrally pollutionEliminated = true ↔ pollutantsCollectedCentrally = true ∧ pollutionEliminated = true := by
  cases pollutantsCollectedCentrally <;> cases pollutionEliminated <;> decide

example : pollutionCollectionRequirements true true = true := by decide
example : pollutionCollectionRequirements true false = false := by decide

/- 原文
第十二条　危险化学品运输企业或者单位应当按照国家有关机动车强制报废标准规定，为达到报废标准的危险化学品运输车辆及时到相关部门办理报废和注销营运手续。未办理报废手续但是申报注销营运手续的由交通运输主管部门通报公安机关依法处理。
-/

/- 申报注销时的部门通报。在条文所指车辆未办报废手续但已申报注销营运手续时，交通运输主管部门通报公安机关。 -/
def notifyPoliceOfDeregistration (scrappingFormalitiesPending deregistrationRequested : Bool) : Bool :=
  scrappingFormalitiesPending && deregistrationRequested

theorem notifyPoliceOfDeregistrationRequiresBoth (scrappingFormalitiesPending deregistrationRequested : Bool) :
    notifyPoliceOfDeregistration scrappingFormalitiesPending deregistrationRequested = true ↔ scrappingFormalitiesPending = true ∧ deregistrationRequested = true := by
  cases scrappingFormalitiesPending <;> cases deregistrationRequested <;> decide

example : notifyPoliceOfDeregistration true true = true := by decide
example : notifyPoliceOfDeregistration true false = false := by decide

/- 原文
第十四条　县、区人民政府应当在化工产业园区设置危险化学品运输车辆专用公共停车场或者临时停放点，并配备相应应急救援、处置等设施设备。
市、县、区人民政府应当结合危险化学品产业发展需求，统筹规划危险化学品运输综合停车站（场），引导社会资本投资建设，推动危险化学品运输车辆管理集约化、规范化、智能化。
鼓励企业共建共享集办公、停放、维修、清洗等服务于一体的危险化学品运输综合停车站（场），促进行业高质量发展。
-/

/- 化工产业园区的停放设施选项。县、区政府须在化工产业园区设置专用公共停车场或临时停放点。 -/
def parkParkingSiteOption (dedicatedPublicParking temporaryStoppingSite : Bool) : Bool :=
  dedicatedPublicParking || temporaryStoppingSite

theorem parkParkingSiteOptionIffEither (dedicatedPublicParking temporaryStoppingSite : Bool) :
    parkParkingSiteOption dedicatedPublicParking temporaryStoppingSite = true ↔ dedicatedPublicParking = true ∨ temporaryStoppingSite = true := by
  cases dedicatedPublicParking <;> cases temporaryStoppingSite <;> decide

example : parkParkingSiteOption false true = true := by decide
example : parkParkingSiteOption false false = false := by decide

/- 原文
第十八条　交通运输、公安、市场监管和应急管理等负有危险化学品运输车辆监管职责的部门应当建立协同监管机制，加强协作，共享信息，实施证据互认，根据需要开展联合执法。
-/

/- 负有监管职责部门之间的协作事项。部门应共享信息并实施证据互认。 -/
def regulatoryCooperationRequirements (sharesInformation recognizesEvidenceMutually : Bool) : Bool :=
  sharesInformation && recognizesEvidenceMutually

theorem regulatoryCooperationRequirementsRequiresBoth (sharesInformation recognizesEvidenceMutually : Bool) :
    regulatoryCooperationRequirements sharesInformation recognizesEvidenceMutually = true ↔ sharesInformation = true ∧ recognizesEvidenceMutually = true := by
  cases sharesInformation <;> cases recognizesEvidenceMutually <;> decide

example : regulatoryCooperationRequirements true true = true := by decide
example : regulatoryCooperationRequirements true false = false := by decide

/- 原文
第十九条　在危险化学品运输过程中发生燃烧、爆炸、污染、中毒或者被盗、被抢、丢失、流散、泄漏等事故的，驾驶人员、押运人员应当立即根据应急预案和《道路运输危险货物安全卡》的要求采取应急处置措施，并向事故发生地公安、交通运输主管部门和本运输企业或者单位报告。运输企业或者单位接到事故报告后，应当按照本单位危险化学品应急预案组织救援，并向事故发生地应急管理部门和生态环境、卫生健康主管部门报告。
事故所在地县、区人民政府应当立即组织应急管理、生态环境、公安、交通运输、卫生健康、消防救援等有关部门和机构，按照本区域危险化学品运输事故应急救援预案组织实施救援，采取必要的应急处置措施，减少事故损失，防止事故蔓延、扩大，不得拖延、推诿。
-/

/- 企业或单位接报后的对外报告对象。企业或单位接报后应向事发地应急管理部门及生态环境、卫生健康主管部门报告。 -/
def carrierExternalReports (reportedToLocalEmergencyDepartment reportedToLocalEnvironmentAndHealthDepartments : Bool) : Bool :=
  reportedToLocalEmergencyDepartment && reportedToLocalEnvironmentAndHealthDepartments

theorem carrierExternalReportsRequiresBoth (reportedToLocalEmergencyDepartment reportedToLocalEnvironmentAndHealthDepartments : Bool) :
    carrierExternalReports reportedToLocalEmergencyDepartment reportedToLocalEnvironmentAndHealthDepartments = true ↔ reportedToLocalEmergencyDepartment = true ∧ reportedToLocalEnvironmentAndHealthDepartments = true := by
  cases reportedToLocalEmergencyDepartment <;> cases reportedToLocalEnvironmentAndHealthDepartments <;> decide

example : carrierExternalReports true true = true := by decide
example : carrierExternalReports true false = false := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市危险化学品运输车辆安全管理规定»

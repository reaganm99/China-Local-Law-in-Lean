import Std

/- 《汕尾市基层公共卫生服务条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2024-08-02，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市基层公共卫生服务条例»

/- 原文
第七条　市、县级人民政府应当根据医疗机构设置规划，综合考虑服务人口、服务半径、交通状况、乡村形态变化、人口迁徙流动等因素合理配置基层医疗卫生机构，保障基层医疗卫生机构服务覆盖所有镇（街道）、村（社区），推进十五分钟健康服务圈建设。
县级人民政府应当按照基层医疗卫生机构能力标准配置业务用房、医疗仪器设备、医疗卫生人员等资源，提高基层医疗卫生机构健康管理、防病治病、重大疫情和突发公共卫生事件应对处置能力。
-/

/- 第一款服务规划。按规划兼顾服务人口、半径、交通、乡村变化和人口流动，同时覆盖镇街及村社区并推进十五分钟服务圈。 -/
def primaryCarePlanning (usesPlan considersPopulation considersRadius considersTransit considersVillageChanges considersMigration coversTowns coversVillages advancesFifteenMinuteCircle : Bool) : Bool :=
  usesPlan && considersPopulation && considersRadius && considersTransit && considersVillageChanges && considersMigration && coversTowns && coversVillages && advancesFifteenMinuteCircle

theorem primaryCarePlanning_requirements (usesPlan considersPopulation considersRadius considersTransit considersVillageChanges considersMigration coversTowns coversVillages advancesFifteenMinuteCircle : Bool) :
    primaryCarePlanning usesPlan considersPopulation considersRadius considersTransit considersVillageChanges considersMigration coversTowns coversVillages advancesFifteenMinuteCircle = true ↔ (usesPlan && considersPopulation && considersRadius && considersTransit && considersVillageChanges && considersMigration && coversTowns && coversVillages && advancesFifteenMinuteCircle) = true := Iff.rfl

example : primaryCarePlanning true true true true true true true true true = true := by decide
example : primaryCarePlanning true true true true true true true true false = false := by decide

/- 原文
第八条　县级人力资源社会保障、卫生健康主管部门应当按照规定科学设置基层医疗卫生机构岗位，合理提高中级、高级专业技术岗位比例，落实基层医疗卫生机构医师职称晋升倾斜政策。
-/

/- 基层岗位管理。依规设置岗位，合理提高中高级岗位比例，落实医师职称晋升倾斜。 -/
def primaryCareStaffing (postsSetPerRules improvesSeniorAndIntermediateShare appliesPromotionPreference : Bool) : Bool :=
  postsSetPerRules && improvesSeniorAndIntermediateShare && appliesPromotionPreference

theorem primaryCareStaffing_requirements (postsSetPerRules improvesSeniorAndIntermediateShare appliesPromotionPreference : Bool) :
    primaryCareStaffing postsSetPerRules improvesSeniorAndIntermediateShare appliesPromotionPreference = true ↔ (postsSetPerRules && improvesSeniorAndIntermediateShare && appliesPromotionPreference) = true := Iff.rfl

example : primaryCareStaffing true true true = true := by decide
example : primaryCareStaffing true true false = false := by decide

/- 原文
第十七条　镇卫生院和社区卫生服务中心应当设置符合要求的中医馆等中医综合服务区，按规定配备中医医师，并运用和推广适宜的中医药技术方法，发挥中医药在治未病、疾病治疗和康复护理等方面的优势，不断提高中医药服务水平。
社区卫生服务站和村卫生站（室）应当提供中医药服务，有条件的可以设置中医阁。
-/

/- 两类基层机构的服务配置。镇卫生院及社区卫生服务中心设置综合服务区并按规定配备中医医师，社区卫生服务站及村卫生站提供服务。 -/
def traditionalServiceProvision (isCenter hasServiceArea hasPrescribedStaff providesStationServices : Bool) : Bool :=
  if isCenter then hasServiceArea && hasPrescribedStaff else providesStationServices

theorem traditionalServiceProvision_requirements (isCenter hasServiceArea hasPrescribedStaff providesStationServices : Bool) :
    traditionalServiceProvision isCenter hasServiceArea hasPrescribedStaff providesStationServices = true ↔ (if isCenter then hasServiceArea && hasPrescribedStaff else providesStationServices) = true := Iff.rfl

example : traditionalServiceProvision false false false true = true := by decide
example : traditionalServiceProvision false false false false = false := by decide

/- 原文
第二十一条　市、县级人民政府应当健全以疾病预防控制机构为骨干，医疗机构为依托，基层医疗卫生机构为网底，职能清晰、机制顺畅、上下协同、防治结合的疾病预防控制体系。
各级人民政府应当建立健全集中统一高效的传染病疫情和突发公共卫生事件应急指挥体系，落实属地、部门、单位、个人责任，依法依规、科学防治、联防联控、群防群治，提高公共卫生的治理能力和水平。
二级以上医疗机构、镇卫生院、社区卫生服务中心应当有专门的科室并指定专门的人员承担传染病预防控制工作，提升传染病监测、筛查、转诊、随访等能力。
-/

/- 第一款组织关系。疾控机构为骨干、医疗机构为依托、基层机构为网底，并要求职责明确、机制顺畅、协同与防治结合。 -/
def publicHealthOrganization (hasPreventionBackbone hasMedicalSupport hasPrimaryNetwork clearDuties functionalMechanisms coordinatesLevels combinesPreventionAndCare : Bool) : Bool :=
  hasPreventionBackbone && hasMedicalSupport && hasPrimaryNetwork && clearDuties && functionalMechanisms && coordinatesLevels && combinesPreventionAndCare

theorem publicHealthOrganization_requirements (hasPreventionBackbone hasMedicalSupport hasPrimaryNetwork clearDuties functionalMechanisms coordinatesLevels combinesPreventionAndCare : Bool) :
    publicHealthOrganization hasPreventionBackbone hasMedicalSupport hasPrimaryNetwork clearDuties functionalMechanisms coordinatesLevels combinesPreventionAndCare = true ↔ (hasPreventionBackbone && hasMedicalSupport && hasPrimaryNetwork && clearDuties && functionalMechanisms && coordinatesLevels && combinesPreventionAndCare) = true := Iff.rfl

example : publicHealthOrganization true true true true true true true = true := by decide
example : publicHealthOrganization true true true true true true false = false := by decide

/- 原文
第二十二条　市、县级人民政府应当建立健全突发公共卫生事件应急工作机制，根据平急转换要求，完善体育场馆、展览馆、会展中心等公共基础设施，预留应急需求转换设备设施和改造空间，为临时性救治场所或者隔离区域提供条件。镇人民政府、街道办事处应当配合做好相关工作。
卫生健康主管部门、疾病预防控制机构应当依照职责为医疗卫生机构、学校、幼儿园、托育机构、养老机构、福利机构、救助管理机构、残疾人服务机构、体育场馆、高铁站、客运站、港口码头等人员密集的单位及其他可能引发传染病疫情的单位和基层组织制定本单位传染病疫情应急预案提供技术支持。
-/

/- 第一款行政职责。市县政府健全应急机制，完善公共基础设施并预留转换设备和改造空间，镇街配合。 -/
def emergencyFacilityAdministration (hasMechanism improvesPublicInfrastructure reservesEquipment reservesConversionSpace localAuthoritiesCooperate : Bool) : Bool :=
  hasMechanism && improvesPublicInfrastructure && reservesEquipment && reservesConversionSpace && localAuthoritiesCooperate

theorem emergencyFacilityAdministration_requirements (hasMechanism improvesPublicInfrastructure reservesEquipment reservesConversionSpace localAuthoritiesCooperate : Bool) :
    emergencyFacilityAdministration hasMechanism improvesPublicInfrastructure reservesEquipment reservesConversionSpace localAuthoritiesCooperate = true ↔ (hasMechanism && improvesPublicInfrastructure && reservesEquipment && reservesConversionSpace && localAuthoritiesCooperate) = true := Iff.rfl

example : emergencyFacilityAdministration true true true true true = true := by decide
example : emergencyFacilityAdministration true true true true false = false := by decide

/- 原文
第二十四条　突发公共卫生事件发生后，市、县级人民政府应当根据应急预案的要求成立突发事件应急指挥机构，由其统一领导、指挥、组织、协调辖区突发应急工作。镇人民政府、街道办事处、村（居）民委员会及其公共卫生委员会应当根据突发事件应急指挥机构的统一部署做好应急处置工作。
突发公共卫生事件发生后，基层医疗卫生机构应当在职责范围内参与公共卫生事件应急处置，采取必要的治疗、卫生防护和控制传播措施，并对被传染病病原体污染的场所、物品以及医疗废物，实施消毒和无害化处理等相关处置工作。
-/

/- 第一款事件指挥。应急事件发生后，市县依预案成立指挥机构并统一组织，镇街及基层委员会服从统一部署。 -/
def emergencyCommandResponse (eventOccurred commandEstablished unifiedDirection localExecution : Bool) : Bool :=
  !eventOccurred || (commandEstablished && unifiedDirection && localExecution)

theorem emergencyCommandResponse_requirements (eventOccurred commandEstablished unifiedDirection localExecution : Bool) :
    emergencyCommandResponse eventOccurred commandEstablished unifiedDirection localExecution = true ↔ (!eventOccurred || (commandEstablished && unifiedDirection && localExecution)) = true := Iff.rfl

example : emergencyCommandResponse true true true true = true := by decide
example : emergencyCommandResponse true true true false = false := by decide

/- 原文
第二十五条　市、县级人民政府应当建立健全分级分层分流救治体系，充实完善中西医结合的市、县专家组，组建可平急转换的医疗应急救治队伍，加强医疗应急救治队伍建设，提升应急响应和处置能力。
卫生健康主管部门应当按照医师、护士与床位数量比要求，组建呼吸内科、传染病科、心血管内科、神经内科、医院感染管理科、重症中医科、护理学等多学科一线救治团队，统筹人力资源调配，实行动态管理，做好人员储备，强化应急医疗救助人员的知识储备和培训演练。
镇卫生院、社区卫生服务中心应当完善急救设施设备，加强医务人员基本急救能力培训，健全急诊急救和巡诊服务体系，在应对突发公共卫生事件时，为急危重症患者提供及时、规范的急救和转诊服务。
-/

/- 第一款组织建设。市、县级政府建立分级分层分流救治体系，充实专家组、组建可平急转换队伍并加强队伍建设。 -/
def emergencyTeamAdministration (hasTieredSystem strengthensExpertGroups createsConvertibleTeams strengthensTeams : Bool) : Bool :=
  hasTieredSystem && strengthensExpertGroups && createsConvertibleTeams && strengthensTeams

theorem emergencyTeamAdministration_requirements (hasTieredSystem strengthensExpertGroups createsConvertibleTeams strengthensTeams : Bool) :
    emergencyTeamAdministration hasTieredSystem strengthensExpertGroups createsConvertibleTeams strengthensTeams = true ↔ (hasTieredSystem && strengthensExpertGroups && createsConvertibleTeams && strengthensTeams) = true := Iff.rfl

example : emergencyTeamAdministration true true true true = true := by decide
example : emergencyTeamAdministration true true true false = false := by decide

/- 原文
第二十七条　城市医疗集团和县域医疗卫生共同体的牵头医院应当建立医学影像、检查检验、病理诊断、药学服务和消毒供应等中心，为成员单位提供同质化服务，推行成员单位之间床位、号源、设备统筹使用，优先保障基层医疗卫生机构服务需要。在保障医疗质量的前提下，成员单位之间检查检验结果应当互认。
鼓励二级以上公立医院与镇卫生院、社区卫生服务中心建立专科专病协作关系，通过派驻管理人员、设置专家工作室、开设联合门诊和联合病房、建立远程医疗协作、教育培训协作、科研项目协作等方式，提升基层医疗服务能力与管理水平。
-/

/- 第一款检验结果互认。在保障医疗质量的前提下，集团或共同体成员单位之间的检查检验结果应互认。 -/
def mutualTestRecognitionRequired (bothAreMembers qualityAssured : Bool) : Bool :=
  bothAreMembers && qualityAssured

theorem mutualTestRecognitionRequired_requirements (bothAreMembers qualityAssured : Bool) :
    mutualTestRecognitionRequired bothAreMembers qualityAssured = true ↔ (bothAreMembers && qualityAssured) = true := Iff.rfl

example : mutualTestRecognitionRequired true true = true := by decide
example : mutualTestRecognitionRequired true false = false := by decide

/- 原文
第三十六条　市、县级人民政府应当加快信息化、智能化信息系统建设，推动跨区域、跨部门卫生健康信息互联互通，发挥“互联网+医疗健康”服务体系在公共卫生服务领域的作用。
市、县级人民政府应当推进应用互联网等信息技术拓展医疗服务空间和内容，推广远程会诊、预约转诊、互联网复诊、远程检查等方式，构建县镇村一体化远程医疗服务体系。鼓励有条件的医疗卫生机构通过镇、村党群服务中心的网络提供远程医疗服务。
鼓励基层医疗卫生机构与市、县级医院的检查检验结果互认。
发挥汕尾民情地图应用场景和大数据、人工智能、云计算等科技信息化手段在疫情监测分析、病毒溯源、防控救治、资源调配和智能化管理等方面的作用，提高科学精准处置水平。
-/

/- 第一、二款信息化建设义务。建设智慧系统、推动跨区域跨部门共享和互联网服务应用，并构建县镇村一体化远程医疗体系。 -/
def remoteCareAdministration (developsSmartSystems sharesAcrossRegions sharesAcrossDepartments advancesInternetServices buildsIntegratedRemoteCare : Bool) : Bool :=
  developsSmartSystems && sharesAcrossRegions && sharesAcrossDepartments && advancesInternetServices && buildsIntegratedRemoteCare

theorem remoteCareAdministration_requirements (developsSmartSystems sharesAcrossRegions sharesAcrossDepartments advancesInternetServices buildsIntegratedRemoteCare : Bool) :
    remoteCareAdministration developsSmartSystems sharesAcrossRegions sharesAcrossDepartments advancesInternetServices buildsIntegratedRemoteCare = true ↔ (developsSmartSystems && sharesAcrossRegions && sharesAcrossDepartments && advancesInternetServices && buildsIntegratedRemoteCare) = true := Iff.rfl

example : remoteCareAdministration true true true true true = true := by decide
example : remoteCareAdministration true true true true false = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市基层公共卫生服务条例»


/- 《汕尾市基层公共卫生服务条例》
汕尾市人民代表大会常务委员会 · 索引公布日 2024-08-02，施行日 2024-10-01
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ca11b425050
-/

namespace LocalLaw.«广东省».«汕尾市».«汕尾市基层公共卫生服务条例».Extra16

/- 原文
第十六条　从事预防接种工作的医疗机构应当加强预防接种门诊规范化建设，提高风险防范与应急处置能力，统筹做好日常预防接种和传染病暴发流行期间的应急接种工作。
-/

/- 节选第一项管理职责，即从事预防接种工作的医疗机构加强预防接种门诊规范化建设。医疗机构从事预防接种工作时，负有加强其预防接种门诊规范化建设的职责。 -/
def vaccinationClinicStandardizationRequired
    (isMedicalInstitution conductsVaccination : Bool) : Bool :=
  isMedicalInstitution && conductsVaccination

def vaccinationClinicStandardizationUnfulfilled
    (isMedicalInstitution conductsVaccination hasStrengthenedStandardization : Bool) : Bool :=
  vaccinationClinicStandardizationRequired isMedicalInstitution conductsVaccination &&
    !hasStrengthenedStandardization

theorem vaccinationClinicStandardizationUnfulfilledImpliesConditions
    (isMedicalInstitution conductsVaccination hasStrengthenedStandardization : Bool)
    (h : vaccinationClinicStandardizationUnfulfilled isMedicalInstitution
      conductsVaccination hasStrengthenedStandardization = true) :
    isMedicalInstitution = true ∧ conductsVaccination = true ∧
      hasStrengthenedStandardization = false := by
  cases isMedicalInstitution <;> cases conductsVaccination <;>
    cases hasStrengthenedStandardization <;>
    simp_all [vaccinationClinicStandardizationUnfulfilled,
      vaccinationClinicStandardizationRequired]

example : vaccinationClinicStandardizationUnfulfilled true true false = true := by decide
example : vaccinationClinicStandardizationUnfulfilled true false false = false := by decide
example : vaccinationClinicStandardizationUnfulfilled false true false = false := by decide
example : vaccinationClinicStandardizationUnfulfilled true true true = false := by decide

end LocalLaw.«广东省».«汕尾市».«汕尾市基层公共卫生服务条例».Extra16

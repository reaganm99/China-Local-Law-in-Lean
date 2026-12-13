import Std

/- 《武汉市禁毒条例》
武汉市人民代表大会常务委员会 · 索引公布日 2019-05-23，施行日 2019-06-26
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市禁毒条例»

/- 原文
第一条　为了预防和惩治毒品违法犯罪行为，保护公民身心健康，维护社会秩序，根据《中华人民共和国禁毒法》、国务院《戒毒条例》和《易制毒化学品管理条例》等法律法规，结合本市实际，制定本条例。
-/

/- 立法目的。预防惩治毒品违法犯罪，保护公民身心健康，维护社会秩序。 -/
def listedPurposes (prevention punishment health publicOrder : Bool) : Bool :=
  prevention && punishment && health && publicOrder
theorem listedPurposes_criterion (prevention punishment health publicOrder : Bool) :
    listedPurposes prevention punishment health publicOrder = (prevention && punishment && health && publicOrder) := rfl
example : listedPurposes true true true true = true := by decide
example : listedPurposes true false true true = false := by decide

/- 原文
第二条　本条例所称毒品，是指鸦片、海洛因、甲基苯丙胺（冰毒）、吗啡、大麻、可卡因，以及国家规定管制的其他能够使人形成瘾癖的麻醉药品和精神药品。
根据医疗、教学、科研的需要，依法可以生产、经营、使用、储存、运输麻醉药品和精神药品。
-/

/- 其他受管制药品定义。其他麻醉药品和精神药品须为国家规定管制且能使人形成瘾癖。 -/
def otherControlledDrug (narcoticOrPsychotropic nationallyControlled dependenceForming : Bool) : Bool :=
  narcoticOrPsychotropic && nationallyControlled && dependenceForming
theorem otherControlledDrug_criterion (narcoticOrPsychotropic nationallyControlled dependenceForming : Bool) :
    otherControlledDrug narcoticOrPsychotropic nationallyControlled dependenceForming = (narcoticOrPsychotropic && nationallyControlled && dependenceForming) := rfl
example : otherControlledDrug true true true = true := by decide
example : otherControlledDrug true false true = false := by decide

/- 原文
第四条　禁毒工作坚持预防为主，综合治理，禁种、禁制、禁贩、禁吸并举的方针，依法严厉打击毒品违法犯罪行为。
-/

/- 工作方针。预防为主、综合治理并坚持四项禁止并举。 -/
def policyCoverage (prevention integrated parallelProhibitions : Bool) : Bool :=
  prevention && integrated && parallelProhibitions
theorem policyCoverage_criterion (prevention integrated parallelProhibitions : Bool) :
    policyCoverage prevention integrated parallelProhibitions = (prevention && integrated && parallelProhibitions) := rfl
example : policyCoverage true true true = true := by decide
example : policyCoverage true true false = false := by decide

/- 原文
第七条　禁毒委员会成员单位应当按照禁毒工作责任分工，依法履行下列职责：
（一）公安机关负责毒品查缉，毒品犯罪案件侦查，毒品行政违法案件查处，毒品原植物禁种，吸毒人员的查处、登记、动态管控，本系统强制隔离戒毒场所的管理，以及易制毒化学品的相关监督管理等工作；
（二）司法行政部门负责本系统强制隔离戒毒场所的管理，组织推动禁毒法治宣传教育等工作；
（三）卫生健康部门负责医疗机构麻醉药品、精神药品以及戒毒医疗机构的监督管理，指导戒毒医疗服务和吸毒所致精神障碍救治等工作；
（四）市场监督管理部门负责药品类易制毒化学品、麻醉药品和精神药品的相关监督管理，药物滥用监测等工作；
（五）应急管理部门负责非药品类易制毒化学品的安全监督管理等工作；
（六）教育行政部门负责组织、督导学校开展毒品预防教育工作；
（七）民政部门负责对符合条件的困难家庭戒毒康复人员提供救助服务；
（八）人力资源和社会保障部门负责戒毒康复人员的就业指导、职业培训和就业岗位推荐等工作；
（九）工会、共产主义青年团、妇女联合会应当结合各自工作，组织开展禁毒宣传、社会帮扶、志愿服务活动；
（十）禁毒委员会其他成员单位应当按照各自职责协同做好禁毒相关工作。
-/

/- 教育行政职责。组织、督导学校开展预防教育。 -/
def schoolOversight (educationAuthority organizes supervises : Bool) : Bool :=
  educationAuthority && organizes && supervises
theorem schoolOversight_criterion (educationAuthority organizes supervises : Bool) :
    schoolOversight educationAuthority organizes supervises = (educationAuthority && organizes && supervises) := rfl
example : schoolOversight true true true = true := by decide
example : schoolOversight true true false = false := by decide

/- 原文
第十一条　市、区人民政府应当建立全社会共同参与的禁毒宣传教育工作体系，加强禁毒教育基地建设，普及毒品危害及预防知识，开展禁毒宣传教育。
-/

/- 两级政府职责。市区人民政府均应建立全社会参与的宣传教育工作体系。 -/
def educationCoverage (cityEstablished districtEstablished : Bool) : Bool :=
  cityEstablished && districtEstablished
theorem educationCoverage_criterion (cityEstablished districtEstablished : Bool) :
    educationCoverage cityEstablished districtEstablished = (cityEstablished && districtEstablished) := rfl
example : educationCoverage true true = true := by decide
example : educationCoverage true false = false := by decide

/- 原文
第十九条　生产、经营、购买、运输、储存、使用麻醉药品、精神药品和易制毒化学品的单位、企业及有关人员，应当严格执行法律法规和有关规定，建立健全内部管理制度，保证麻醉药品、精神药品和易制毒化学品的安全使用，防止流入非法渠道。
-/

/- 单位内部管理。涉规定活动的单位等应执行法规及有关规定并建立内部管理制度。 -/
def internalGovernance (covered goodRules followsLaw : Bool) : Bool :=
  !covered || (goodRules && followsLaw)
theorem internalGovernance_criterion (covered goodRules followsLaw : Bool) :
    internalGovernance covered goodRules followsLaw = (!covered || (goodRules && followsLaw)) := rfl
example : internalGovernance true true true = true := by decide
example : internalGovernance true false true = false := by decide

/- 原文
第二十一条　禁止在生产经营的食品中添加罂粟壳、罂粟籽、罂粟苗、大麻籽、大麻苗等毒品原植物、种子、幼苗及其制品。
-/

/- 食品添加禁令。生产经营食品不得添加列举物品。 -/
def prohibitedAddition (coveredFood addedCoveredMaterial : Bool) : Bool :=
  coveredFood && addedCoveredMaterial
theorem prohibitedAddition_criterion (coveredFood addedCoveredMaterial : Bool) :
    prohibitedAddition coveredFood addedCoveredMaterial = (coveredFood && addedCoveredMaterial) := rfl
example : prohibitedAddition true true = true := by decide
example : prohibitedAddition false true = false := by decide

/- 原文
第二十四条　公安、市场监督管理、邮政、应急管理、卫生健康、交通运输、商务、海关、网信等部门应当加强对麻醉药品、精神药品和易制毒化学品的监管，建立信息共享、流向追溯、责任倒查等制度。
-/

/- 部门监管制度。建立信息共享、流向追溯和责任倒查制度。 -/
def regulatoryMechanisms (sharing tracing accountability : Bool) : Bool :=
  sharing && tracing && accountability
theorem regulatoryMechanisms_criterion (sharing tracing accountability : Bool) :
    regulatoryMechanisms sharing tracing accountability = (sharing && tracing && accountability) := rfl
example : regulatoryMechanisms true true true = true := by decide
example : regulatoryMechanisms true true false = false := by decide

/- 原文
第二十八条　对依法收缴、查获的易制毒化学品，可以回收利用的，交有资质的易制毒化学品生产、经营、使用单位回收；无法回收利用的，应当依照环境保护法律法规的规定，按照危险废物进行管理，在生态环境部门和公安机关的监督下，移交具备销毁易制毒化学品能力的危险废物无害化处理处置单位进行无害化处理。其中，对收缴、查获的第一类中的药品类易制毒化学品，一律销毁。
-/

/- 回收交接。依法收缴查获且允许回收的物品交有资质单位回收。 -/
def recoveryTransferApplies (seized recyclable mandatoryDestruction : Bool) : Bool :=
  seized && recyclable && !mandatoryDestruction
theorem recoveryTransferApplies_criterion (seized recyclable mandatoryDestruction : Bool) :
    recoveryTransferApplies seized recyclable mandatoryDestruction = (seized && recyclable && !mandatoryDestruction) := rfl
example : recoveryTransferApplies true true false = true := by decide
example : recoveryTransferApplies true true true = false := by decide

/- 原文
第二十九条　药品零售企业应当严格执行含麻黄素等特殊药品复方制剂实名登记、医用单张处方最大剂量、专柜专人管理等规定；发现一个月内三次以上购买含麻黄素等特殊药品复方制剂的，应当及时向市场监督管理部门报告。
药品生产、批发企业发现出售的含麻黄素等特殊药品复方制剂被用于非法目的的，应当立即停止销售，并向市场监督管理部门或者公安机关报告。
市场监督管理部门应当加强对含麻黄素等特殊药品复方制剂的监督检查，依法查处违法行为。
-/

/- 生产批发企业报告。发现所售制剂用于非法目的应立即停销，并报告市场监管部门或公安机关。 -/
def respondToIllicitUse (found stopped reportedToRegulator reportedToPolice : Bool) : Bool :=
  !found || (stopped && (reportedToRegulator || reportedToPolice))
theorem respondToIllicitUse_criterion (found stopped reportedToRegulator reportedToPolice : Bool) :
    respondToIllicitUse found stopped reportedToRegulator reportedToPolice = (!found || (stopped && (reportedToRegulator || reportedToPolice))) := rfl
example : respondToIllicitUse true true false true = true := by decide
example : respondToIllicitUse true false true true = false := by decide

/- 原文
第三十五条　符合参加戒毒药物维持治疗条件的戒毒人员，由本人申请，并经戒毒药物维持治疗机构登记，可以依法参加使用戒毒药物维持治疗。登记参加戒毒药物维持治疗的戒毒人员的信息应当及时报公安机关备案。
-/

/- 登记后的备案。已登记参加药物维持治疗的人员信息应及时报公安机关备案。 -/
def participantFiling (registered timelyPoliceFiling : Bool) : Bool :=
  !registered || timelyPoliceFiling
theorem participantFiling_criterion (registered timelyPoliceFiling : Bool) :
    participantFiling registered timelyPoliceFiling = (!registered || timelyPoliceFiling) := rfl
example : participantFiling true true = true := by decide
example : participantFiling true false = false := by decide

/- 原文
第四十七条　吸毒人员的个人信息依法予以保护，除法律法规另有规定外，相关部门不得公开或者向其他单位、个人提供。
-/

/- 个人信息保护。没有法律法规例外时，部门不得公开或提供受保护的个人信息。 -/
def disclosureProhibited (covered disclosed legalException : Bool) : Bool :=
  covered && disclosed && !legalException
theorem disclosureProhibited_criterion (covered disclosed legalException : Bool) :
    disclosureProhibited covered disclosed legalException = (covered && disclosed && !legalException) := rfl
example : disclosureProhibited true true false = true := by decide
example : disclosureProhibited true true true = false := by decide

/- 原文
第五十条　违反本条例第十八条和第二十二条第一款规定，酒店旅馆、歌舞娱乐、游艺娱乐、酒吧、桑拿、足浴、互联网上网服务等营业场所的经营者或者管理者未按照规定建立预防毒品违法犯罪日常巡查制度的，或者未按照规定对从业人员进行毒品预防教育培训、签订禁毒责任书的，或者未按照规定在场所显著位置张贴或者摆放禁毒警示标志、禁毒宣传品、公布举报方式，由公安机关责令限期改正，给予警告；拒不改正的，责令停业整顿一个月至三个月。
-/

/- 停业整顿前提。列举违法情形经责令改正后拒不改正的责令停业整顿。 -/
def suspensionTrigger (listedViolation correctionOrdered refused : Bool) : Bool :=
  listedViolation && correctionOrdered && refused
theorem suspensionTrigger_criterion (listedViolation correctionOrdered refused : Bool) :
    suspensionTrigger listedViolation correctionOrdered refused = (listedViolation && correctionOrdered && refused) := rfl
example : suspensionTrigger true true true = true := by decide
example : suspensionTrigger true true false = false := by decide

/- 原文
第五十一条　违反本条例第二十条第一款规定，邮政、快递、物流寄递企业发现寄递疑似毒品或者非法寄递易制毒化学品，未及时向相关部门报告的，由相关主管部门依法予以处罚。
违反本条例第二十条第二款规定，货物代理、报关单位发现疑似毒品和易制毒化学品，未及时向相关部门报告的，由相关主管部门依法予以处罚。
-/

/- 未及时报告处罚。适用主体发现规定对象且未及时报告，由主管部门依法处罚。 -/
def lateReportPenalty (covered discovered timely : Bool) : Bool :=
  covered && discovered && !timely
theorem lateReportPenalty_criterion (covered discovered timely : Bool) :
    lateReportPenalty covered discovered timely = (covered && discovered && !timely) := rfl
example : lateReportPenalty true true false = true := by decide
example : lateReportPenalty true true true = false := by decide

/- 原文
第五十七条　本条例所称开发区，是指武汉东湖新技术开发区、武汉经济技术开发区；风景区，是指武汉市东湖生态旅游风景区。
-/

/- 开发区范围。指武汉东湖新技术开发区和武汉经济技术开发区。 -/
def definedDevelopmentZone (eastLakeHighTech economicTechnological : Bool) : Bool :=
  eastLakeHighTech || economicTechnological
theorem definedDevelopmentZone_criterion (eastLakeHighTech economicTechnological : Bool) :
    definedDevelopmentZone eastLakeHighTech economicTechnological = (eastLakeHighTech || economicTechnological) := rfl
example : definedDevelopmentZone false true = true := by decide
example : definedDevelopmentZone false false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市禁毒条例»


/- 《武汉市禁毒条例》
武汉市人民代表大会常务委员会 · 索引公布日 2019-05-23，施行日 2019-06-26
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市禁毒条例».Extra26

/- 原文
第二十六条　生产、经营、使用、储存国务院《易制毒化学品管理条例》规定的第一类易制毒化学品、醋酸酐和苯乙酸以及麻醉药品和精神药品的单位应当安装视频监控设施和报警装置，并与公安机关联网。
-/

/- 受管制单位监控管理义务。生产经营使用储存所列受管制物品的单位须有视频监控与报警设施并与公安机关联网。模型只核对义务。 -/
def regulatedMaterialMonitoringCompliance (unitHandlesCoveredMaterial hasVideoMonitoring hasAlarm connectedToPublicSecurity : Bool) : Bool :=
  !(unitHandlesCoveredMaterial) || (hasVideoMonitoring && hasAlarm && connectedToPublicSecurity)
theorem regulatedMaterialMonitoringComplianceRequired (hasVideoMonitoring hasAlarm connectedToPublicSecurity : Bool) :
    regulatedMaterialMonitoringCompliance true hasVideoMonitoring hasAlarm connectedToPublicSecurity = true ↔ hasVideoMonitoring = true ∧ hasAlarm = true ∧ connectedToPublicSecurity = true := by
  simp [regulatedMaterialMonitoringCompliance, Bool.and_eq_true, and_assoc]
example : regulatedMaterialMonitoringCompliance true true true true = true := by decide
example : regulatedMaterialMonitoringCompliance true false true true = false := by decide

/- 原文
第三十七条　戒毒场所应当坚持科学戒毒，根据戒毒人员吸食、注射毒品的种类、成瘾程度和戒断症状，进行医学戒治、心理矫治、认知矫正、康复训练、社会适应、延伸跟踪指导和评估。
-/

/- 戒毒场所管理与服务节选。戒毒场所遵循科学戒毒，依个人状况组织所列医疗、心理、康复、社会适应、跟踪和评估服务。 -/
def rehabilitationFacilityGovernance (coveredDrugTreatmentFacility scientificApproach assessesIndividualNeeds organizesMedicalAndPsychologicalServices organizesCognitiveRehabilitationAndSocialSupport followUpAndEvaluation : Bool) : Bool :=
  !(coveredDrugTreatmentFacility) || (scientificApproach && assessesIndividualNeeds && organizesMedicalAndPsychologicalServices && organizesCognitiveRehabilitationAndSocialSupport && followUpAndEvaluation)
theorem rehabilitationFacilityGovernanceRequired (scientificApproach assessesIndividualNeeds organizesMedicalAndPsychologicalServices organizesCognitiveRehabilitationAndSocialSupport followUpAndEvaluation : Bool) :
    rehabilitationFacilityGovernance true scientificApproach assessesIndividualNeeds organizesMedicalAndPsychologicalServices organizesCognitiveRehabilitationAndSocialSupport followUpAndEvaluation = true ↔ scientificApproach = true ∧ assessesIndividualNeeds = true ∧ organizesMedicalAndPsychologicalServices = true ∧ organizesCognitiveRehabilitationAndSocialSupport = true ∧ followUpAndEvaluation = true := by
  simp [rehabilitationFacilityGovernance, Bool.and_eq_true, and_assoc]
example : rehabilitationFacilityGovernance true true true true true true = true := by decide
example : rehabilitationFacilityGovernance true false true true true true = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市禁毒条例».Extra26

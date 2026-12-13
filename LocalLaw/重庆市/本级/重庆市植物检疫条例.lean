import Std

/- 《重庆市植物检疫条例》
重庆市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
-/

namespace LocalLaw.«重庆市».«本级».«重庆市植物检疫条例»

/- 原文
第一条　为了规范和加强植物检疫工作，防止植物有害生物传播蔓延，保障植物生态安全，促进农业、林业生产健康发展，根据《植物检疫条例》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 立法目的。农业和林业生产健康发展均属立法目的。 -/
def plantProductionAims (agriculture forestry : Bool) : Bool :=
  agriculture && forestry

theorem plantProductionAims_criterion (agriculture forestry : Bool) :
    plantProductionAims agriculture forestry = (agriculture && forestry) := rfl

example : plantProductionAims true true = true := rfl
example : plantProductionAims false true = false := rfl

/- 原文
第二条　本市行政区域内植物、植物产品的检疫，适用本条例。
进出境的植物、植物产品的检疫，适用相关法律、行政法规。
-/

/- 地方适用范围。本市行政区域内的植物或植物产品检疫适用本条例，进出境检疫另循有关法律法规。 -/
def municipalScope (withinMunicipality plantOrProduct domesticQuarantine : Bool) : Bool :=
  withinMunicipality && plantOrProduct && domesticQuarantine

theorem municipalScope_criterion (withinMunicipality plantOrProduct domesticQuarantine : Bool) :
    municipalScope withinMunicipality plantOrProduct domesticQuarantine = (withinMunicipality && plantOrProduct && domesticQuarantine) := rfl

example : municipalScope true true true = true := rfl
example : municipalScope false true true = false := rfl

/- 原文
第三条　市、区县（自治县）人民政府应当加强对植物检疫工作的领导，将植物检疫纳入国民经济与社会发展规划和防灾减灾计划，落实防治目标责任制，将植物有害生物监测、普查、检疫和疫情防控所需经费纳入本级财政预算。
乡（镇）人民政府、街道办事处应当根据植物检疫需要，做好本辖区内植物有害生物日常巡查、发现报告和协助除治等工作。
村（居）民委员会应当协助乡（镇）人民政府、街道办事处开展植物检疫相关工作。
-/

/- 政府规划。植物检疫应纳入国民经济与社会发展规划和防灾减灾计划。 -/
def planningInclusion (developmentPlan disasterPlan : Bool) : Bool :=
  developmentPlan && disasterPlan

theorem planningInclusion_criterion (developmentPlan disasterPlan : Bool) :
    planningInclusion developmentPlan disasterPlan = (developmentPlan && disasterPlan) := rfl

example : planningInclusion true true = true := rfl
example : planningInclusion false true = false := rfl

/- 原文
第四条　市、区县（自治县）农业、林业主管部门依据各自职责，负责本行政区域内植物检疫工作。市、区县（自治县）农业、林业主管部门应当制定植物疫情应急预案，建立完善植物检疫信息系统，加强植物检疫队伍和设施建设。
市、区县（自治县）人民政府其他有关部门依据各自职责，做好植物检疫相关工作。
-/

/- 主管部门职责。主管部门应制定应急预案并健全信息系统。 -/
def departmentPlanning (emergencyPlan informationSystem : Bool) : Bool :=
  emergencyPlan && informationSystem

theorem departmentPlanning_criterion (emergencyPlan informationSystem : Bool) :
    departmentPlanning emergencyPlan informationSystem = (emergencyPlan && informationSystem) := rfl

example : departmentPlanning true true = true := rfl
example : departmentPlanning false true = false := rfl

/- 原文
第五条　市、区县（自治县）农业、林业主管部门所属的植物检疫机构负责执行植物检疫任务：
（一）进入应施检疫的植物、植物产品的生产、加工、经营和存放等场所，实施疫情监测、调查和检疫；
（二）依法查验植物产地检疫证书和植物检疫证书，查阅、摘录和复制与植物检疫有关的货运单、合同、发票及其他单证，并询问有关人员；
（三）监督有关单位和个人进行隔离试种、消毒、除害处理，采取封锁、消灭等措施；
（四）组织植物检疫人员、涉检单位或者个人进行植物检疫知识培训。
-/

/- 文书查验。检疫机构依法查验产地检疫证书和植物检疫证书。 -/
def certificateInspection (originCertificate quarantineCertificate : Bool) : Bool :=
  originCertificate || quarantineCertificate

theorem certificateInspection_criterion (originCertificate quarantineCertificate : Bool) :
    certificateInspection originCertificate quarantineCertificate = (originCertificate || quarantineCertificate) := rfl

example : certificateInspection true false = true := rfl
example : certificateInspection false false = false := rfl

/- 原文
第七条　植物检疫机构应当根据工作需要配备专职检疫员，可以在科研、教学、生产、经营、技术推广、交通运输等单位聘请兼职植物检疫员，协助检疫工作。
农业、林业主管部门应当加强对检疫员的培训。
-/

/- 专职人员与培训。检疫机构按需配置专职检疫员，主管部门加强培训。 -/
def staffingAndTraining (staffedAsNeeded training : Bool) : Bool :=
  staffedAsNeeded && training

theorem staffingAndTraining_criterion (staffedAsNeeded training : Bool) :
    staffingAndTraining staffedAsNeeded training = (staffedAsNeeded && training) := rfl

example : staffingAndTraining true true = true := rfl
example : staffingAndTraining false true = false := rfl

/- 原文
第八条　植物检疫机构可以在植物、植物产品流通量大的车站、港口、机场、市场、仓库等设立植物检疫派出机构，开展植物检疫工作。
-/

/- 派出机构设置。流通量大的列举场所可设检疫派出机构。 -/
def branchSiteEligible (listedSite highFlow : Bool) : Bool :=
  listedSite && highFlow

theorem branchSiteEligible_criterion (listedSite highFlow : Bool) :
    branchSiteEligible listedSite highFlow = (listedSite && highFlow) := rfl

example : branchSiteEligible true true = true := rfl
example : branchSiteEligible false true = false := rfl

/- 原文
第十条　鼓励和支持公民、法人和其他组织依法参与植物检疫工作。
市、区县（自治县）人民政府及有关部门应当宣传普及植物检疫知识，增强公众防范植物疫情的意识和能力。
-/

/- 参与主体。公民、法人和其他组织属于依法参与的鼓励对象。 -/
def encouragedParticipant (citizen legalPerson otherOrganization : Bool) : Bool :=
  citizen || legalPerson || otherOrganization

theorem encouragedParticipant_criterion (citizen legalPerson otherOrganization : Bool) :
    encouragedParticipant citizen legalPerson otherOrganization = (citizen || legalPerson || otherOrganization) := rfl

example : encouragedParticipant true false false = true := rfl
example : encouragedParticipant false false false = false := rfl

/- 原文
第十一条　市、区县（自治县）农业、林业主管部门应当建立完善监测预警体系，对植物有害生物实施动态监测，每五年组织开展一次农业、林业植物有害生物普查。
发现植物有害生物发生情况的单位和个人，应当及时向所在地乡（镇）人民政府、街道办事处或者区县（自治县）农业、林业主管部门报告。
发生疫情的，市、区县（自治县）农业、林业主管部门应当及时组织专题调查，确定植物有害生物发生范围和程度，并按照国家有关规定报国务院农业、林业主管部门备案。
-/

/- 定期普查。以五年为一轮安排农业和林业植物有害生物普查。 -/
def surveyDue (elapsedYears : Nat) : Bool :=
  decide (5 ≤ elapsedYears)

theorem surveyDue_criterion (elapsedYears : Nat) :
    surveyDue elapsedYears = (decide (5 ≤ elapsedYears)) := rfl

example : surveyDue 5 = true := rfl
example : surveyDue 4 = false := rfl

/- 原文
第十二条　除国家公布的植物检疫性有害生物名单和应施检疫的植物、植物产品名单外，市农业、林业主管部门应当根据有害生物随植物、植物产品传播的危险性，确定和调整本市检疫性有害生物和应施检疫植物、植物产品的补充名单，报国务院农业、林业主管部门备案。
-/

/- 补充名单备案。确定或调整补充名单均应报国务院主管部门备案。 -/
def supplementFilingRequired (initialList revisedList : Bool) : Bool :=
  initialList || revisedList

theorem supplementFilingRequired_criterion (initialList revisedList : Bool) :
    supplementFilingRequired initialList revisedList = (initialList || revisedList) := rfl

example : supplementFilingRequired false true = true := rfl
example : supplementFilingRequired false false = false := rfl

/- 原文
第十三条　局部地区发生植物检疫性有害生物的，应当根据国家有关规定，划定疫区和疫点。
疫区划定方案由市农业、林业主管部门根据疫情发生与蔓延情况提出，报市人民政府批准发布，并报国务院农业、林业主管部门备案。
疫点划定方案由区县（自治县）农业、林业主管部门根据疫情发生与蔓延情况提出，报区县（自治县）人民政府批准发布，并报市农业、林业主管部门备案。
-/

/- 疫区方案报批与备案。仅涵盖疫区方案经市政府批准发布并向国务院主管部门备案的行政步骤。 -/
def zoneApprovalFiling (municipalApproval municipalPublication nationalFiling : Bool) : Bool :=
  municipalApproval && municipalPublication && nationalFiling

theorem zoneApprovalFiling_criterion (municipalApproval municipalPublication nationalFiling : Bool) :
    zoneApprovalFiling municipalApproval municipalPublication nationalFiling = (municipalApproval && municipalPublication && nationalFiling) := rfl

example : zoneApprovalFiling true true true = true := rfl
example : zoneApprovalFiling false true true = false := rfl

/- 原文
第十六条　在疫区、疫点及其相邻地区，植物检疫机构可以派人到道路联合检查站或者木材检查站，开展植物检疫工作；发生特大疫情时，经市人民政府批准，可以设立植物检疫检查站，开展植物检疫工作。
-/

/- 检查站审批。仅涵盖设立检查站须经市政府批准的行政条件。 -/
def inspectionStationApproval (majorEmergency municipalApproval : Bool) : Bool :=
  majorEmergency && municipalApproval

theorem inspectionStationApproval_criterion (majorEmergency municipalApproval : Bool) :
    inspectionStationApproval majorEmergency municipalApproval = (majorEmergency && municipalApproval) := rfl

example : inspectionStationApproval true true = true := rfl
example : inspectionStationApproval false true = false := rfl

/- 原文
第十七条　疫情跨省市、区县（自治县）的，市、区县（自治县）人民政府及其农业、林业主管部门应当建立联防联检联控机制，加强协作配合。
-/

/- 跨域协作。跨省市或跨区县触发联防联检联控义务。 -/
def jointCoordination (crossProvince crossCounty : Bool) : Bool :=
  crossProvince || crossCounty

theorem jointCoordination_criterion (crossProvince crossCounty : Bool) :
    jointCoordination crossProvince crossCounty = (crossProvince || crossCounty) := rfl

example : jointCoordination true false = true := rfl
example : jointCoordination false false = false := rfl

/- 原文
第十八条　从事选育、生产和经营应施检疫的植物、植物产品的单位或者个人，应当建立健全植物检疫内部管理制度，配备必要的人员，做好植物检疫相关工作。
-/

/- 内部管理。相关单位或个人须建立内部管理制度并配备必要人员。 -/
def internalManagement (internalRules necessaryStaff : Bool) : Bool :=
  internalRules && necessaryStaff

theorem internalManagement_criterion (internalRules necessaryStaff : Bool) :
    internalManagement internalRules necessaryStaff = (internalRules && necessaryStaff) := rfl

example : internalManagement true true = true := rfl
example : internalManagement false true = false := rfl

/- 原文
第十九条　植物检疫机构对选育、生产和经营应施检疫的植物、植物产品的单位或者个人，实行植物检疫登记制度。
植物检疫登记的具体办法，由市人民政府制定。
-/

/- 登记制度适用。涉及应施检疫的植物或植物产品并从事选育、生产或经营，属于登记制度范围。 -/
def registrationScope (regulatedItem regulatedActivity : Bool) : Bool :=
  regulatedItem && regulatedActivity

theorem registrationScope_criterion (regulatedItem regulatedActivity : Bool) :
    registrationScope regulatedItem regulatedActivity = (regulatedItem && regulatedActivity) := rfl

example : registrationScope true true = true := rfl
example : registrationScope false true = false := rfl

/- 原文
第二十三条　市植物检疫机构或者其授权的植物检疫机构应当查验调入本行政区域内应施检疫的植物、植物产品的植物检疫证书，对无有效植物检疫证书，或者证物不符的应当进行补检。补检合格的，由植物检疫机构补发植物检疫证书。
-/

/- 补检触发。无有效检疫证书或证物不符，应当补检。 -/
def supplementalInspection (invalidCertificate certificateMismatch : Bool) : Bool :=
  invalidCertificate || certificateMismatch

theorem supplementalInspection_criterion (invalidCertificate certificateMismatch : Bool) :
    supplementalInspection invalidCertificate certificateMismatch = (invalidCertificate || certificateMismatch) := rfl

example : supplementalInspection true false = true := rfl
example : supplementalInspection false false = false := rfl

/- 原文
第二十五条　依照本条例第二十一条的规定应当实施检疫的植物和植物产品，承运人应当凭植物检疫证书承运或收寄。无植物检疫证书或者证物不符的，承运人不得承运或者收寄。植物检疫证书应随货运寄。收货人应当将植物检疫证书保存六个月以上备查。
-/

/- 凭证承运。承运或收寄须持有检疫证书且证物相符。 -/
def shipmentDocument (certificatePresent matchesGoods : Bool) : Bool :=
  certificatePresent && matchesGoods

theorem shipmentDocument_criterion (certificatePresent matchesGoods : Bool) :
    shipmentDocument certificatePresent matchesGoods = (certificatePresent && matchesGoods) := rfl

example : shipmentDocument true true = true := rfl
example : shipmentDocument false true = false := rfl

/- 原文
第二十七条　植物检疫机构发现检疫性有害生物的，应当责令其所有者或者经营者在植物检疫机构的监督和指导下限期除害处理，逾期不除害处理或者除害处理不合格的，由市、区县（自治县）植物检疫机构代为除害处理，费用由其所有者或者经营者承担。
发生疫情后，所有者或者经营者承担除害处理费用确有困难的，市、区县（自治县）人民政府应当给予补助。
-/

/- 费用补助。疫情发生后确有费用负担困难的所有者或经营者应获补助。 -/
def expenseAssistance (afterOutbreak paymentHardship : Bool) : Bool :=
  afterOutbreak && paymentHardship

theorem expenseAssistance_criterion (afterOutbreak paymentHardship : Bool) :
    expenseAssistance afterOutbreak paymentHardship = (afterOutbreak && paymentHardship) := rfl

example : expenseAssistance true true = true := rfl
example : expenseAssistance false true = false := rfl

/- 原文
第二十八条　发生疫情后，市、区县（自治县）人民政府应当启动应急预案，制定消除计划。新发生疫情应当在一年内基本消除；原有疫情应当明确基本消除时限，采取有力措施逐年减轻。
-/

/- 计划启动程序。发生疫情后市、区县政府应启动应急预案和制定消除计划。 -/
def outbreakPlanning (activation eliminationPlan : Bool) : Bool :=
  activation && eliminationPlan

theorem outbreakPlanning_criterion (activation eliminationPlan : Bool) :
    outbreakPlanning activation eliminationPlan = (activation && eliminationPlan) := rfl

example : outbreakPlanning true true = true := rfl
example : outbreakPlanning false true = false := rfl

/- 原文
第二十九条　市、区县（自治县）人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告重大疫情消除情况，并向社会公布。
-/

/- 年度报告和公开。重大疫情消除情况应每年向本级人大或常委会报告并向社会公布。 -/
def annualDisclosure (annual legislativeReport publicRelease : Bool) : Bool :=
  annual && legislativeReport && publicRelease

theorem annualDisclosure_criterion (annual legislativeReport publicRelease : Bool) :
    annualDisclosure annual legislativeReport publicRelease = (annual && legislativeReport && publicRelease) := rfl

example : annualDisclosure true true true = true := rfl
example : annualDisclosure false true true = false := rfl

/- 原文
第三十三条　国家工作人员在植物检疫工作中滥用职权、玩忽职守或者徇私舞弊的，依法给予处分；构成犯罪的，依法追究刑事责任。
-/

/- 处分事由。滥用职权、玩忽职守或徇私舞弊属于依法处分事由。 -/
def disciplineGround (abuseOfAuthority dereliction favoritism : Bool) : Bool :=
  abuseOfAuthority || dereliction || favoritism

theorem disciplineGround_criterion (abuseOfAuthority dereliction favoritism : Bool) :
    disciplineGround abuseOfAuthority dereliction favoritism = (abuseOfAuthority || dereliction || favoritism) := rfl

example : disciplineGround true false false = true := rfl
example : disciplineGround false false false = false := rfl

end LocalLaw.«重庆市».«本级».«重庆市植物检疫条例»


/- 《重庆市植物检疫条例》
重庆市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167a6da320b1f35
-/

namespace LocalLaw.«重庆市».«本级».«重庆市植物检疫条例».Extra6

/- 原文
第六条　农业植物检疫和林业植物检疫分工范围如下：
（一）农业植物检疫范围：粮、棉、油（不含木本油料）、麻、桑、茶、糖、菜、烟、水果、食用菌、绿肥等植物、植物的各部分，包括种子、苗木和其他繁殖材料，以及来源于上述植物，未经加工或者虽经加工仍有可能传播疫情的植物产品。
（二）林业植物检疫范围：乔木、灌木、竹类、干果、花卉、中药材、木本油料、香料、牧草和用于绿化的地被植物等林业植物、植物的各部分，包括种子、苗木和其他繁殖材料，以及来源于上述植物，未经加工或者虽经加工仍有可能传播疫情的植物产品。
-/

/- 农业和林业检疫分工。按条文所列农业或林业植物类别确定行政管辖，采用1表示农业、2表示林业、0表示不适用。 -/
inductive PlantOriginCategory where
  | agricultural | forestry | other
  deriving DecidableEq
def plantQuarantineJurisdiction : PlantOriginCategory → Nat
  | .agricultural => 1
  | .forestry => 2
  | .other => 0
theorem plantQuarantineJurisdictionClassification : plantQuarantineJurisdiction .agricultural = 1 := by rfl
example : plantQuarantineJurisdiction .agricultural = 1 := by decide
example : plantQuarantineJurisdiction .other ≠ 1 := by decide

/- 原文
第十五条　疫区、疫点内，可能被检疫性有害生物污染的生产机械、运输工具、场地和仓库等，其所有者、经营者应当在植物检疫机构的监督和指导下及时清洗、消毒。
-/

/- 疫区疫点管理义务。在划定区域且认定有污染风险时，所有者经营者在检疫机构监督指导下及时履行法定处置。 -/
def plantInspectionAdministrativeCompliance (designatedAffectedArea potentiallyContaminatedCoveredAsset inspectionAgencySupervision inspectionAgencyGuidance timelyLawfulTreatment : Bool) : Bool :=
  !(designatedAffectedArea && potentiallyContaminatedCoveredAsset) || (inspectionAgencySupervision && inspectionAgencyGuidance && timelyLawfulTreatment)
theorem plantInspectionAdministrativeComplianceRequired (inspectionAgencySupervision inspectionAgencyGuidance timelyLawfulTreatment : Bool) :
    plantInspectionAdministrativeCompliance true true inspectionAgencySupervision inspectionAgencyGuidance timelyLawfulTreatment = true ↔ inspectionAgencySupervision = true ∧ inspectionAgencyGuidance = true ∧ timelyLawfulTreatment = true := by
  simp [plantInspectionAdministrativeCompliance, Bool.and_eq_true, and_assoc]
example : plantInspectionAdministrativeCompliance true true true true true = true := by decide
example : plantInspectionAdministrativeCompliance true true false true true = false := by decide

/- 原文
第三十四条　本条例所称的植物产品，是指来源于植物未经加工或者虽经加工但仍有可能传播病虫害的产品，包括粮食、豆、棉花、油、麻、烟草、籽仁、干果、鲜果、蔬菜、花卉、生药材、木材、木质包装材料、饲料等。
-/

/- 植物产品定义。来源于植物且未经加工，或者虽经加工仍可能传播病虫害，属植物产品。 -/
def regulatedPlantProduct (plantOrigin unprocessed processedCanSpreadPestOrDisease : Bool) : Bool :=
  plantOrigin && (unprocessed || processedCanSpreadPestOrDisease)
theorem regulatedPlantProductIff (plantOrigin unprocessed processedCanSpreadPestOrDisease : Bool) :
    regulatedPlantProduct plantOrigin unprocessed processedCanSpreadPestOrDisease = true ↔
    plantOrigin = true ∧ (unprocessed = true ∨ processedCanSpreadPestOrDisease = true) := by
  simp [regulatedPlantProduct, Bool.and_eq_true, Bool.or_eq_true]
example : regulatedPlantProduct true false true = true := by decide
example : regulatedPlantProduct true false false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市植物检疫条例».Extra6

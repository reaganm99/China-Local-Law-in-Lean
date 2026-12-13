import Std

/- 《韶关市皇岗山芙蓉山莲花山保护条例》
韶关市人民代表大会常务委员会 · 索引公布日 2019-04-12，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市皇岗山芙蓉山莲花山保护条例»

/- 原文
第二条　本条例适用于本市城区内皇岗山（含鸡公山）、芙蓉山、莲花山（含稔菇山）以及田心工区（以下简称"三山"）的保护、规划、利用和管理，以及在"三山"游览、休闲、科学考察和进行文化教育等活动。
"三山"具体范围由市人民政府批准的"三山"保护规划确定。
"三山"的四至边界线应当设置界标或者其他边界标识。
-/

/- 保护规划和边界标识。由市政府批准的规划确定范围，并在四至边界线上设置界标或其他边界标识。 -/
def art2Complies (planApprovedByCity hasBoundaryMarkers : Bool) : Bool :=
  planApprovedByCity && hasBoundaryMarkers

theorem mountainBoundariesRequireApprovedPlan (planApprovedByCity hasBoundaryMarkers : Bool)
    (h : art2Complies planApprovedByCity hasBoundaryMarkers = true) : planApprovedByCity = true := by
  simp only [art2Complies, Bool.and_eq_true] at h
  exact h.1

example : art2Complies true true = true := by decide
example : art2Complies false true = false := by decide

/- 原文
第三条　"三山"的保护和利用应当遵循保护优先、科学规划、合理利用、统一管理、持续发展的原则。
-/

/- 保护和利用的五项原则。以是否符合保护优先、科学规划、合理利用、统一管理、持续发展为分项输入。 -/
def art3Complies (protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability : Bool) : Bool :=
  protectionPriority && scientificPlanning && reasonableUse && unifiedManagement && sustainability

theorem mountainUseRequiresProtectionPriority (protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability : Bool)
    (h : art3Complies protectionPriority scientificPlanning reasonableUse unifiedManagement sustainability = true) : protectionPriority = true := by
  simp only [art3Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1

example : art3Complies true true true true true = true := by decide
example : art3Complies false true true true true = false := by decide

/- 原文
第四条　市人民政府应当秉持"林在城中、城在林中、融城于山、融[山于]{.mark}城、山城相融、山水相融"的建设理念，利用"三山"自然风景资源，建设可供公众游览、休闲、科学考察和进行文化教育等活动的城市森林公园。
-/

/- 市政府设置城市森林公园。以利用三山自然风景资源建园和向公众开放相关活动的情况为输入。 -/
def art4Complies (usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation : Bool) : Bool :=
  usesMountainScenery && isUrbanForestPark && supportsPublicVisits && supportsLeisure && supportsScientificVisits && supportsCulturalEducation

theorem forestParkUsesMountainScenery (usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation : Bool)
    (h : art4Complies usesMountainScenery isUrbanForestPark supportsPublicVisits supportsLeisure supportsScientificVisits supportsCulturalEducation = true) : usesMountainScenery = true := by
  simp only [art4Complies, Bool.and_eq_true] at h
  exact h.1.1.1.1.1

example : art4Complies true true true true true true = true := by decide
example : art4Complies false true true true true true = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市皇岗山芙蓉山莲花山保护条例»


/- 《韶关市皇岗山芙蓉山莲花山保护条例》
韶关市人民代表大会常务委员会 · 索引公布日 2019-04-12，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbd3490e30d2
-/

namespace LocalLaw.«广东省».«韶关市».«韶关市皇岗山芙蓉山莲花山保护条例».Extra6

/- 原文
第六条　"三山"保护管理机构负责"三山"的日常保护和管理工作，履行以下职责：
（一）参与编制"三山"保护规划；
（二）参与组织、实施和监督"三山"自然、人文资源的管理与利用；
（三）制定"三山"保护管理制度，开展日常巡查管理工作；
（四）组织开展"三山"保护的宣传教育活动；
（五）配合有关主管部门做好"三山"保护的相关工作；
（六）市人民政府赋予的其他职责。
-/

/- 三山保护管理机构的日常职责。机构参与编制规划及资源管理利用，制定制度、巡查、宣传教育、配合主管部门并履行市政府所赋其他职责。 -/
def article6Rule (planParticipation resourceOrganizationImplementationSupervision managementRules patrol publicEducation departmentalCooperation otherAssignedDuties : Bool) : Bool :=
  planParticipation && resourceOrganizationImplementationSupervision && managementRules && patrol && publicEducation && departmentalCooperation && otherAssignedDuties

theorem a6ManagementDuties (planParticipation resourceOrganizationImplementationSupervision managementRules patrol publicEducation departmentalCooperation : Bool) :
    article6Rule planParticipation resourceOrganizationImplementationSupervision managementRules patrol publicEducation departmentalCooperation false = false := by
  simp [article6Rule]

example : article6Rule true true true true true true true = true := by decide
example : article6Rule true true true true true true false = false := by decide

/- 原文
第九条　鼓励、支持和引导单位和个人通过投资、捐赠、提供志愿服务、种植纪念树、营造纪念林等方式参与"三山"保护活动。
公众在"三山"保护范围内游览、观赏、休憩等活动应当遵守社会公德，举止文明，遵守"三山"保护的制度规定，爱护环境和公共设施。
-/

/- 三山保护的社会参与和保护范围内公众活动。单位和个人可以通过所列方式参与保护，范围内公众游览、观赏、休憩时须遵守公共道德和保护制度并爱护环境设施。 -/
inductive A9Contribution where
  | investment | donation | volunteer | commemorativeTree | commemorativeForest | unlisted

def a9ExpresslyEncouraged : A9Contribution → Bool
  | .unlisted => false
  | _ => true

def a9VisitorCompliance (inArea publicMorals civilBehavior rules environment facilities : Bool) : Bool :=
  !inArea || (publicMorals && civilBehavior && rules && environment && facilities)

theorem a9DonationAndVisitorDuties :
    a9ExpresslyEncouraged .donation = true ∧
    a9VisitorCompliance true true true false true true = false := by
  decide

example : a9VisitorCompliance true true true true true true = true := by decide
example : a9VisitorCompliance true true true true true false = false := by decide

/- 原文
第十二条　"三山"保护范围内的开发建设活动应当符合"三山"保护规划，禁止未经规划许可或违反规划许可修建建筑物、构筑物。
在"三山"保护范围内的建筑物和建设项目，其高度、色彩和建筑风格等应当与周围景观和环境相协调。建设单位、施工单位在"三山"保护范围内的开发建设活动，应当采取有效措施保护"三山"地质地貌、森林植被、文物古迹等自然、人文资源，自觉接受"三山"保护管理机构的管理。
-/

/- 三山保护范围内的建筑物、构筑物开发建设。此类建设须符合保护规划，具有并遵守规划许可，协调周围环境。建设、施工单位还须有效保护自然人文资源并接受机构管理。 -/
def article12Rule (inArea conformsPlan hasPlanningPermit compliesWithPermit landscapeHarmony safeguardsResources acceptsManagement : Bool) : Bool :=
  !inArea || (conformsPlan && hasPlanningPermit && compliesWithPermit && landscapeHarmony && safeguardsResources && acceptsManagement)

theorem a12ConstructionRequirements (inArea conformsPlan hasPlanningPermit compliesWithPermit landscapeHarmony safeguardsResources : Bool) :
    article12Rule inArea conformsPlan hasPlanningPermit compliesWithPermit landscapeHarmony safeguardsResources false = !inArea := by
  simp [article12Rule]

example : article12Rule true true true true true true true = true := by decide
example : article12Rule true true true true true true false = false := by decide

/- 原文
第十三条　"三山"保护范围内不得建设破坏森林资源和景观、妨碍游览、污染环境的工程设施，不得设立各类开发区；不得建设宾馆、招待所、培训中心、疗养院以及与"三山"森林风景资源保护无关的其他建筑物。已经建设的，应当按照"三山"保护规划逐步迁出。
-/

/- 三山保护范围内的建设、开发区及既有设施迁出。不得建设具有所列不利影响的工程设施、设立开发区或建设所列建筑。已经建设的，应按规划逐步迁出。 -/
def a13Prohibited (inArea harmfulEngineering developmentZone listedOrUnrelatedBuilding : Bool) : Bool :=
  inArea && (harmfulEngineering || developmentZone || listedOrUnrelatedBuilding)

def a13RelocationDuty (inArea harmfulEngineering developmentZone listedOrUnrelatedBuilding alreadyBuilt : Bool) : Bool :=
  a13Prohibited inArea harmfulEngineering developmentZone listedOrUnrelatedBuilding && alreadyBuilt

theorem a13ExistingFacilitiesRelocation (harmfulEngineering developmentZone listedOrUnrelatedBuilding : Bool) :
    a13RelocationDuty true harmfulEngineering developmentZone listedOrUnrelatedBuilding true =
      (harmfulEngineering || developmentZone || listedOrUnrelatedBuilding) := by
  cases harmfulEngineering <;> cases developmentZone <;> cases listedOrUnrelatedBuilding <;> rfl

example : a13RelocationDuty true false false true true = true := by decide
example : a13RelocationDuty true false false true false = false := by decide
example : a13RelocationDuty false true false false true = false := by decide

/- 原文
第十四条　"三山"周边新建的建（构）筑物高度、区域建筑密度，其建筑风格、色彩等应当与"三山"的自然环境和景观相协调。
-/

/- 三山周边新建建（构）筑物。高度、区域建筑密度、建筑风格及色彩等应与三山自然环境和景观协调。 -/
def article14Rule (newConstructionNearby heightHarmony densityHarmony styleHarmony colorHarmony : Bool) : Bool :=
  !newConstructionNearby || (heightHarmony && densityHarmony && styleHarmony && colorHarmony)

theorem a14SurroundingConstructionHarmony (newConstructionNearby heightHarmony densityHarmony styleHarmony : Bool) :
    article14Rule newConstructionNearby heightHarmony densityHarmony styleHarmony false = !newConstructionNearby := by
  simp [article14Rule]

example : article14Rule true true true true true = true := by decide
example : article14Rule true true true true false = false := by decide

/- 原文
第十五条　"三山"保护范围内的林木资源不得擅自砍伐；因人工营造的纯林改造、修筑游客安全防护设施和步行游览观光道路需要砍伐的，依照有关法律、法规的规定办理相关手续。
-/

/- 三山保护范围内的林木砍伐及列举情形的程序。区分擅自砍伐的禁止和三类所列必要砍伐应办理手续的义务。 -/
def a15UnauthorizedFellingForbidden (inArea unauthorized : Bool) : Bool :=
  inArea && unauthorized

def a15EnumeratedFellingCompliance
    (inArea plantationConversion visitorProtection touringPath formalities : Bool) : Bool :=
  !(inArea && (plantationConversion || visitorProtection || touringPath)) || formalities

theorem a15TouringPathNeedsFormalities (formalities : Bool) :
    a15EnumeratedFellingCompliance true false false true formalities = formalities := by rfl

example : a15EnumeratedFellingCompliance true false true false true = true := by decide
example : a15EnumeratedFellingCompliance true false false true false = false := by decide
example : a15UnauthorizedFellingForbidden true true = true := by decide
example : a15UnauthorizedFellingForbidden false true = false := by decide

/- 原文
第十六条　"三山"保护管理机构应当划定护林责任区，配备专职或兼职护林员。
"三山"保护管理机构应当建立护林防火责任制度，配备防火设施、设备，设置防火标志牌，划定禁火区和防火责任区，制定森林防火应急预案，定期开展防火检查，消除火灾隐患。
-/

/- 护林和防火的行政管理职责。机构划定护林责任区，至少配备专职或兼职护林员，并履行所列防火制度、配备、标志、划区、预案、检查及消除隐患职责。 -/
def a16ManagementCompliance
    (forestArea fullTime partTime fireSystem equipment signs noFireArea fireResponsibilityArea
      emergencyPlan inspections hazardsRemoved : Bool) : Bool :=
  forestArea && (fullTime || partTime) && fireSystem && equipment && signs && noFireArea &&
    fireResponsibilityArea && emergencyPlan && inspections && hazardsRemoved

theorem a16PartTimeRangersSufficeForStaffing (forestArea fireSystem equipment signs noFireArea
    fireResponsibilityArea emergencyPlan inspections hazardsRemoved : Bool) :
    a16ManagementCompliance forestArea false true fireSystem equipment signs noFireArea
      fireResponsibilityArea emergencyPlan inspections hazardsRemoved =
    (forestArea && fireSystem && equipment && signs && noFireArea && fireResponsibilityArea &&
      emergencyPlan && inspections && hazardsRemoved) := by cases forestArea <;> rfl

example : a16ManagementCompliance true false true true true true true true true true true = true := by decide
example : a16ManagementCompliance true false false true true true true true true true true = false := by decide
example : a16ManagementCompliance true true false true true true true true true false true = false := by decide

/- 原文
第十七条　"三山"保护管理机构应当针对森林生长发育特性，做好森林有害生物的调查、监测和防治工作。
-/

/- 森林有害生物的管理职责。机构依据森林生长发育特性履行调查、监测和防治职责。 -/
def article17Rule (growthCharacteristics survey monitoring controlDuty : Bool) : Bool :=
  growthCharacteristics && survey && monitoring && controlDuty

theorem a17ForestManagementDuties (growthCharacteristics survey monitoring : Bool) :
    article17Rule growthCharacteristics survey monitoring false = false := by
  simp [article17Rule]

example : article17Rule true true true true = true := by decide
example : article17Rule true true true false = false := by decide

/- 原文
第十八条　"三山"保护管理机构应当根据"三山"保护规划培育具有地方特色的风景林木，保持当地森林景观优势特征，提高森林风景资源的观赏价值。
-/

/- 三山风景林木培育。依保护规划培育地方特色风景林木，保持森林景观优势并提高观赏价值。 -/
def article18Rule (followsPlan localCharacter landscapeStrengths scenicValue : Bool) : Bool :=
  followsPlan && localCharacter && landscapeStrengths && scenicValue

theorem a18ScenicForestRequirements (followsPlan localCharacter landscapeStrengths : Bool) :
    article18Rule followsPlan localCharacter landscapeStrengths false = false := by
  simp [article18Rule]

example : article18Rule true true true true = true := by decide
example : article18Rule true true true false = false := by decide

/- 原文
第十九条　"三山"保护管理机构应当按照"三山"保护规划完善景观道路、观景平台、休憩设施、公共健身设施等建设，建设徒步、骑行等环山绿道，相应设置安全、环卫、残障设施及服务标识。
-/

/- 三山保护管理机构的公共设施建设。机构按保护规划完善景观道路、观景平台、休憩和公共健身设施，建设环山绿道及相应配套。 -/
def article19Rule (followsPlan scenicRoads viewingPlatforms restFacilities fitnessFacilities walkingCyclingGreenways safetyFacilities sanitationFacilities accessibilityFacilities serviceSigns : Bool) : Bool :=
  followsPlan && scenicRoads && viewingPlatforms && restFacilities && fitnessFacilities && walkingCyclingGreenways && safetyFacilities && sanitationFacilities && accessibilityFacilities && serviceSigns

theorem a19GreenwayAndPublicFacilities (followsPlan scenicRoads viewingPlatforms restFacilities fitnessFacilities walkingCyclingGreenways safetyFacilities sanitationFacilities accessibilityFacilities : Bool) :
    article19Rule followsPlan scenicRoads viewingPlatforms restFacilities fitnessFacilities walkingCyclingGreenways safetyFacilities sanitationFacilities accessibilityFacilities false = false := by
  simp [article19Rule]

example : article19Rule true true true true true true true true true true = true := by decide
example : article19Rule true true true true true true true true true false = false := by decide

/- 原文
第二十条　"三山"保护范围内依法从事摆摊设点、兜售物品等旅游服务性活动的经营者，应当在"三山"保护管理机构指定区域有序经营，并保持经营场地清洁。
-/

/- 保护范围内依法从事旅游服务活动的经营者。经营者须在指定区有序经营并保持经营场地清洁。 -/
def article20Rule (lawfulInAreaTourismVendor designatedArea orderly clean : Bool) : Bool :=
  !lawfulInAreaTourismVendor || (designatedArea && orderly && clean)

theorem a20TourismVendorsCompliance (lawfulInAreaTourismVendor designatedArea orderly : Bool) :
    article20Rule lawfulInAreaTourismVendor designatedArea orderly false = !lawfulInAreaTourismVendor := by
  simp [article20Rule]

example : article20Rule true true true true = true := by decide
example : article20Rule true true true false = false := by decide

/- 原文
第二十一条　进入"三山"保护范围内从事教学、科研、考察、采集标本或者开展影视拍摄等活动，应当经"三山"保护管理机构同意。
-/

/- 进入三山保护范围内从事列举活动的同意要求。教学、科研、考察、标本采集和影视拍摄等活动须经三山保护管理机构同意。本模型列出明文类别。 -/
inductive A21Activity where
  | teaching | research | survey | specimenCollection | filming | unlisted

def a21ExpressCategory : A21Activity → Bool
  | .unlisted => false
  | _ => true

def a21ConsentCompliance (inArea : Bool) (activity : A21Activity) (consent : Bool) : Bool :=
  !(inArea && a21ExpressCategory activity) || consent

theorem a21FilmingNeedsConsent (consent : Bool) :
    a21ConsentCompliance true .filming consent = consent := by rfl

example : a21ConsentCompliance true .teaching true = true := by decide
example : a21ConsentCompliance true .survey false = false := by decide
example : a21ConsentCompliance false .filming false = true := by decide

/- 原文
第二十七条　违反本条例第十二条、第十三条、第十五条规定，由"三山"保护管理机构制止违法行为，并报相关行政主管部门依法予以处罚。
-/

/- 违反第十二、十三、十五条时的执法职责。保护管理机构须制止违法并报告相关行政主管部门，由该主管部门依法处罚。 -/
def a27ResponseCompliance
    (breach12 breach13 breach15 stopped reported competentAuthorityPenalty : Bool) : Bool :=
  !(breach12 || breach13 || breach15) || (stopped && reported && competentAuthorityPenalty)

theorem a27AnyListedViolationTriggersResponse (breach12 breach13 breach15 : Bool)
    (violation : (breach12 || breach13 || breach15) = true) :
    a27ResponseCompliance breach12 breach13 breach15 true false true = false := by
  unfold a27ResponseCompliance
  rw [violation]
  rfl

example : a27ResponseCompliance false true false true true true = true := by decide
example : a27ResponseCompliance true false false false true true = false := by decide

/- 原文
第二十八条　国家机关及其工作人员、"三山"保护管理机构及其工作人员在"三山"保护工作中不履行相关职责，滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 三山保护工作中的玩忽职守等及直接责任人员处分。国家机关和管理机构及其工作人员在保护工作中出现所列问题时，依法处分直接负责主管人员及其他直接责任人员。 -/
def a28DisciplineApplies
    (withinProtectionWork coveredBodyOrStaff omission abuse neglect favoritism supervisor otherDirect : Bool) : Bool :=
  withinProtectionWork && coveredBodyOrStaff && (omission || abuse || neglect || favoritism) &&
    (supervisor || otherDirect)

theorem a28DisciplineRequiresDirectResponsibility
    (withinProtectionWork coveredBodyOrStaff omission abuse neglect favoritism : Bool) :
    a28DisciplineApplies withinProtectionWork coveredBodyOrStaff omission abuse neglect favoritism
      false false = false := by
  simp [a28DisciplineApplies]

example : a28DisciplineApplies true true false false true false false true = true := by decide
example : a28DisciplineApplies true true false false true false false false = false := by decide

/- 原文
第二十九条　"三山"保护范围内的军事禁区和军事管理区范围的划定和保护，依据《中华人民共和国军事设施保护法》和国家有关规定执行。
-/

/- 三山范围内的援引依据。仅检验本条明示的两类依据是否同时纳入。区域归属、事项和具体规范内容由外部核实。 -/
def a29RelevantReferences (inScope specialStatute nationalProvisions : Bool) : Bool :=
  inScope && specialStatute && nationalProvisions

theorem a29BothReferences (inScope specialStatute : Bool) :
    a29RelevantReferences inScope specialStatute false = false := by
  simp [a29RelevantReferences]
example : a29RelevantReferences true true true = true := by decide
example : a29RelevantReferences true false true = false := by decide

/- 原文
第三十条　本条例自2019年7月1[日起]{.mark}施行。
-/

/- 施行日。以八位年月日整数表示档案原文所载施行起点2019年7月1日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def a30ReachedEffectiveDate (yyyymmdd : Nat) : Bool := decide (20190701 ≤ yyyymmdd)

theorem a30EffectiveDateBoundary :
    a30ReachedEffectiveDate 20190701 = true ∧ a30ReachedEffectiveDate 20190630 = false := by decide

example : a30ReachedEffectiveDate 20190701 = true := by decide
example : a30ReachedEffectiveDate 20190630 = false := by decide

end LocalLaw.«广东省».«韶关市».«韶关市皇岗山芙蓉山莲花山保护条例».Extra6

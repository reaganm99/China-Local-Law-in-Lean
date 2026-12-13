import Std

/- 《黔西南布依族苗族自治州人民防空工程维护管理条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州人民防空工程维护管理条例»

/- 原文
第七条　人民防空工程的所有权归属，依照《中华人民共和国民法典》等法律的规定确定。人民防空工程可以依法办理不动产登记，不动产登记机构应当在不动产登记簿和附栏注明人民防空工程。
-/

/- 不动产登记。适用登记注明义务时，登记簿和附栏均须注明。 -/
def designationRecorded (register annex : Bool) : Bool :=
  register && annex

theorem annotation_requires_annex (register : Bool) :
    designationRecorded register false = false := by
  cases register <;> rfl

example : designationRecorded true true = true := rfl
example : designationRecorded false true = false := rfl

/- 原文
第十五条　违反本条例第十一条第一项至第四项规定的，由县级以上人民政府人民防空主管部门给予警告，责令限期改正，对个人并可处以1000元以上5000元以下罚款，对单位并可处以1万元以上5万元以下罚款；造成损失的，应当依法赔偿。
-/

/- 行政罚款数额。如决定并处罚款，个人和单位分别适用各自的含端点金额区间。 -/
def fineWithinRange (isEntity : Bool) (yuan : Nat) : Bool :=
  if isEntity then decide (10000 ≤ yuan ∧ yuan ≤ 50000)
  else decide (1000 ≤ yuan ∧ yuan ≤ 5000)

theorem individual_ceiling_excludes_entity :
    fineWithinRange false 5000 = true ∧ fineWithinRange true 5000 = false := by
  decide

example : fineWithinRange true 50000 = true := rfl
example : fineWithinRange false 999 = false := rfl

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州人民防空工程维护管理条例»


/- 《黔西南布依族苗族自治州人民防空工程维护管理条例》
黔西南布依族苗族自治州人民代表大会常务委员会 · 索引公布日 2023-12-14，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf13eba7a047d
-/

namespace LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州人民防空工程维护管理条例».Extra1

/- 原文
第一条　为了加强和规范人民防空工程维护管理工作，促进新型城镇化发展，确保人民防空工程的战时防护能力，保护人民群众生命财产安全，根据《中华人民共和国民法典》《中华人民共和国人民防空法》《贵州省人民防空条例》等法律、法规的规定，结合自治州实际，制定本条例。
-/

/- 立法目的与依据。规范维护管理、促进新型城镇化并保护人民生命财产，依据有关法律法规并结合自治州实际。 -/
def civilDefenseMaintenanceEnactment (standardizesMaintenance promotesUrbanization preservesProtectiveCapacity protectsLifeAndProperty basedOnApplicableLaw reflectsLocalConditions : Bool) : Bool :=
  standardizesMaintenance && promotesUrbanization && preservesProtectiveCapacity && protectsLifeAndProperty && basedOnApplicableLaw && reflectsLocalConditions

theorem civilDefenseMaintenanceEnactmentIff (standardizesMaintenance promotesUrbanization preservesProtectiveCapacity protectsLifeAndProperty basedOnApplicableLaw reflectsLocalConditions : Bool) :
    civilDefenseMaintenanceEnactment standardizesMaintenance promotesUrbanization preservesProtectiveCapacity protectsLifeAndProperty basedOnApplicableLaw reflectsLocalConditions = true ↔ standardizesMaintenance = true ∧ promotesUrbanization = true ∧ preservesProtectiveCapacity = true ∧ protectsLifeAndProperty = true ∧ basedOnApplicableLaw = true ∧ reflectsLocalConditions = true := by
  simp [civilDefenseMaintenanceEnactment, Bool.and_eq_true, and_assoc]

example : civilDefenseMaintenanceEnactment true true true true true true = true := by decide
example : civilDefenseMaintenanceEnactment false true true true true true = false := by decide
example : civilDefenseMaintenanceEnactment true false true true true true = false := by decide
example : civilDefenseMaintenanceEnactment true true false true true true = false := by decide
example : civilDefenseMaintenanceEnactment true true true false true true = false := by decide
example : civilDefenseMaintenanceEnactment true true true true false true = false := by decide
example : civilDefenseMaintenanceEnactment true true true true true false = false := by decide

/- 原文
第二条　自治州行政区域内各类人民防空工程及其附属设施的维护管理工作，适用本条例。
人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。
本条例所称人民防空工程维护管理是指对人民防空工程进行维修、保养、保护的计划、组织、指导和监督。
-/

/- 维护管理适用范围。自治州内各类人防工程及附属设施的维修、保养、保护的组织监督等管理工作受条例约束。 -/
inductive MaintainedProperty where
  | coveredProject | attachedFacility | other
  deriving DecidableEq
def civilDefenseMaintenanceScope (inPrefecture maintenanceManagement : Bool) (property : MaintainedProperty) : Bool :=
  inPrefecture && maintenanceManagement && (property != .other)
theorem civilDefenseMaintenanceScopeIff (inPrefecture maintenanceManagement : Bool) :
    civilDefenseMaintenanceScope inPrefecture maintenanceManagement .attachedFacility = true ↔
    inPrefecture = true ∧ maintenanceManagement = true := by
  simp [civilDefenseMaintenanceScope, Bool.and_eq_true]
example : civilDefenseMaintenanceScope true true .attachedFacility = true := by decide
example : civilDefenseMaintenanceScope false true .attachedFacility = false := by decide

/- 原文
第三条　城市新建民用建筑，应当依照法律、法规和有关规定修建防空地下室。因地质、地形等客观条件限制不宜修建的，建设单位经依法报请人民防空主管部门批准，可以不修建防空地下室，但应当缴纳易地建设费，由人民防空主管部门统一规划修建公用的人民防空工程。
-/

/- 建造义务与易地建设。新建民用建筑原则上依法修建；客观不宜并经批准可不建，但要缴纳易地建设费，主管部门统一规划修建。 -/
inductive CivilDefenseConstructionDuty where
  | build | payRelocationAndAuthorityPlansPublicWorks | outsideScope
  deriving DecidableEq
def civilDefenseConstructionDuty (newUrbanCivilBuilding objectivelyUnsuitable approved : Bool) :
    CivilDefenseConstructionDuty :=
  if newUrbanCivilBuilding then
    if objectivelyUnsuitable && approved then .payRelocationAndAuthorityPlansPublicWorks else .build
  else .outsideScope
theorem approvedAlternativeConstructionDuty (objectivelyUnsuitable approved : Bool) :
    civilDefenseConstructionDuty true objectivelyUnsuitable approved = .payRelocationAndAuthorityPlansPublicWorks ↔
    objectivelyUnsuitable = true ∧ approved = true := by
  cases objectivelyUnsuitable <;> cases approved <;> decide
example : civilDefenseConstructionDuty true true true = .payRelocationAndAuthorityPlansPublicWorks := by decide
example : civilDefenseConstructionDuty true true false = .build := by decide

/- 原文
第四条　县级以上人民政府人民防空主管部门负责监督检查、指导本行政区域内的人民防空工程维护管理工作。
县级以上人民政府发展和改革、工业和信息化、公安、财政、自然资源、住房和城乡建设、卫生健康、应急管理、国有资产监督管理、消防救援等部门，应当在各自的职责范围内依法开展人民防空工程维护管理监督检查工作。
乡镇人民政府、街道办事处应当协助有关部门开展人民防空工程维护管理监督检查工作。
-/

/- 监督管理行政分工。县级以上主管部门监督检查并指导，同级相关部门依法依职监督，乡镇和街道协助。 -/
def civilDefenseAuthorityAllocation (countyOrHigherCivilDefenseInspectsAndGuides relatedDepartmentsActWithinRemits townshipAndSubdistrictAssist : Bool) : Bool :=
  countyOrHigherCivilDefenseInspectsAndGuides && relatedDepartmentsActWithinRemits && townshipAndSubdistrictAssist

theorem civilDefenseAuthorityAllocationIff (countyOrHigherCivilDefenseInspectsAndGuides relatedDepartmentsActWithinRemits townshipAndSubdistrictAssist : Bool) :
    civilDefenseAuthorityAllocation countyOrHigherCivilDefenseInspectsAndGuides relatedDepartmentsActWithinRemits townshipAndSubdistrictAssist = true ↔ countyOrHigherCivilDefenseInspectsAndGuides = true ∧ relatedDepartmentsActWithinRemits = true ∧ townshipAndSubdistrictAssist = true := by
  simp [civilDefenseAuthorityAllocation, Bool.and_eq_true, and_assoc]

example : civilDefenseAuthorityAllocation true true true = true := by decide
example : civilDefenseAuthorityAllocation false true true = false := by decide
example : civilDefenseAuthorityAllocation true false true = false := by decide
example : civilDefenseAuthorityAllocation true true false = false := by decide

/- 原文
第五条　县级以上人民政府应当按照长期准备、重点建设、平战结合要求，组织修建能够适应战时使用需要的人民防空指挥工程、公用的人员掩蔽工程和疏散干道工程及附属设施。
支持鼓励企业事业组织、社会团体和个人投资修建人民防空工程，并按照规定享受优惠政策。
-/

/- 建设组织和优惠政策。县级以上政府组织建设适用工程，支持企业事业组织、社会团体和个人投资并按规定给予优惠。 -/
def civilDefenseConstructionGovernance (countyOrHigherGovernmentOrganizes longTermPreparation focusedConstruction integratedPeaceAndWartimeUse supportsEligiblePrivateAndCivicInvestment appliesPreferentialPoliciesUnderRules : Bool) : Bool :=
  countyOrHigherGovernmentOrganizes && longTermPreparation && focusedConstruction && integratedPeaceAndWartimeUse && supportsEligiblePrivateAndCivicInvestment && appliesPreferentialPoliciesUnderRules

theorem civilDefenseConstructionGovernanceIff (countyOrHigherGovernmentOrganizes longTermPreparation focusedConstruction integratedPeaceAndWartimeUse supportsEligiblePrivateAndCivicInvestment appliesPreferentialPoliciesUnderRules : Bool) :
    civilDefenseConstructionGovernance countyOrHigherGovernmentOrganizes longTermPreparation focusedConstruction integratedPeaceAndWartimeUse supportsEligiblePrivateAndCivicInvestment appliesPreferentialPoliciesUnderRules = true ↔ countyOrHigherGovernmentOrganizes = true ∧ longTermPreparation = true ∧ focusedConstruction = true ∧ integratedPeaceAndWartimeUse = true ∧ supportsEligiblePrivateAndCivicInvestment = true ∧ appliesPreferentialPoliciesUnderRules = true := by
  simp [civilDefenseConstructionGovernance, Bool.and_eq_true, and_assoc]

example : civilDefenseConstructionGovernance true true true true true true = true := by decide
example : civilDefenseConstructionGovernance false true true true true true = false := by decide
example : civilDefenseConstructionGovernance true false true true true true = false := by decide
example : civilDefenseConstructionGovernance true true false true true true = false := by decide
example : civilDefenseConstructionGovernance true true true false true true = false := by decide
example : civilDefenseConstructionGovernance true true true true false true = false := by decide
example : civilDefenseConstructionGovernance true true true true true false = false := by decide

/- 原文
第六条　除国防战备需要外，具有下列情形之一的，可以不修建防空地下室、不缴纳易地建设费：
（一）工业厂房及附属配套设施等工业生产性建筑；
（二）总建筑面积2000平方米以下的非居民住宅；
（三）军队、武警部队营房设施；
（四）法律、法规以及国家和省规定的其他情形。
-/

/- 免建免缴情形。无国防战备需要时，具备工业生产建筑、总建面二千平方米以下的非居民住宅、部队营房或另有规定任一情形可免建免缴。 -/
def civilDefenseWaiver (readinessRequires industrial nonresidential barracks otherExemption : Bool)
    (totalArea : Nat) : Bool :=
  !readinessRequires && (industrial || (nonresidential && decide (totalArea ≤ 2000)) || barracks || otherExemption)
theorem readinessPrecludesWaiver (industrial nonresidential barracks otherExemption : Bool) (totalArea : Nat) :
    civilDefenseWaiver true industrial nonresidential barracks otherExemption totalArea = false := by
  simp [civilDefenseWaiver]
example : civilDefenseWaiver false false true false false 2000 = true := by decide
example : civilDefenseWaiver false false true false false 2001 = false := by decide
example : civilDefenseWaiver true true false false false 100 = false := by decide

/- 原文
第八条　人民防空工程的投资人是人民防空工程维护管理责任人，投资人与其他管理人、使用人另有约定的除外。
人民防空工程的维护管理经费由人民防空工程维护管理责任人承担。
-/

/- 维护管理责任与费用。默认投资人承担责任，另有约定时从其约定；维护管理费用由所确定责任人承担。 -/
def responsibleForMaintenanceAndCost {Person : Type} (investor : Person) (agreement : Option Person) :
    Person × Person :=
  let responsible := agreement.getD investor
  (responsible, responsible)
theorem civilDefenseInvestorDefault {Person : Type} (investor : Person) :
    responsibleForMaintenanceAndCost investor none = (investor, investor) := by rfl
example : responsibleForMaintenanceAndCost 1 (some 2) = (2, 2) := by decide
example : responsibleForMaintenanceAndCost 1 (some 2) ≠ (1, 1) := by decide

/- 原文
第九条　人民防空工程维护管理责任人应当按照国家和省有关标准和规范，保持人民防空工程及其附属设施完好，确保人民防空工程处于良好使用状态，并符合下列要求：
（一）工程结构及构件完好，工程无渗漏，构配件无破损、严重锈蚀等现象；
（二）通风与空调、给排水、电气、通信、消防等系统运行正常；
（三）防护、消防、防水、防汛等设施设备性能良好；
（四）室内空气质量等符合国家和地方相关标准；
（五）进出道路通畅，孔口伪装和地面附属设施完好；
（六）工程平战转换所需的材料及预制构件，有专门地点存放并保持状态良好；
（七）与备案的竣工验收文件一致，无擅自开洞、分隔内部空间和改变设计功能；
（八）国家和省规定的其他要求。
-/

/- 维护责任的行政合规节选。责任人依国家省级标准检查设施、使用状态和档案一致性，遵守不得擅自变更及其他法定要求。 -/
def civilDefenseMaintenanceGovernance (followsNationalAndProvincialStandards maintainsServiceableFacilities matchesFiledCompletionAcceptanceRecords noUnauthorizedAlteration meetsOtherApplicableRequirements : Bool) : Bool :=
  followsNationalAndProvincialStandards && maintainsServiceableFacilities && matchesFiledCompletionAcceptanceRecords && noUnauthorizedAlteration && meetsOtherApplicableRequirements

theorem civilDefenseMaintenanceGovernanceIff (followsNationalAndProvincialStandards maintainsServiceableFacilities matchesFiledCompletionAcceptanceRecords noUnauthorizedAlteration meetsOtherApplicableRequirements : Bool) :
    civilDefenseMaintenanceGovernance followsNationalAndProvincialStandards maintainsServiceableFacilities matchesFiledCompletionAcceptanceRecords noUnauthorizedAlteration meetsOtherApplicableRequirements = true ↔ followsNationalAndProvincialStandards = true ∧ maintainsServiceableFacilities = true ∧ matchesFiledCompletionAcceptanceRecords = true ∧ noUnauthorizedAlteration = true ∧ meetsOtherApplicableRequirements = true := by
  simp [civilDefenseMaintenanceGovernance, Bool.and_eq_true, and_assoc]

example : civilDefenseMaintenanceGovernance true true true true true = true := by decide
example : civilDefenseMaintenanceGovernance false true true true true = false := by decide
example : civilDefenseMaintenanceGovernance true false true true true = false := by decide
example : civilDefenseMaintenanceGovernance true true false true true = false := by decide
example : civilDefenseMaintenanceGovernance true true true false true = false := by decide
example : civilDefenseMaintenanceGovernance true true true true false = false := by decide

/- 原文
第十条　人民防空工程维护管理责任人是单位的，应当指定专人负责维护管理工作，建立健全岗位责任、定期检查维修保养、安全管理、消防管理、技能培训、档案管理等制度，按照人民防空工程维护管理技术规范执行维护保养措施。
维护管理责任单位变更的，原责任单位应当向新责任单位衔接落实维护管理工作，移交管理档案等资料，并报人民防空主管部门备案。
-/

/- 单位维护制度及移交。责任人系单位时须设专人和管理制度、依规范维保；变更时原单位须衔接、移交资料并备案。 -/
def organizationMaintenanceCompliance (isOrganization designatedPerson systemsAndStandards : Bool) : Bool :=
  !isOrganization || (designatedPerson && systemsAndStandards)
def maintenanceHandoffCompliance (responsibleUnitChanges transitionComplete recordsTransferred filed : Bool) : Bool :=
  !responsibleUnitChanges || (transitionComplete && recordsTransferred && filed)
theorem maintenanceResponsibilityHandoffIff (transitionComplete recordsTransferred filed : Bool) :
    maintenanceHandoffCompliance true transitionComplete recordsTransferred filed = true ↔
    transitionComplete = true ∧ recordsTransferred = true ∧ filed = true := by
  simp [maintenanceHandoffCompliance, Bool.and_eq_true, and_assoc]
example : maintenanceHandoffCompliance true true true true = true := by decide
example : maintenanceHandoffCompliance true true true false = false := by decide
example : organizationMaintenanceCompliance true false true = false := by decide

/- 原文
第十一条　任何单位和个人不得有下列行为：
（一）侵占、毁坏或者擅自改造、拆除人民防空工程及其附属设施；
（二）向人民防空工程内排放污水、废气，倾倒垃圾或者其他废弃物；
（三）在人民防空工程进出道路、孔口、出入口、口部专用通道设置障碍；
（四）在危及人民防空工程及设施设备安全使用的范围内采石、挖砂、爆破、打桩、取土、伐木、破坏植被、修建地面或者地下建筑；
（五）在人民防空工程内生产、经营或者储存易燃、易爆、剧毒、放射性和腐蚀性物品；
（六）其他危害人民防空工程安全和防护功能的行为。
-/

/- 维护安全禁止范围。按条文归类设施侵害、排放倾倒、设障、危及工程安全、违规危险品活动及其他危害行为。 -/
inductive CivilDefenseProhibitedConduct where
  | interferenceWithFacilities | dischargeOrDumping | obstruction | dangerousWork
  | dangerousMaterialsActivity | otherHarmfulConduct | unrelated
  deriving DecidableEq
def civilDefenseConductBanned (conduct : CivilDefenseProhibitedConduct) : Bool :=
  conduct != .unrelated
theorem civilDefenseDischargeProhibited : civilDefenseConductBanned .dischargeOrDumping = true := by decide
example : civilDefenseConductBanned .obstruction = true := by decide
example : civilDefenseConductBanned .unrelated = false := by decide

/- 原文
第十二条　除涉密的专项人民防空工程外，鼓励支持单位或者个人在不影响防护功能的前提下，按照有关规定开发利用人民防空工程，实行平战结合。
人民防空工程平时由投资人、管理人或者使用人使用管理，收益归其所有。平时利用人民防空工程，不得损坏人民防空工程及其附属设施，不得妨碍平战转换。
-/

/- 平时利用、收益及约束。非涉密专项工程依法使用且不影响防护功能时受鼓励；投资管理使用主体平时使用管理并取得收益，不得损坏设施或妨碍转换。 -/
def encouragesPeacetimeUse (secretSpecialProject compliesWithRules preservesProtectiveFunction : Bool) : Bool :=
  !secretSpecialProject && compliesWithRules && preservesProtectiveFunction
def peacetimeManagementAndRevenue (investor manager user : Bool) : Bool := investor || manager || user
def peacetimeUseComplies (damagesFacility hindersConversion : Bool) : Bool := !damagesFacility && !hindersConversion
theorem peacetimeUseConditions (secretSpecialProject compliesWithRules preservesProtectiveFunction : Bool) :
    encouragesPeacetimeUse secretSpecialProject compliesWithRules preservesProtectiveFunction = true ↔
    secretSpecialProject = false ∧ compliesWithRules = true ∧ preservesProtectiveFunction = true := by
  cases secretSpecialProject <;> cases compliesWithRules <;> cases preservesProtectiveFunction <;> decide
example : encouragesPeacetimeUse false true true = true := by decide
example : encouragesPeacetimeUse true true true = false := by decide
example : peacetimeUseComplies false true = false := by decide

/- 原文
第十三条　人民防空工程在战时或者抢险、救灾等紧急状态下，由政府统一调配使用，任何单位和个人应当服从，不得阻挠和干涉。
-/

/- 应急统一调配。战时、抢险救灾等紧急状态由政府统一调配，单位个人应服从、不得妨碍干涉。 -/
def emergencyAllocationCompliance (wartime emergency governmentAllocates obeys noObstructionOrInterference : Bool) : Bool :=
  !(wartime || emergency) || (governmentAllocates && obeys && noObstructionOrInterference)
theorem emergencyCivilDefenseAllocationIff (governmentAllocates obeys noObstructionOrInterference : Bool) :
    emergencyAllocationCompliance false true governmentAllocates obeys noObstructionOrInterference = true ↔
    governmentAllocates = true ∧ obeys = true ∧ noObstructionOrInterference = true := by
  simp [emergencyAllocationCompliance, Bool.and_eq_true, and_assoc]
example : emergencyAllocationCompliance false true true true true = true := by decide
example : emergencyAllocationCompliance true false true true false = false := by decide

/- 原文
第十四条　人民防空主管部门以及相关部门履行监督检查职责时，有权采取下列措施，人民防空工程维护管理责任人应当予以配合：
（一）进入人民防空工程实地检查指导，查看工程维护管理情况、维修保养记录以及相关档案资料；
（二）要求维护管理责任人就维护管理、安全使用等有关问题作出解释或者说明；
（三）对检查中发现的事故隐患，责令限期整改排除；
（四）制止危害或者影响人民防空工程安全和防护功能行为。
监督检查中发现的重大事故隐患，在排除过程中无法保证安全的，维护管理责任人应当划定危险警示区域，并确保其他部分安全使用。
-/

/- 监督检查程序及重大隐患责任。检查部门依法进行现场检查、查档、要求说明、责令整改和制止；责任人配合，符合重大隐患且排除中无法保证安全时须划定警示区并保证其他区域安全。 -/
def majorHazardCompliance (majorHazard safetyCannotBeEnsured warningArea otherAreasSafe : Bool) : Bool :=
  !(majorHazard && safetyCannotBeEnsured) || (warningArea && otherAreasSafe)
def inspectionProceduralCompliance (authorityActsWithinRemit responsiblePersonCooperates : Bool) : Bool :=
  authorityActsWithinRemit && responsiblePersonCooperates
theorem majorHazardWarningAreaIff (warningArea otherAreasSafe : Bool) :
    majorHazardCompliance true true warningArea otherAreasSafe = true ↔
    warningArea = true ∧ otherAreasSafe = true := by
  simp [majorHazardCompliance, Bool.and_eq_true]
example : majorHazardCompliance true true true true = true := by decide
example : majorHazardCompliance true true true false = false := by decide

end LocalLaw.«贵州省».«黔西南布依族苗族自治州».«黔西南布依族苗族自治州人民防空工程维护管理条例».Extra1

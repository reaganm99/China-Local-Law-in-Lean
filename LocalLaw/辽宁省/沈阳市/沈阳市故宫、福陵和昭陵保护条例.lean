import Std

/- 《沈阳市故宫、福陵和昭陵保护条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128022a9f43bd
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市故宫、福陵和昭陵保护条例»

/- 原文
第十一条　福陵的重点保护区：红墙以内。福陵的一般保护区：红墙外，东、西、北各120米以内，南138米以内。福陵的建设控制地带：保护范围外北至公园围墙，东至公园围墙及该围墙至浑河北岸边线的延长线，西至三环高速公路，南至浑河北岸边线。在建设控制地带内，公园围墙内建设控制高度为6米以下；公园围墙外建筑物、构筑物的高度和建筑风格应与福陵风貌相协调。
-/

/- 限福陵一般保护区的红墙外方向距离门槛。东、西、北各至120米，南至138米，含边界。外部测绘输入先确定方向及红墙外位置，距离在模型中以整数厘米输入 -/
inductive FulingDirection
  | east | west | north | south

def Article11 (outsideRedWall : Bool) (direction : FulingDirection) (distanceCm : Nat) : Bool :=
  outsideRedWall && (match direction with
    | .east | .west | .north => decide (distanceCm ≤ 12000)
    | .south => decide (distanceCm ≤ 13800))

theorem article11_south_and_north_121m_differ :
    Article11 true .south 12100 = true ∧ Article11 true .north 12100 = false := by
  decide

example : Article11 true .south 13800 = true := by unfold Article11; decide
example : Article11 true .south 13801 = false := by unfold Article11; decide

/- 原文
第十四条　"一宫两陵"的文物维修工程必须依法上报批准，并由取得文物保护工程资质证书的单位承担。未经批准，任何单位和个人不得对"一宫两陵"进行修缮、复原等文物维修。对"一宫两陵"进行修缮、保养等文物维修必须遵守不改变文物原状的原则。
-/

/- 限一宫两陵文物维修工程的批准、资质和维修原则。将依法上报批准、承接单位取得文物保护工程资质证书及保持文物原状分别作为外部事实 -/
def Article14Repair (approved qualified retainsOriginalState : Prop) : Prop :=
  approved ∧ qualified ∧ retainsOriginalState

theorem article14_repair_requires_qualified_contractor
    {approved qualified retainsOriginalState : Prop}
    (complies : Article14Repair approved qualified retainsOriginalState) : qualified :=
  complies.2.1

example : Article14Repair True True True := by unfold Article14Repair; decide
example : ¬ Article14Repair True False True := by unfold Article14Repair; decide

/- 原文
第十六条　在"一宫两陵"建设控制地带内进行建设工程，不得破坏"一宫两陵"的历史风貌；工程设计方案须经国务院文物行政部门同意后，依法报有关部门批准。
-/

/- 限一宫两陵建设控制地带内工程对历史风貌的影响和方案审批。要求不破坏历史风貌，并由国务院文物行政部门先同意设计方案、其后依法报有关部门批准。区域、主体及依法报批事实由外部认定，时间用同一时间轴序号表示 -/
def Article16Construction (preservesHistoricalCharacter nationalConsent lawfulApproval : Prop)
    (consentTime approvalTime : Nat) : Prop :=
  preservesHistoricalCharacter ∧ nationalConsent ∧ lawfulApproval ∧ consentTime < approvalTime

theorem article16_requires_prior_design_consent
    {preservesHistoricalCharacter nationalConsent lawfulApproval : Prop}
    {consentTime approvalTime : Nat}
    (complies : Article16Construction preservesHistoricalCharacter nationalConsent lawfulApproval
      consentTime approvalTime) : consentTime < approvalTime :=
  complies.2.2.2

example : Article16Construction True True True 3 4 := by unfold Article16Construction; decide
example : ¬ Article16Construction True True True 3 3 := by unfold Article16Construction; decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市故宫、福陵和昭陵保护条例»


/- 《沈阳市故宫、福陵和昭陵保护条例》
沈阳市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128022a9f43bd
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
-/

namespace LocalLaw.«辽宁省».«沈阳市».«沈阳市故宫、福陵和昭陵保护条例».Extra1

/- 原文
第一条　为加强对故宫、福陵和昭陵（以下简称"一宫两陵"）的保护，继承中华民族优秀历史文化遗产，根据《中华人民共和国文物保护法》和有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 保护对象和制定依据。加强故宫福陵昭陵保护并传承优秀历史文化，结合本市实际依据文物保护法等制定 -/
def palaceTombsLegislativePurpose (protectsPalaceAndBothTombs preservesCulturalHeritage underHeritageLaw reflectsLocalConditions : Bool) : Bool :=
  protectsPalaceAndBothTombs && preservesCulturalHeritage && underHeritageLaw && reflectsLocalConditions

theorem palaceTombsLegislativePurposeBoundary :
    palaceTombsLegislativePurpose true true true true = true ∧ palaceTombsLegislativePurpose true true true false = false := by decide

example : palaceTombsLegislativePurpose true true true true = true := by decide
example : palaceTombsLegislativePurpose true true true false = false := by decide

/- 原文
第二条　本条例适用于"一宫两陵"保护范围和建设控制地带内的文物保护工作。凡在"一宫两陵"保护范围和建设控制地带内，从事规划、建设以及进入"一宫两陵"参观、游览、考察或进行其他活动的单位和个人，均应遵守本条例。
-/

/- 适用地域及活动主体。保护范围及建设控制地带的文物保护和列明活动适用条例 -/
def palaceTombsScope (withinProtectedArea withinConstructionControlArea heritageProtection planningConstructionOrVisit : Bool) : Bool :=
  (withinProtectedArea || withinConstructionControlArea) && (heritageProtection || planningConstructionOrVisit)

theorem palaceTombsScopeBoundary :
    palaceTombsScope true true true true = true ∧ palaceTombsScope true true false false = false := by decide

example : palaceTombsScope true true true true = true := by decide
example : palaceTombsScope true true false false = false := by decide

/- 原文
第四条　"一宫两陵"保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针。
-/

/- 保护工作方针。保护为主、抢救第一、合理利用和加强管理 -/
def heritageProtectionPrinciples (prioritizeProtection prioritizeRescue reasonableUse strengthenedManagement : Bool) : Bool :=
  prioritizeProtection && prioritizeRescue && reasonableUse && strengthenedManagement

theorem heritageProtectionPrinciplesBoundary :
    heritageProtectionPrinciples true true true true = true ∧ heritageProtectionPrinciples true true true false = false := by decide

example : heritageProtectionPrinciples true true true true = true := by decide
example : heritageProtectionPrinciples true true true false = false := by decide

/- 原文
第七条　"一宫两陵"保护管理机构及其工作人员应当严格执法，文明服务，提高保护管理的水平。
-/

/- 管理机构和人员的执法服务义务。保护管理机构及其工作人员应严格执法并文明服务 -/
def heritageAuthorityConduct (heritageAdministrationOrOfficer strictEnforcement courteousService : Bool) : Bool :=
  heritageAdministrationOrOfficer && strictEnforcement && courteousService

theorem heritageAuthorityConductBoundary :
    heritageAuthorityConduct true true true = true ∧ heritageAuthorityConduct true true false = false := by decide

example : heritageAuthorityConduct true true true = true := by decide
example : heritageAuthorityConduct true true false = false := by decide

/- 原文
第八条　一切机关、组织和个人都有依法保护"一宫两陵"的义务。
-/

/- 保护义务的普遍主体范围。机关、组织和个人对一宫两陵负有依法保护义务 -/
def heritageProtectionDuty (agency organization individual protectsPalaceOrTombs : Bool) : Bool :=
  (agency || organization || individual) && protectsPalaceOrTombs

theorem heritageProtectionDutyBoundary :
    heritageProtectionDuty true true true true = true ∧ heritageProtectionDuty true true true false = false := by decide

example : heritageProtectionDuty true true true true = true := by decide
example : heritageProtectionDuty true true true false = false := by decide

/- 原文
第九条　"一宫两陵"的保护范围划分为重点保护区和一般保护区。在"一宫两陵"的保护范围以外，划定建设控制地带。
-/

/- 保护区域和建设控制地带。保护范围分重点和一般区，保护范围以外划定建设控制地带 -/
def heritageZoneLayout (keyProtectionArea generalProtectionArea constructionControlOutsideProtectionArea : Bool) : Bool :=
  keyProtectionArea && generalProtectionArea && constructionControlOutsideProtectionArea

theorem heritageZoneLayoutBoundary :
    heritageZoneLayout true true true = true ∧ heritageZoneLayout true true false = false := by decide

example : heritageZoneLayout true true true = true := by decide
example : heritageZoneLayout true true false = false := by decide

/- 原文
第十七条　在"一宫两陵"建设控制地带内，不得建设危及"一宫两陵"安全的设施，不得修建其风格、高度、体量、色调等与"一宫两陵"环境风貌不相协调的建筑物或构筑物。
-/

/- 建设控制地带禁建条件。禁止危及一宫两陵安全的设施和与环境风貌不协调的建筑构筑物 -/
def heritageIncompatibleConstruction (withinConstructionControlArea unsafeFacility incompatibleStructure : Bool) : Bool :=
  withinConstructionControlArea && (unsafeFacility || incompatibleStructure)

theorem heritageIncompatibleConstructionBoundary :
    heritageIncompatibleConstruction true true true = true ∧ heritageIncompatibleConstruction false true true = false := by decide

example : heritageIncompatibleConstruction true true true = true := by decide
example : heritageIncompatibleConstruction false true true = false := by decide

/- 原文
第十八条　在"一宫两陵"保护范围和建设控制地带内，不得建设构成对"一宫两陵"及其环境污染的设施，不得进行可能影响"一宫两陵"安全及其污染环境的活动。
-/

/- 禁止污染设施与危害活动。保护范围和建设控制地带不得建设污染设施或者进行可能影响安全及污染环境的活动 -/
def heritagePollutionProhibition (withinProtectedArea withinConstructionControlArea pollutingFacility environmentallyHarmfulOrUnsafeActivity : Bool) : Bool :=
  (withinProtectedArea || withinConstructionControlArea) && (pollutingFacility || environmentallyHarmfulOrUnsafeActivity)

theorem heritagePollutionProhibitionBoundary :
    heritagePollutionProhibition true true true true = true ∧ heritagePollutionProhibition true true false false = false := by decide

example : heritagePollutionProhibition true true true true = true := by decide
example : heritagePollutionProhibition true true false false = false := by decide

/- 原文
第二十条　因制作出版物、音像制品及经营需要而拍摄"一宫两陵"内景和外景活动的，必须依法履行报批手续。
-/

/- 列明拍摄事项的报批。因制作出版物音像制品或经营需要拍摄一宫两陵内外景依法报批 -/
def commercialFilmApprovalRequired (shootsPalaceOrTombs publication audiovisualProduction businessPurpose : Bool) : Bool :=
  shootsPalaceOrTombs && (publication || audiovisualProduction || businessPurpose)

theorem commercialFilmApprovalRequiredBoundary :
    commercialFilmApprovalRequired true true true true = true ∧ commercialFilmApprovalRequired false true true true = false := by decide

example : commercialFilmApprovalRequired true true true true = true := by decide
example : commercialFilmApprovalRequired false true true true = false := by decide

/- 原文
第二十四条　未经允许，机动车辆不得在"一宫两陵"重点保护区内行驶。
-/

/- 机动车在重点保护区内行驶权限。未经允许机动车辆不得在一宫两陵重点保护区内行驶 -/
def vehicleEntryProhibited (motorVehicle drivesInKeyZone authorized : Bool) : Bool :=
  motorVehicle && drivesInKeyZone && !authorized

theorem vehicleEntryProhibitedBoundary :
    vehicleEntryProhibited true true false = true ∧ vehicleEntryProhibited true true true = false := by decide

example : vehicleEntryProhibited true true false = true := by decide
example : vehicleEntryProhibited true true true = false := by decide

/- 原文
第二十五条　凡申请在"一宫两陵"重点保护区内经营的单位和个人，应在征得"一宫两陵"行政主管部门同意后，依法办理相关手续。
-/

/- 重点保护区经营手续的前置同意。单位或个人申请在重点保护区经营，须在行政主管部门同意后依法办理 -/
def protectedZoneBusinessProcedure (appliesToOperate keyProtectionZone priorApprovalByHeritageAuthority proceduresCompleted : Bool) : Bool :=
  appliesToOperate && keyProtectionZone && priorApprovalByHeritageAuthority && proceduresCompleted

theorem protectedZoneBusinessProcedureBoundary :
    protectedZoneBusinessProcedure true true true true = true ∧ protectedZoneBusinessProcedure true true true false = false := by decide

example : protectedZoneBusinessProcedure true true true true = true := by decide
example : protectedZoneBusinessProcedure true true true false = false := by decide

end LocalLaw.«辽宁省».«沈阳市».«沈阳市故宫、福陵和昭陵保护条例».Extra1

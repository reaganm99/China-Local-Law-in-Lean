import Std

/- 《济宁市消防条例》
济宁市人民代表大会常务委员会 · 索引公布日 2024-11-20，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f795ed435dd4
-/

namespace LocalLaw.«山东省».«济宁市».«济宁市消防条例»

/- 原文
第三条　各级人民政府主要负责人是本行政区域消防安全第一责任人，对消防安全工作负领导责任；分管负责人对消防安全工作负直接领导责任。
-/

/- 消防工作领导责任主体。人民政府主要负责人为第一责任人，分管负责人负直接领导责任。 -/
inductive GovernmentRole where
  | principal
  | responsibleDeputy

def firstResponsibleOfficer : GovernmentRole → Bool
  | .principal => true
  | .responsibleDeputy => false

theorem firstResponsibleOfficerIncludes : firstResponsibleOfficer .principal = true := by decide

example : firstResponsibleOfficer .principal = true := by decide
example : firstResponsibleOfficer .responsibleDeputy = false := by decide

/- 原文
第六条　开发区、工业园区等各类园区的管理机构依照本级人民政府赋予的职责，做好管理区域内的消防工作，协助人民政府有关部门或者按照授权依法履行消防监督管理职责。
-/

/- 园区管理机构直接履行监管职责。对于直接履行消防监督管理职责的路径，须有授权并依法履行。 -/
def parkDirectSupervision (authorized lawfulExercise : Bool) : Bool :=
  authorized && lawfulExercise

theorem ParkDirectSupervisionApplies : parkDirectSupervision true true = true := by decide

example : parkDirectSupervision true true = true := by decide
example : parkDirectSupervision false true = false := by decide

/- 原文
第九条　消防救援机构、其他负有消防安全监督管理职责的部门，在工作中发现火灾隐患、消防违法行为等线索，没有法定处罚权的，应当依法移交有处罚权的监督管理部门。
-/

/- 线索移交。有关监管部门发现线索而无法定处罚权的，依法向有处罚权的部门移交。 -/
def leadReferral (supervisoryAgency foundLead hasPenaltyAuthority : Bool) : Bool :=
  supervisoryAgency && foundLead && !hasPenaltyAuthority

theorem LeadReferralApplies : leadReferral true true false = true := by decide

example : leadReferral true true false = true := by decide
example : leadReferral true true true = false := by decide

/- 原文
第十四条　市、县（市、区）人民政府消防救援机构应当将发生火灾可能性较大以及发生火灾可能造成重大人员伤亡或者财产损失的单位确定为本行政区域内的消防安全重点单位，并由应急管理部门报本级人民政府备案。
-/

/- 重点单位认定后的备案。对认定的消防安全重点单位，由应急管理部门报本级人民政府备案。 -/
def keyUnitFiling (emergencyManagementDepartment sameLevelGovernment : Bool) : Bool :=
  emergencyManagementDepartment && sameLevelGovernment

theorem KeyUnitFilingApplies : keyUnitFiling true true = true := by decide

example : keyUnitFiling true true = true := by decide
example : keyUnitFiling true false = false := by decide

/- 原文
第十六条　生产、经营、储存易燃易爆危险品的消防安全重点单位，应当指定掌握工艺流程、具备应急处置能力的专业人员承担处置工作，专项保存应急救援相关资料，配备专用灭火器材、储备专用灭火药剂并保持完好有效。
发生火灾事故时，生产、经营、储存易燃易爆危险品的消防安全重点单位应当立即启动应急救援预案，调派专业人员处置。
-/

/- 应急救援相关资料专项保存。生产、经营或储存条文所指危险品的重点单位，应专项保存应急救援相关资料。 -/
def specialRecordRetention (keyUnit withinArticleBusinessScope : Bool) : Bool :=
  keyUnit && withinArticleBusinessScope

theorem SpecialRecordRetentionApplies : specialRecordRetention true true = true := by decide

example : specialRecordRetention true true = true := by decide
example : specialRecordRetention false true = false := by decide

/- 原文
第十七条　不可移动文物、历史建筑的管理使用人应当建立健全火源、电源和易燃易爆危险品管理制度，并遵守下列消防安全要求：
（一）按照消防安全规定设置禁止烟火的标志；
（二）在宗教场所确需进行点灯、烧纸、焚香等宗教活动的，应当采取有效防火措施；
（三）按照电气安全技术规程安装、使用电器设备，保证用电安全；
（四）在保护范围内禁止存放易燃可燃物品；
（五）按照消防安全规定安装避雷设施、设置消防车通道和消防供水设施，在收藏、陈列珍贵文物的重点要害部位安装自动报警与灭火设施；
（六）保持保护范围内通道、出入口畅通，不得堵塞和占用；
（七）法律、法规规定的其他职责。
-/

/- 消防安全管理制度。不可移动文物或历史建筑的管理使用人应建立健全条文规定的管理制度。 -/
def heritageManagementDuty (managesOrUses immovableRelic historicBuilding : Bool) : Bool :=
  managesOrUses && (immovableRelic || historicBuilding)

theorem HeritageManagementDutyApplies : heritageManagementDuty true false true = true := by decide

example : heritageManagementDuty true false true = true := by decide
example : heritageManagementDuty false true true = false := by decide

/- 原文
第十八条　化工园区应当加强易制爆、剧毒危险化学品储存场所的安全防范，依据相关标准建设消防站，配备危险化学品专业应急救援队伍和应急救援物资。
-/

/- 专业应急救援队伍的配备责任。化工园区应配备危险化学品专业应急救援队伍。 -/
def professionalTeamDuty (chemicalIndustrialPark professionalTeamProvided : Bool) : Bool :=
  !chemicalIndustrialPark || professionalTeamProvided

theorem ProfessionalTeamDutyApplies : professionalTeamDuty true true = true := by decide

example : professionalTeamDuty true true = true := by decide
example : professionalTeamDuty true false = false := by decide

/- 原文
第十九条　营运船舶应当配置、保养、更新消防器材、设备。
储存、装卸易燃易爆危险品的码头、仓库，应当按照消防规范设在相对独立的安全地带。对不符合消防规范的码头、仓库，应当进行改造或者关闭。
不得擅自在水上设置固定的储油、供油设施。
-/

/- 不符合规范的码头仓库的处理。条文所指码头、仓库不符合消防规范的，应改造或者关闭。 -/
def noncompliantFacilityResponse (scopeFacility noncompliant renovated closed : Bool) : Bool :=
  !(scopeFacility && noncompliant) || renovated || closed

theorem NoncompliantFacilityResponseApplies : noncompliantFacilityResponse true true false true = true := by decide

example : noncompliantFacilityResponse true true false true = true := by decide
example : noncompliantFacilityResponse true true false false = false := by decide

/- 原文
第二十二条　个人应当履行下列消防安全义务：
（一）遵守消防法律、法规、消防安全规定和所在单位制定的消防安全责任制度、操作规程；
（二）不得埋压、圈占、损毁、挪用消防设施和器材，不得占用疏散通道和安全出口，不得在消防车通道停放车辆或者设置其他妨碍消防车通行的障碍物；
（三）购买、使用合格的电动车辆及其蓄电池，不得加装、改装或者更换不符合国家标准的电动车辆蓄电池，不得违规停放电动车辆或者为其充电；
（四）配合物业服务人做好消防安全管理工作，及时改正违法违规行为；
（五）安全用火、用电、用气，购买、使用合格的电器产品和燃气用具，不得超负荷用电、安装不合规格的断路装置，不得擅自拆改燃气设施和燃气用具，严禁在设有禁火标志的场所吸烟、使用明火；
（六）不得利用居住建筑生产、经营、储存易燃易爆危险品；
（七）按规定接受消防安全教育培训，参加消防演练和消防公益宣传活动，对被监护人进行消防安全教育；
（八）发现火灾立即报告火警，成年人应当参加有组织的灭火工作；
（九）法律、法规规定的其他消防安全义务。
鼓励家庭配备家用消防安全器材，鼓励成年人参加消防志愿服务组织，开展消防志愿服务活动。
-/

/- 配合物业和改正违规的个人义务。个人需配合物业服务人做好消防安全管理工作，并及时改正已发生的违法违规行为。 -/
def individualPropertyCooperation (cooperates hasViolation promptlyCorrects : Bool) : Bool :=
  cooperates && (!hasViolation || promptlyCorrects)

theorem IndividualPropertyCooperationApplies : individualPropertyCooperation true true true = true := by decide

example : individualPropertyCooperation true true true = true := by decide
example : individualPropertyCooperation true true false = false := by decide

/- 原文
第二十三条　报刊、广播、电视、互联网等新闻媒体应当开设消防安全教育栏目，制作节目，对公众开展公益性消防安全宣传教育。
-/

/- 媒体宣传教育形式。新闻媒体应开设消防安全教育栏目并制作节目，对公众开展公益性宣传教育。 -/
def mediaEducationDelivery (dedicatedColumn producesPrograms publicInterestEducation : Bool) : Bool :=
  dedicatedColumn && producesPrograms && publicInterestEducation

theorem MediaEducationDeliveryApplies : mediaEducationDelivery true true true = true := by decide

example : mediaEducationDelivery true true true = true := by decide
example : mediaEducationDelivery true false true = false := by decide

/- 原文
第二十四条　住宅区共用消防设施保修期内的维修等费用，由建设单位承担；保修期满后的维修、更新和改造费用，纳入共用设施设备专项维修资金开支范围；没有专项维修资金或者专项维修资金不足的，消防设施维修、更新和改造费用由业主按照约定承担，没有约定或者约定不明确的，按照各自专有部分建筑面积所占比例承担。
共用消防设施存在严重故障需立即维修的，物业主管部门收到申请后，立即启动住宅专项维修资金应急使用程序。
-/

/- 应急使用专项维修资金的启动。住宅区共用消防设施故障严重且需立即维修时，物业主管部门收到申请后立即启动专项维修资金应急使用程序。 -/
def emergencyRepairProcedure (seriousFault immediateRepair applicationReceived : Bool) : Bool :=
  seriousFault && immediateRepair && applicationReceived

theorem EmergencyRepairProcedureApplies : emergencyRepairProcedure true true true = true := by decide

example : emergencyRepairProcedure true true true = true := by decide
example : emergencyRepairProcedure true true false = false := by decide

/- 原文
第二十八条　为儿童提供早教、托管、校外培训等服务的场所，应当符合儿童活动场所的消防技术标准。
养老院、福利院及前款规定的场所应当按照消防技术标准配置消防设施、器材；对不需要设置自动消防设施的，应当加强物防、技防措施，在服务对象住宿和主要活动场所设置消防应急照明，配置灭火器、应急手电筒、自救呼吸器等灭火和逃生器材，推广安装简易喷淋装置、具有联网功能的独立式感烟火灾探测报警器。
-/

/- 儿童活动场所标准适用。为儿童提供早教、托管或校外培训服务的场所应符合儿童活动场所消防技术标准。 -/
def childVenueStandard (servesChildren earlyEducation care extracurricularTraining : Bool) : Bool :=
  servesChildren && (earlyEducation || care || extracurricularTraining)

theorem ChildVenueStandardApplies : childVenueStandard true false true false = true := by decide

example : childVenueStandard true false true false = true := by decide
example : childVenueStandard false false true false = false := by decide

/- 原文
第二十九条　对城中村、老旧小区等区域进行更新改造，应当采取下列消防安全措施：
（一）开辟消防车通道并保持畅通；
（二）设置消防水源，配备轻便型消防车辆，配置消防水枪、水带和灭火器等消防设施、器材；
（三）更新、改造老旧电气线路、燃气管道，并安装相关安全保护装置；
（四）完善小区公共充电设施，推广应用充换电柜；
（五）其他改善消防安全条件的措施。
-/

/- 改造时消防通道义务。城中村、老旧小区等区域更新改造时应开辟消防车通道并保持畅通。 -/
def renewalAccessDuty (designatedRenewal fireAccessCreated fireAccessClear : Bool) : Bool :=
  !designatedRenewal || (fireAccessCreated && fireAccessClear)

theorem RenewalAccessDutyApplies : renewalAccessDuty true true true = true := by decide

example : renewalAccessDuty true true true = true := by decide
example : renewalAccessDuty true true false = false := by decide

/- 原文
第三十一条　群租房出租人应当遵守下列消防安全要求：
（一）建立健全消防安全制度，确定管理人员，落实消防安全管理责任；
（二）设置消防应急照明，安装独立式火灾报警、简易喷淋等消防设施；
（三）在醒目位置张贴消防安全提示和疏散示意图，配置灭火器、应急手电筒、自救呼吸器等灭火和逃生器材；
（四）房屋内部的分隔采用不燃材料，安装电气线路安全保护装置；
（五）窗户、阳台不得设置影响逃生和灭火救援的障碍物。
群租房出租人除遵守前款规定外，还应当遵守本条例第三十条第二款的规定。
本条例所称群租房，是指供他人集中居住，居室十间以上或者床位十张以上的出租房屋。
-/

/- 群租房定义。供他人集中居住的出租房屋有至少十间居室或者至少十张床位时属于群租房。 -/
def groupRental (rentedForCollectiveResidence : Bool) (rooms beds : Nat) : Bool :=
  rentedForCollectiveResidence && (decide (10 ≤ rooms) || decide (10 ≤ beds))

theorem groupRentalAtTenRooms : groupRental true 10 0 = true := by decide

example : groupRental true 9 10 = true := by decide
example : groupRental true 9 9 = false := by decide
example : groupRental false 10 10 = false := by decide

/- 原文
第三十三条　下列区域存在火灾隐患的，应当由应急管理部门书面报告本级人民政府；本级人民政府应当及时制定整治方案，组织或者责成有关部门、单位、个人采取措施，予以整治：
（一）存在住宿与生产、储存、经营等用途混合设置在同一连通空间，且相对集中、数量较多的区域；
（二）存在擅自改变房屋使用性质、违法搭建等情形，且相对集中、数量较多的区域；
（三）建（构）筑物密集、耐火等级低、公共消防设施不符合消防安全要求的城中村、老旧小区；
（四）其他消防安全布局不符合消防安全要求的区域。
-/

/- 火灾隐患书面报告。所列区域出现火灾隐患，由应急管理部门书面报告本级人民政府。 -/
def hazardWrittenReport (listedArea fireHazard : Bool) : Bool :=
  listedArea && fireHazard

theorem HazardWrittenReportApplies : hazardWrittenReport true true = true := by decide

example : hazardWrittenReport true true = true := by decide
example : hazardWrittenReport true false = false := by decide

/- 原文
第三十九条　违反本条例第十三条规定的，由消防救援机构责令限期改正；逾期不改正的，对其直接负责的主管人员和其他直接责任人员，由有关部门依法给予处分或者由消防救援机构处以警告。
-/

/- 逾期不改正的后续处理。违反第十三条并逾期不改正时，对直接责任人员依法适用条文所列处分或者警告。 -/
def personalConsequenceStage (articleThirteenViolation correctionDeadlineExpired corrected directlyResponsible : Bool) : Bool :=
  articleThirteenViolation && correctionDeadlineExpired && !corrected && directlyResponsible

theorem PersonalConsequenceStageApplies : personalConsequenceStage true true false true = true := by decide

example : personalConsequenceStage true true false true = true := by decide
example : personalConsequenceStage true true true true = false := by decide

/- 原文
第四十条　消防救援机构根据工作需要，可以依法委托符合法定条件的组织，对消防违法行为依法实施行政处罚。
-/

/- 行政处罚委托条件。消防救援机构根据工作需要，得依法委托符合法定条件的组织实施行政处罚。 -/
def penaltyDelegation (operationalNeed qualifiedOrganization lawfulDelegation : Bool) : Bool :=
  operationalNeed && qualifiedOrganization && lawfulDelegation

theorem PenaltyDelegationApplies : penaltyDelegation true true true = true := by decide

example : penaltyDelegation true true true = true := by decide
example : penaltyDelegation true false true = false := by decide

end LocalLaw.«山东省».«济宁市».«济宁市消防条例»

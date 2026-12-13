import Std

/- 《运城市居民住宅区消防安全管理条例》
运城市人民代表大会常务委员会 · 索引公布日 2025-06-11，施行日 2025-11-01
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f89cfc6a25d5
-/

namespace LocalLaw.«山西省».«运城市».«运城市居民住宅区消防安全管理条例»

/- 原文
第三条　居民住宅区消防安全管理工作贯彻预防为主、防消结合的方针，建立健全社会化的消防工作网络，增强居民住宅区的火灾防控能力。
-/

/- 治理方针。预防、防消结合与社会化网络建设共同纳入治理 -/
def governanceApproach (preventionFirst preventionAndResponse communityNetwork : Bool) : Bool :=
  preventionFirst && preventionAndResponse && communityNetwork

theorem governance_needs_network (preventionFirst preventionAndResponse : Bool) :
    governanceApproach preventionFirst preventionAndResponse false = false := by
  simp [governanceApproach]

example : governanceApproach true true true = true := by decide
example : governanceApproach false true true = false := by decide

/- 原文
第四条　市、县（市、区）人民政府负责本行政区域内的居民住宅区消防安全管理工作，保障工作经费，将居民住宅区消防安全管理纳入基层社会治理和网格化综合管理范围，督促本级人民政府有关部门和下级人民政府履行居民住宅区消防安全管理职责。
乡镇人民政府、街道办事处应当落实基层社会消防安全治理和消防安全网格化管理措施，指导、支持和帮助村民委员会、居民委员会开展消防安全组织建立、消防安全管理人培训、灭火应急预案制定等群众性消防工作；做好居民住宅区消防宣传、巡查、隐患排查和督促整改，协助开展火灾现场保护和火灾事故处理等工作；根据当地经济发展和消防工作的需要，建立专职消防队、志愿消防队，并为村民委员会、居民委员会建立志愿消防队或者微型消防站提供必要的经费支持。
村民委员会、居民委员会应当组织制定防火安全公约和灭火应急预案，建立消防安全组织，确定消防安全管理人，进行防火安全检查，开展消防宣传教育、消防演练、防火巡查、初起火灾扑救和救援救助等工作；督促物业服务企业履行消防安全责任；根据需要建立志愿消防队或者微型消防站，开展群众性自防自救工作；协助开展火灾扑救、火灾现场保护和火灾事故处理等工作；帮助孤寡老人、独居残疾人和瘫痪病人等行动不便人员排查并消除火灾隐患。
-/

/- 各层级普通行政职责。市县经费与督促、乡镇街道支持基层治理、村居委会督促物业分层落实 -/
def municipalGovernance (funding grassroots grid supervision : Bool) : Bool :=
  funding && grassroots && grid && supervision

def townshipSupport (grassroots grid committeeGuidance : Bool) : Bool :=
  grassroots && grid && committeeGuidance

def committeeGovernance (rules organization manager propertyOversight : Bool) : Bool :=
  rules && organization && manager && propertyOversight

theorem municipal_funding_required (grassroots grid supervision : Bool) :
    municipalGovernance false grassroots grid supervision = false := by
  simp [municipalGovernance]

example : municipalGovernance true true true true = true ∧
    townshipSupport true true true = true ∧ committeeGovernance true true true true = true := by decide
example : townshipSupport true false true = false ∧
    committeeGovernance true true true false = false := by decide

/- 原文
第十一条　任何单位和个人都有维护居民住宅区消防安全、保护消防设施、预防火灾、报告火警的义务，有权对危害消防安全的行为进行制止和举报。
-/

/- 单位和个人的权利义务。维护安全、保护设施、预防火灾和报告火警均属义务，制止和举报属于权利 -/
def generalDuties (maintains protects prevents reportsAlarm : Bool) : Bool :=
  maintains && protects && prevents && reportsAlarm

inductive ResponseRight where
  | stopHarm | reportHarm | omitAlarmReport
  deriving DecidableEq

def hasResponseRight : ResponseRight → Bool
  | .stopHarm | .reportHarm => true
  | .omitAlarmReport => false

theorem alarm_reporting_required (maintains protects prevents : Bool) :
    generalDuties maintains protects prevents false = false := by
  simp [generalDuties]

example : generalDuties true true true true = true ∧ hasResponseRight .reportHarm = true := by decide
example : hasResponseRight .omitAlarmReport = false := by decide

/- 原文
第十二条　居民住宅区的物业服务企业应当履行下列消防安全职责：
（一）落实消防安全制度，对物业服务人员进行消防安全培训；
（二）开展经常性的消防宣传教育；
（三）在物业管理区域显著位置定期公示消防安全管理相关信息，定期向业主委员会和业主通报消防安全情况、提示消防安全风险；
（四）在每栋住宅建筑的显著位置公示消防安全管理人的姓名、联系方式和责任；
（五）在高层住宅建筑每层楼梯疏散通道的显著位置张贴楼层标识；
（六）查看消防产品合格证明、产品标识和有关证书，选用符合市场准入的、合格的消防产品；
（七）对物业管理区域内的共用消防设施、器材及消防安全标志进行维护管理和更新，确保完好有效；
（八）保障疏散通道、安全出口、消防车通道畅通，消防车登高操作场地不被占用；
（九）每日至少进行一次防火巡查，每月至少进行一次防火检查，每年至少对建筑共用消防设施进行一次全面检测，及时发现和消除火灾隐患；
（十）制定灭火和应急疏散预案，每年至少组织业主、物业使用人开展一次消防演练；
（十一）发生火灾后，立即启动灭火和应急疏散预案，组织自防自救和人员疏散，实施初起火灾扑救，并保护火灾现场，协助火灾事故调查；
（十二）督促业主、物业使用人遵守消防安全管理规定，对业主、物业使用人违反消防安全管理规定的行为予以劝阻、制止；对不听劝阻、制止的，向消防救援机构或者其他负有消防安全监督管理职责的部门报告；
（十三）法律、法规规定的其他消防安全职责。
未选聘物业服务企业的居民住宅区，由业主委员会或者物业管理委员会负责消防安全管理和共用消防设施、器材的维护；未成立业主委员会或者物业管理委员会的，由村民委员会、居民委员会负责。
-/

/- 行政职责和管理主体的递补。物业企业优先，未选聘时由业主委员会或者物业管理委员会承担，委员会均未成立时由村居委会承担 -/
inductive ManagementBody where
  | propertyCompany | ownersOrPropertyCommittee | villageOrResidentsCommittee
  deriving DecidableEq

def managementBody (hasCompany hasCommittee : Bool) : ManagementBody :=
  if hasCompany then .propertyCompany
  else if hasCommittee then .ownersOrPropertyCommittee
  else .villageOrResidentsCommittee

def propertyDisclosure (prominentRegular noticesToOwners managerInfoAtEachBuilding : Bool) : Bool :=
  prominentRegular && noticesToOwners && managerInfoAtEachBuilding

theorem community_committee_fallback :
    managementBody false false = .villageOrResidentsCommittee := rfl

example : managementBody false true = .ownersOrPropertyCommittee ∧
    propertyDisclosure true true true = true := by decide
example : managementBody true true ≠ .villageOrResidentsCommittee ∧
    propertyDisclosure true true false = false := by decide

/- 原文
第十三条　居民住宅区的业主大会、业主委员会应当依法履行下列消防安全职责：
（一）制定居民住宅区消防安全管理规约；
（二）作出有关消防安全管理工作的决定；
（三）督促业主、物业使用人履行消防安全管理规定，落实管理规约和物业服务合同约定的消防安全事项；
（四）监督物业服务企业履行消防安全职责；
（五）配合消防救援机构和其他负有消防安全监督管理职责的部门、村民委员会、居民委员会履行消防安全管理职责；
（六）将业主共有部分的经营收益、申请的专项维修资金或者筹集的维修资金，用于共用消防设施、器材的维修、更新或者改造；
（七）法律、法规规定的其他消防安全职责。
-/

/- 共同治理与资金用途。业主组织的规约、决定、督促、监督与配合并行，列明的资金用于共用消防设施器材的维修更新改造 -/
inductive OwnersFundingUse where
  | sharedRepair | sharedRenewal | sharedAlteration | privateRepair
  deriving DecidableEq

def permittedOwnersFundingUse : OwnersFundingUse → Bool
  | .sharedRepair | .sharedRenewal | .sharedAlteration => true
  | .privateRepair => false

def ownersGovernance (rules decisions prompts oversight cooperation : Bool) : Bool :=
  rules && decisions && prompts && oversight && cooperation

theorem shared_funds_exclude_private_repair :
    permittedOwnersFundingUse .privateRepair = false := rfl

example : permittedOwnersFundingUse .sharedRenewal = true ∧
    ownersGovernance true true true true true = true := by decide
example : ownersGovernance true true true true false = false := by decide

/- 原文
第十六条　消防救援机构和其他负有消防安全监督管理职责的部门依法对居民住宅区进行消防监督检查，督促物业服务企业、业主、物业使用人等履行消防安全责任；对监督检查中发现的火灾隐患，应当通知有关单位或者个人立即采取措施，消除隐患。
-/

/- 监督检查后的通知。有监督职责的部门发现隐患时应通知有关单位或个人立即采取措施 -/
def correctiveNoticeRequired (authorizedDepartment discoveredInInspection : Bool) : Bool :=
  authorizedDepartment && discoveredInInspection

theorem detected_hazard_requires_notice (discovered : Bool) :
    correctiveNoticeRequired true discovered = discovered := by
  simp [correctiveNoticeRequired]

example : correctiveNoticeRequired true true = true := by decide
example : correctiveNoticeRequired true false = false ∧
    correctiveNoticeRequired false true = false := by decide

/- 原文
第十九条　城镇老旧小区改造应当按照“能改则改”的原则，将居民住宅区的共用消防设施纳入改造范围。
-/

/- 老旧小区改造范围。按能改则改将共用消防设施纳入城镇老旧小区改造范围 -/
def requiresSharedFacilitiesInScope (urbanOldNeighborhoodProject feasible : Bool) : Bool :=
  urbanOldNeighborhoodProject && feasible

theorem feasible_old_neighborhood_work_includes_shared_facilities (feasible : Bool) :
    requiresSharedFacilitiesInScope true feasible = feasible := by
  simp [requiresSharedFacilitiesInScope]

example : requiresSharedFacilitiesInScope true true = true := by decide
example : requiresSharedFacilitiesInScope false true = false := by decide

/- 原文
第二十三条　任何单位和个人不得在居民住宅区内实施下列行为：
（一）占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高操作场地，或者在消防车通道与建筑消防扑救面之间设置妨碍消防车操作的障碍物；
（二）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓或者占用防火间距，遮挡疏散指示标志、应急照明灯；
（三）在防火间距、消防车通道、疏散通道、楼道、楼梯间、前室、屋顶疏散平台等部位搭建建（构）筑物、堆放杂物等或者锁闭安全出口；
（四）妨碍防火门、防火卷帘的正常使用，或者拆除防火门、防火卷帘；
（五）擅自改变楼梯间、前室等共用区域使用性质；
（六）擅自变更建筑使用功能、防火分隔，改变防火分区、防烟分区、疏散通道等；
（七）破坏住宅建筑电缆井、管道井的防火分隔或者在电缆井、管道井内堆放杂物；
（八）违反燃气安全使用规定，擅自安装、改装、拆除燃气设备和用具；
（九）违反安全用电规定，安装、使用不合格电器产品；
（十）违反规定进行电焊、气焊、气割等明火作业；
（十一）使用泡沫夹芯板等国家明令禁止的易燃、可燃材料进行装饰、装修；
（十二）违反消防安全管理规定，对建筑物外立面进行装修、装饰，影响建筑防火、防烟性能和灭火救援；
（十三）其他影响消防安全的行为。
-/

/- 第五项共用区域用途管理。居民住宅区内单位和个人不得擅自改变共用区域使用性质 -/
def unauthorizedSharedUseChange (inResidentialArea changesSharedUse authorized : Bool) : Bool :=
  inResidentialArea && changesSharedUse && !authorized

theorem authorized_change_is_outside_item_five (inArea changesUse : Bool) :
    unauthorizedSharedUseChange inArea changesUse true = false := by
  simp [unauthorizedSharedUseChange]

example : unauthorizedSharedUseChange true true false = true := by decide
example : unauthorizedSharedUseChange true false false = false := by decide

end LocalLaw.«山西省».«运城市».«运城市居民住宅区消防安全管理条例»

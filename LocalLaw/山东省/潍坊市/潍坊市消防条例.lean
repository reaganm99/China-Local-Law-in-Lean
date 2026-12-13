import Std

/- 《潍坊市消防条例》
潍坊市人民代表大会常务委员会 · 索引公布日 2026-02-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
-/

namespace LocalLaw.«山东省».«潍坊市».«潍坊市消防条例»

/- 原文
第五条　任何单位和个人都有维护消防安全、保护消防设施、预防火灾、报告火警的义务，有举报、投诉和劝阻危害公共消防安全行为的权利。
-/

/- 单位和个人的公共消防权利义务。单位、个人均有维护消防安全、保护消防设施、预防火灾和报告火警的义务，并有举报、投诉和劝阻的权利。 -/
inductive FireSubject where
  | unit | individual | other

def commonFireDuties (subject : FireSubject) : Bool :=
  match subject with
  | .unit | .individual => true
  | .other => false

def publicSafetyRemedies (subject : FireSubject) (publicFireHazard : Bool) : Bool :=
  commonFireDuties subject && publicFireHazard

theorem individualMayComplain :
    publicSafetyRemedies .individual true = true := rfl

example : commonFireDuties .unit = true := by decide
example : publicSafetyRemedies .unit false = false := by decide

/- 原文
第十二条　开发区、工业园区、保税区、农业示范区等功能区的管理机构，按照规定职责做好管理区域内的消防工作。
-/

/- 功能区管理机构属地职责。功能区管理机构按规定职责负责管理区域内消防工作。 -/
def zoneFireWork (managementBody inManagedArea assignedDuty : Bool) : Bool :=
  managementBody && inManagedArea && assignedDuty

theorem zoneManagementDuty : zoneFireWork true true true = true := rfl

example : zoneFireWork true true true = true := by decide
example : zoneFireWork true false true = false := by decide

/- 原文
第十八条　居民住宅区的物业服务人应当对管理区域内的疏散通道、安全出口、建筑消防设施和消防车通道进行维护管理，提供消防安全防范服务；未委托物业服务人的居民住宅区，由业主委员会或者村民委员会、居民委员会负责组织业主落实消防安全责任，做好消防安全工作。
-/

/- 居民住宅区的责任主体。委托物业服务人的，由物业服务人承担疏散通道、安全出口、建筑消防设施和消防车通道的维护管理及消防防范服务职责。未委托时，由业主委员会、村民委员会或者居民委员会组织业主落实责任。 -/
inductive ResidentialFireRole where
  | propertyProvider | ownersOrVillageOrResidentsCommittee
  deriving DecidableEq

def residentialFireRole (hasEntrustedProvider : Bool) : ResidentialFireRole :=
  if hasEntrustedProvider then .propertyProvider else .ownersOrVillageOrResidentsCommittee

theorem entrustedProviderResponsible :
    residentialFireRole true = .propertyProvider := rfl

example : residentialFireRole false = .ownersOrVillageOrResidentsCommittee := by decide
example : residentialFireRole false ≠ .propertyProvider := by decide

def propertyProviderFireServices
    (routes exits buildingFacilities fireTruckAccess preventionServices : Bool) : Bool :=
  routes && exits && buildingFacilities && fireTruckAccess && preventionServices

/- 原文
第二十三条　市、县（市、区）人民政府应当将公共消防设施与其他公共基础设施统一规划、同步设计、同步建设。
公共消防设施、消防装备应当符合社会发展需要，需要配置、增建、改建或者进行技术改造的，消防救援机构应当书面报告本级人民政府批准后，由本级人民政府组织实施。
-/

/- 公共消防设施建设程序。市、县级政府应统一规划并同步设计、建设。设施或设备需要配置、增建、改建或技术改造时，消防救援机构书面报本级政府批准，由本级政府组织实施。 -/
def integratedFireInfrastructure (unifiedPlanning simultaneousDesign simultaneousBuild : Bool) : Bool :=
  unifiedPlanning && simultaneousDesign && simultaneousBuild

def governmentOrganizesFireChange
    (needed writtenReport approved : Bool) : Bool :=
  needed && writtenReport && approved

theorem approvalRequiredForImplementation (needed writtenReport : Bool) :
    governmentOrganizesFireChange needed writtenReport false = false := by
  cases needed <;> cases writtenReport <;> rfl

example : governmentOrganizesFireChange true true true = true := by decide
example : integratedFireInfrastructure true true false = false := by decide

/- 原文
第四十二条　专职消防队、微型消防站应当配备与国家综合性消防救援队互通的专用通信设备，服从调度和指挥，独立或者协同国家综合性消防救援队扑救火灾或者参加应急救援。
-/

/- 消防力量的指挥和救援职责。专职消防队和微型消防站负有通信互通、服从调度指挥和独立或协同参加灭火救援的职责。 -/
inductive FireResponseBody where
  | fullTimeTeam | microStation | other

def fireResponseDuties (body : FireResponseBody) : Bool :=
  match body with
  | .fullTimeTeam | .microStation => true
  | .other => false

theorem microStationCovered : fireResponseDuties .microStation = true := rfl

example : fireResponseDuties .fullTimeTeam = true := by decide
example : fireResponseDuties .other = false := by decide

/- 原文
第五十二条　本条例下列用语的含义：
（一）区域性火灾隐患，是指在某一区域普遍存在，并对社会发展和群众生活构成严重威胁的火灾隐患。
（二）消防物联网监测设备，是指运用物联网、大数据等技术，能够对用电安全状况、消防管网液位或压力、火灾自动报警控制柜运行状态、消防泵或风机自动状态等进行实时监测，用于消防安全远程监测、数据实时采集的设备。
（三）群租房屋，是指一个产权单元内实际居住人数十人以上或者人均租住面积十平方米以下的群租房屋。
（四）单位，是指机关、团体、企业事业单位以及其他应当纳入消防监督检查范围的个体经济组织等。
-/

/- 区域性火灾隐患、消防物联网监测设备、群租房屋和单位的定义。区域性火灾隐患要求在一定区域内普遍存在且构成严重威胁。群租房屋在同一产权单元内达到十人或人均面积至多十平方米即符合人数或面积门槛。另以主体类别和纳入监督范围识别单位。消防物联网监测设备使用物联网、大数据等技术实时监测消防相关状态，用于远程监测和实时数据采集。 -/
def regionalFireHazard (widespread seriousThreat : Bool) : Bool :=
  widespread && seriousThreat

def groupRentalThreshold (occupants : Nat) (areaPerPersonAtMostTen : Bool) : Bool :=
  decide (10 ≤ occupants) || areaPerPersonAtMostTen

def fireSupervisionUnit (listedInstitution otherOrganizationInScope : Bool) : Bool :=
  listedInstitution || otherOrganizationInScope

theorem tenOccupantsMeetThreshold (areaPerPersonAtMostTen : Bool) :
    groupRentalThreshold 10 areaPerPersonAtMostTen = true := by
  cases areaPerPersonAtMostTen <;> decide

example : groupRentalThreshold 9 true = true := by decide
example : groupRentalThreshold 9 false = false := by decide

def fireIoTMonitoringDevice
    (monitoringTechnology realTimeStatus remoteMonitoring realTimeCollection : Bool) : Bool :=
  monitoringTechnology && realTimeStatus && remoteMonitoring && realTimeCollection

end LocalLaw.«山东省».«潍坊市».«潍坊市消防条例»

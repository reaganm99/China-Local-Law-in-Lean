import Std

/- 《渭南市城镇居民二次供水条例》
渭南市人民代表大会常务委员会 · 索引公布日 2023-01-03，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018828e7fbfd15df
-/

namespace LocalLaw.«陕西省».«渭南市».«渭南市城镇居民二次供水条例»

/- 原文
第二条　本条例所称城镇居民二次供水（以下简称二次供水），是指通过二次供水设施将城镇公共供水进行存储、加压后，提供给居民家庭使用的供水方式。
本条例所称二次供水设施，是指为二次供水设置的泵房、水池（箱）、水泵、阀门、电控装置、消毒设备、压力水容器、供水管道等设施。
-/

/- 城镇居民二次供水定义。城镇公共供水经二次供水设施存储、加压后供居民家庭使用，属于二次供水。 -/
def residentialSecondarySupply (publicSupply storedThroughFacility pressurizedThroughFacility householdUse : Bool) : Bool := publicSupply && storedThroughFacility && pressurizedThroughFacility && householdUse

theorem residentialSecondarySupplyRule (householdUse : Bool) : residentialSecondarySupply true true true householdUse = householdUse := rfl

example : residentialSecondarySupply true true true true = true := rfl
example : residentialSecondarySupply true true false true = false := rfl

/- 原文
第八条　供水行政主管部门推行二次供水信息化平台建设，加强对二次供水设施集中监控、统一调度。
-/

/- 信息化平台推行主体。供水行政主管部门推行二次供水信息化平台建设。 -/
inductive PlatformActor where
  | waterSupplyAuthority
  | residentialHousehold

def chargedWithPromotingPlatform : PlatformActor → Bool
  | .waterSupplyAuthority => true
  | .residentialHousehold => false

theorem waterAuthorityPromotesPlatform :
    chargedWithPromotingPlatform .waterSupplyAuthority = true := rfl

example : chargedWithPromotingPlatform .waterSupplyAuthority = true := rfl
example : chargedWithPromotingPlatform .residentialHousehold = false := rfl

/- 原文
第十一条　二次供水设施的设计、施工，应当执行国家和省、市有关规范和标准，并符合下列要求：
（一）水表出户、一户一表、计量到户；
（二）储水设施的容积、加压设施、管道口径符合与城镇公共供水管网连接的条件和要求；
（三）储水设施应当独立设置，生活用水、消防用水不得合用储水设施；
（四）储水设施应当密封，防鼠、防尘、防渗漏、耐腐蚀；
（五）涉水材料应当符合国家和省相关质量标准和饮用水卫生标准，不得使用国家和省明令禁止或者淘汰的管材、配件、设备以及其他非环保储水设施；
（六）储水设施和泵房周围2米范围内不得有污水管线，10米范围内不得设置化粪池、渗水井和其他有污染的设施，不得堆放有毒、有害、易腐蚀物质；
（七）二次供水设施周边应当设置入侵报警、远程监控等必要的安防设施；
（八）法律、法规规定的其他要求。
-/

/- 居民水表配置。水表出户，每户配置一表，计量到户。 -/
def meetsMeteringRequirement (outsideHome oneMeterPerHousehold measuredByHousehold : Bool) : Bool := outsideHome && oneMeterPerHousehold && measuredByHousehold

theorem meetsMeteringRequirementRule (measuredByHousehold : Bool) : meetsMeteringRequirement true true measuredByHousehold = measuredByHousehold := rfl

example : meetsMeteringRequirement true true true = true := rfl
example : meetsMeteringRequirement true false true = false := rfl

/- 原文
第十三条　二次供水设施完工后，建设单位应当按照有关技术规范，进行冲洗、试压、消毒等，经具有法定资质的水质检测机构检测合格并出具《水质检测报告》。
-/

/- 完工后水质检测报告。设施完工后的检测须由具备法定资质的机构完成，检测应当合格并出具水质检测报告。 -/
def hasCompliantWaterQualityReport (legallyQualified passingTest reportIssued : Bool) : Bool := legallyQualified && passingTest && reportIssued

theorem hasCompliantWaterQualityReportRule (reportIssued : Bool) : hasCompliantWaterQualityReport true true reportIssued = reportIssued := rfl

example : hasCompliantWaterQualityReport true true true = true := rfl
example : hasCompliantWaterQualityReport true true false = false := rfl

/- 原文
第十七条　二次供水设施运行管理单位应当建立健全运行维护管理工作制度、服务规范和安全操作规程，并遵守下列规定：
（一）配备专人进行管理；
（二）定期巡检，及时修复或者更新锈蚀、损坏、老化的二次供水设施及部件；
（三）建立运行维护管理档案，对安全运行、故障处理、清洗、消毒、检测、更新改造等情况记录归档；
（四）水泵机组运行噪声不得高于国家规定的环境噪声标准；
（五）落实治安防范责任和突发事件应急管理措施；
（六）法律、法规规定的其他要求。
-/

/- 管理人员与档案。运行管理单位应配备专人并建立运行维护管理档案。 -/
def meetsStaffingAndRecordsDuties (assignedPersonnel maintenanceArchive : Bool) : Bool := assignedPersonnel && maintenanceArchive

theorem meetsStaffingAndRecordsDutiesRule (maintenanceArchive : Bool) : meetsStaffingAndRecordsDuties true maintenanceArchive = maintenanceArchive := rfl

example : meetsStaffingAndRecordsDuties true true = true := rfl
example : meetsStaffingAndRecordsDuties true false = false := rfl

end LocalLaw.«陕西省».«渭南市».«渭南市城镇居民二次供水条例»

import Std

/- 《哈尔滨市雷电灾害防御条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2024-12-20，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市雷电灾害防御条例»

/- 原文
第八条　建（构）筑物、场所和设施应当按照国家规定的技术标准和技术规范安装雷电防护装置。
新建、改建、扩建建（构）筑物、场所和设施的雷电防护装置应当与主体工程同时设计、同时施工、同时投入使用。
-/

/- 新建、改建、扩建项目。雷电防护装置应与主体工程同时设计、同时施工、同时投入使用。 -/
def synchronizedProtectionProject (design construction operation : Bool) : Bool :=
  design && construction && operation

theorem missingSynchronizedUseFailsProjectRequirement (design construction : Bool) :
    synchronizedProtectionProject design construction false = false := by
  cases design <;> cases construction <;> rfl

example : synchronizedProtectionProject true true true = true := rfl
example : synchronizedProtectionProject true true false = false := rfl

/- 原文
第十条　投入使用的雷电防护装置由所有权人或者管理人承担管理、维护责任。所有权人或者管理人发现问题应当及时处理。
管理人按照下列规定确定：
（一）机关、社会团体、企业事业单位、其他组织的办公区域和生产经营等场所，本单位为管理人。
（二）住宅小区的管理人为物业服务人；没有物业服务人的，由街道办事处或者乡镇人民政府确定管理人。
（三）机场、火车站、客运站、轨道交通车站、公园、旅游景区等公共场所，经营管理单位为管理人。
-/

/- 住宅小区雷电防护装置管理人。住宅小区由物业服务人担任管理人。没有物业服务人的，由街道办事处或者乡镇人民政府确定管理人。 -/
inductive ResidentialManagerRule where
  | propertyServiceProvider
  | determinedBySubdistrict
  | determinedByTownship
  deriving DecidableEq

def residentialManagerRule (hasPropertyService usesSubdistrict : Bool) :
    ResidentialManagerRule :=
  if hasPropertyService then .propertyServiceProvider
  else if usesSubdistrict then .determinedBySubdistrict
  else .determinedByTownship

theorem existingPropertyServiceDeterminesManager (usesSubdistrict : Bool) :
    residentialManagerRule true usesSubdistrict = .propertyServiceProvider := rfl

example : residentialManagerRule true false = .propertyServiceProvider := rfl
example : residentialManagerRule false true = .determinedBySubdistrict := rfl
example : residentialManagerRule false false ≠ .propertyServiceProvider := by decide

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市雷电灾害防御条例»


/- 《哈尔滨市雷电灾害防御条例》
哈尔滨市人民代表大会常务委员会 · 索引公布日 2024-12-20，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
-/

namespace LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市雷电灾害防御条例».Extra11

/- 原文
第十一条　市、区县（市）主管部门按照谁主管、谁监管的原则，对所有权人或者管理人管理、维护雷电防护装置情况进行监督管理。
-/

/- 全文。市区县主管部门按权责监督装置所有权人或管理人的管理维护。 -/
def lightningDeviceOversight11 (municipalOrCountyAuthority assignedJurisdiction deviceOwner deviceManager maintenanceOversight : Bool) : Bool := municipalOrCountyAuthority && assignedJurisdiction && (deviceOwner || deviceManager) && maintenanceOversight
theorem lightningDeviceOversight11Positive : lightningDeviceOversight11 true true false true true = true := rfl
example : lightningDeviceOversight11 true true false true true = true := rfl
example : lightningDeviceOversight11 true false false true true = false := rfl

/- 原文
第十四条　下列单位应当列入雷电灾害防御重点单位目录：
（一）油库、气库、弹药库、化学品仓库和烟花爆竹、民用爆炸物品、石化等易燃易爆品的生产、储存、经营单位；
（二）雷电易发区内的矿区、旅游景点，或者投入使用的建（构）筑物、设施等需要单独安装雷电防护装置场所的经营管理单位；
（三）雷电风险高且没有雷电灾害防御标准规范、需要进行特殊论证的大型项目建设单位；
（四）其他应当列入雷电灾害防御重点单位目录的单位。
-/

/- 行政名录。高风险设施、雷电易发区需独立防护场所及无规范须特别论证的大型项目纳入重点名录。 -/
def lightningPriorityUnits14 (listedHazardousFacility lightningProneSiteNeedingIndependentProtection largeProject highRisk noApplicableStandards requiresSpecialReview otherwisePrescribed : Bool) : Bool := listedHazardousFacility || lightningProneSiteNeedingIndependentProtection || (largeProject && highRisk && noApplicableStandards && requiresSpecialReview) || otherwisePrescribed
theorem lightningPriorityUnits14Positive : lightningPriorityUnits14 false false true true true true false = true := rfl
example : lightningPriorityUnits14 false false true true true true false = true := rfl
example : lightningPriorityUnits14 false false true true false true false = false := rfl

end LocalLaw.«黑龙江省».«哈尔滨市».«哈尔滨市雷电灾害防御条例».Extra11

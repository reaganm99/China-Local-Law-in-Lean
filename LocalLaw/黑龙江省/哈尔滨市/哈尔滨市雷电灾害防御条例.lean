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

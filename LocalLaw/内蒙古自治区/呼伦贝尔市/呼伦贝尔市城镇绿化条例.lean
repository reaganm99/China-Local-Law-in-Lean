import Std

/- 《呼伦贝尔市城镇绿化条例》
呼伦贝尔市人民代表大会常务委员会 · 索引公布日 2025-12-10，施行日 2025-12-10
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4946fe5211ed
-/

namespace LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城镇绿化条例»

/- 原文
第十六条　建设工程项目的附属绿化工程，应当与建设项目主体工程同时设计、同时施工、同时验收。因季节原因不能与主体工程同步竣工的，竣工时间不得迟于主体工程建成后的第一个绿化季节。
-/

/- 同步要求及季节例外的竣工期限。同步设计、施工、验收分别判断；不能因季节原因同步竣工时，须在首个绿化季节内或更早竣工 -/
def meetsGreeningSchedule
    (simultaneousDesign simultaneousConstruction simultaneousAcceptance completedTogether
      seasonalPrevention withinFirstSeason : Bool) : Bool :=
  simultaneousDesign && simultaneousConstruction && simultaneousAcceptance &&
    (completedTogether || (seasonalPrevention && withinFirstSeason))

theorem designRequiredWithSeasonalDelay (construction acceptance onTime : Bool) :
    meetsGreeningSchedule false construction acceptance false true onTime = false := by
  simp [meetsGreeningSchedule]

example : meetsGreeningSchedule true true true false true true = true := by decide
example : meetsGreeningSchedule true true true false true false = false := by decide
example : meetsGreeningSchedule true true true false false true = false := by decide

/- 原文
第二十三条　城镇绿地的保护和管理，按照下列规定分工负责：
（一）政府投资的公园绿地、防护绿地、广场绿地、道路附属绿地等，由城镇绿化主管部门负责；
（二）单位附属绿地和单位自建的公园、防护绿地由该单位负责；
（三）居住区内依法属于业主共同所有的绿地，委托物业管理的，由物业服务企业负责；未委托物业管理的，由其所在地的镇人民政府或者街道办事处负责；
（四）铁路、公路、机场、河道、水库等用地范围内的防护绿地，由有关主管部门负责；
（五）建设工程范围内保留的树木，在建设期间由建设单位负责；
（六）生产绿地由生产经营者负责。
前款规定以外的城镇绿地，以及养护责任不清或者有争议的城镇绿地，由旗（市、区）人民政府依法确定保护和管理单位。
-/

/- 第三项及末款的责任分工。明确无争议的业主共有绿地按是否委托物业管理分工；责任不清或有争议时由旗（市、区）人民政府依法确定 -/
inductive SharedGreenManagement where
  | propertyServiceEnterprise
  | townGovernmentOrSubdistrictOffice
  | designationByBannerCityOrDistrict
  deriving DecidableEq

def sharedGreenManagement (entrusted unclear disputed : Bool) : SharedGreenManagement :=
  if unclear || disputed then .designationByBannerCityOrDistrict
  else if entrusted then .propertyServiceEnterprise
  else .townGovernmentOrSubdistrictOffice

theorem disputedMaintenanceNeedsDetermination (entrusted unclear : Bool) :
    sharedGreenManagement entrusted unclear true = .designationByBannerCityOrDistrict := by
  simp [sharedGreenManagement]

example : sharedGreenManagement true false false = .propertyServiceEnterprise := by decide
example : sharedGreenManagement false false false = .townGovernmentOrSubdistrictOffice := by decide
example : sharedGreenManagement true false true = .designationByBannerCityOrDistrict := by decide

end LocalLaw.«内蒙古自治区».«呼伦贝尔市».«呼伦贝尔市城镇绿化条例»

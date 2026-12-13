import Std

/- 《昆明经济技术开发区条例》
昆明市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161282f604d72da
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
-/

namespace LocalLaw.«云南省».«昆明市».«昆明经济技术开发区条例»

/- 原文
第二条　经开区是经国务院批准设立的国家级开发区；是以发展信息产业、高新技术产业、出口加工业、现代制造业、现代服务业为主的多功能综合工业园区；是合理规划产业布局、发展循环经济、吸引外来投资的特定区域；是管理体制改革和制度创新的试验示范区。
-/

/- 开发区的批准与主要产业定位。经开区属于国务院批准设立的国家级开发区，列举五类主要发展产业。 -/
inductive Industry where
  | information | highTechnology | exportProcessing | modernManufacturing | modernServices | other
  deriving DecidableEq

def kunmingZoneClassification : String × String := ("国务院", "国家级开发区")

def primaryIndustry : Industry → Bool
  | .information | .highTechnology | .exportProcessing | .modernManufacturing | .modernServices => true
  | .other => false

theorem modernServicesArePrimary : primaryIndustry .modernServices = true := rfl

example : kunmingZoneClassification = ("国务院", "国家级开发区") := rfl
example : primaryIndustry .other = false := rfl

end LocalLaw.«云南省».«昆明市».«昆明经济技术开发区条例»

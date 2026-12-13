import Std

/- 《白山市城市环境卫生责任区管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2017-12-14，施行日 2018-02-01
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
-/

namespace LocalLaw.«吉林省».«白山市».«白山市城市环境卫生责任区管理条例»

/- 原文
第八条　实行物业管理的居民小区由物业服务企业负责或者其他管理者负责；未实行物业管理的居民小区由市、区人民政府依照有关规定协调解决，街道办事处或者社区居民委员会组织专人负责，确保小区环境卫生符合标准。
-/

/- 居民小区环境卫生。未实行物业管理时，市、区政府依规定协调，街道办事处或社区居委会组织专人负责 -/
def sanitationCoordination (propertyManaged : Bool) : Bool := !propertyManaged
def sanitationStaffing (propertyManaged : Bool) : Bool := !propertyManaged

theorem unmanagedCommunityDuties (propertyManaged : Bool) (h : propertyManaged = false) :
    sanitationCoordination propertyManaged = true ∧ sanitationStaffing propertyManaged = true := by
  simp [sanitationCoordination, sanitationStaffing, h]

example : sanitationCoordination false = true ∧ sanitationStaffing false = true := by decide
example : sanitationCoordination true = false ∧ sanitationStaffing true = false := by decide

/- 原文
第十六条　建立市、区、镇（街）三级环境卫生管理工作责任制。
市人民政府对全市环境卫生工作负总责，市城市市容和环境卫生行政主管部门负责监督管理工作。
浑江区、江源区人民政府对本行政区域内的城市环境卫生工作负总责。
适用本条例的镇（街）配合城市市容和环境卫生行政主管部门做好相关工作。
-/

/- 区政府环境卫生职责。浑江区、江源区政府对各自行政区域的城市环境卫生工作负总责 -/
inductive District where
  | hunjiang | jiangyuan | other

def districtSanitationLead (district : District) (ownArea : Bool) : Bool :=
  match district with
  | .hunjiang | .jiangyuan => ownArea
  | .other => false

theorem districtSanitationResponsibility (district : District) (ownArea : Bool)
    (named : district = .hunjiang ∨ district = .jiangyuan) (localArea : ownArea = true) :
    districtSanitationLead district ownArea = true := by
  rcases named with h | h <;> simp [districtSanitationLead, h, localArea]

example : districtSanitationLead .jiangyuan true = true := by decide
example : districtSanitationLead .hunjiang false = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市城市环境卫生责任区管理条例»
